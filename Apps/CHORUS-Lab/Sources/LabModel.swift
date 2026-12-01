import Foundation
import CoreBluetooth
import CoreMIDI

struct BLEObservation: Identifiable {
    let id: UUID
    let name: String
    let rssi: Int
    let services: [String]
    let lastSeen: Date
}

struct MIDIEndpointInfo: Identifiable {
    let id: Int
    let name: String
    let displayName: String
}

@MainActor
final class LabModel: NSObject, ObservableObject {
    @Published private(set) var bluetoothState = "Not started"
    @Published private(set) var observations: [BLEObservation] = []
    @Published private(set) var midiSources: [MIDIEndpointInfo] = []
    @Published private(set) var midiDestinations: [MIDIEndpointInfo] = []
    @Published var selectedDestinationID: Int?
    @Published var testNote: UInt8 = 60
    @Published var testVelocity: UInt8 = 48
    @Published private(set) var log: [String] = []

    private var central: CBCentralManager?
    private var midiClient = MIDIClientRef()
    private var outputPort = MIDIPortRef()

    override init() {
        super.init()
        refreshMIDI()
        central = CBCentralManager(delegate: self, queue: .main)
        record("Lab initialized. No hardware capabilities are assumed.")
    }

    func startScan() {
        guard let central, central.state == .poweredOn else {
            record("BLE scan not started: Bluetooth is not powered on.")
            return
        }
        observations.removeAll()
        central.scanForPeripherals(withServices: nil, options: [
            CBCentralManagerScanOptionAllowDuplicatesKey: false
        ])
        record("BLE scan started.")
    }

    func stopScan() {
        central?.stopScan()
        record("BLE scan stopped.")
    }

    func refreshMIDI() {
        if midiClient == 0 {
            let status = MIDIClientCreate("CHORUS Lab" as CFString, nil, nil, &midiClient)
            guard status == noErr else {
                record("MIDI client creation failed: \(status)")
                return
            }
            let portStatus = MIDIOutputPortCreate(midiClient, "CHORUS Lab Output" as CFString, &outputPort)
            guard portStatus == noErr else {
                record("MIDI output port creation failed: \(portStatus)")
                return
            }
        }

        midiSources = (0..<MIDIGetNumberOfSources()).map { index in
            endpointInfo(MIDIGetSource(index))
        }.filter { $0.id != 0 }

        midiDestinations = (0..<MIDIGetNumberOfDestinations()).map { index in
            endpointInfo(MIDIGetDestination(index))
        }.filter { $0.id != 0 }

        if selectedDestinationID == nil {
            selectedDestinationID = midiDestinations.first?.id
        }
        record("MIDI refreshed: \(midiSources.count) sources, \(midiDestinations.count) destinations.")
    }

    func sendTestSequence() {
        guard let selectedDestinationID,
              let destination = midiDestinations.first(where: { $0.id == selectedDestinationID }) else {
            record("MIDI test aborted: select a destination first.")
            return
        }
        let endpoint = MIDIEndpointRef(selectedDestinationID)
        let note = testNote
        let velocity = testVelocity
        let noteOn: [UInt8] = [0x90, note, velocity]
        let noteOff: [UInt8] = [0x80, note, 0]
        let onStatus = send(noteOn, to: endpoint)
        guard onStatus == noErr else {
            record("Note On failed for \(destination.displayName): \(onStatus)")
            return
        }
        record("Sent Note On \(testNote) velocity \(testVelocity) to \(destination.displayName).")
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) { [weak self] in
            guard let self else { return }
            let offStatus = self.send(noteOff, to: endpoint)
            self.record(offStatus == noErr
                ? "Sent Note Off \(self.testNote) to \(destination.displayName)."
                : "Note Off failed: \(offStatus)")
        }
    }

    private func send(_ bytes: [UInt8], to endpoint: MIDIEndpointRef) -> OSStatus {
        var packetList = MIDIPacketList()
        var packet = MIDIPacketListInit(&packetList)
        bytes.withUnsafeBufferPointer { buffer in
            guard let base = buffer.baseAddress else { return }
            packet = MIDIPacketListAdd(&packetList, MemoryLayout<MIDIPacketList>.size,
                                       packet, 0, buffer.count, base)
        }
        return MIDISend(outputPort, endpoint, &packetList)
    }

    private func endpointInfo(_ endpoint: MIDIEndpointRef) -> MIDIEndpointInfo {
        var unmanagedName: Unmanaged<CFString>?
        MIDIObjectGetStringProperty(endpoint, kMIDIPropertyName, &unmanagedName)
        let name = unmanagedName?.takeRetainedValue() as String? ?? "Unnamed MIDI endpoint"
        return MIDIEndpointInfo(id: Int(endpoint), name: name, displayName: name)
    }

    func record(_ message: String) {
        let formatter = ISO8601DateFormatter()
        log.insert("[\(formatter.string(from: Date()))] \(message)", at: 0)
    }

    func exportReport() -> URL? {
        let text = ([ "# CHORUS Lab Session", "",
                      "- Date: \(ISO8601DateFormatter().string(from: Date()))",
                      "- Bluetooth: \(bluetoothState)", "",
                      "## BLE observations" ] +
                    observations.map { "- \($0.name) | RSSI \($0.rssi) | services: \($0.services.joined(separator: ", "))" } +
                    ["", "## MIDI sources"] +
                    midiSources.map { "- \($0.displayName)" } +
                    ["", "## MIDI destinations"] +
                    midiDestinations.map { "- \($0.displayName)" } +
                    ["", "## Event log"] + log.reversed()).joined(separator: "\n")
        let url = FileManager.default.temporaryDirectory.appendingPathComponent("chorus-lab-\(Int(Date().timeIntervalSince1970)).md")
        do {
            try text.write(to: url, atomically: true, encoding: .utf8)
            return url
        } catch {
            record("Report export failed: \(error.localizedDescription)")
            return nil
        }
    }
}

extension LabModel: CBCentralManagerDelegate {
    func centralManagerDidUpdateState(_ central: CBCentralManager) {
        switch central.state {
        case .poweredOn: bluetoothState = "Powered on"
        case .poweredOff: bluetoothState = "Powered off"
        case .unauthorized: bluetoothState = "Unauthorized"
        case .unsupported: bluetoothState = "Unsupported"
        case .resetting: bluetoothState = "Resetting"
        case .unknown: bluetoothState = "Unknown"
        @unknown default: bluetoothState = "Unknown future state"
        }
        record("Bluetooth state: \(bluetoothState).")
    }

    func centralManager(_ central: CBCentralManager, didDiscover peripheral: CBPeripheral,
                        advertisementData: [String: Any], rssi RSSI: NSNumber) {
        let name = peripheral.name
            ?? advertisementData[CBAdvertisementDataLocalNameKey] as? String
            ?? "Unnamed peripheral"
        let services = (advertisementData[CBAdvertisementDataServiceUUIDsKey] as? [CBUUID] ?? [])
            .map(\.uuidString)
        let observation = BLEObservation(id: peripheral.identifier, name: name,
                                          rssi: RSSI.intValue, services: services, lastSeen: Date())
        if let index = observations.firstIndex(where: { $0.id == observation.id }) {
            observations[index] = observation
        } else {
            observations.append(observation)
        }
        observations.sort { $0.rssi > $1.rssi }
    }
}
