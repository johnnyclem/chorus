import SwiftUI

struct ContentView: View {
    @EnvironmentObject private var model: LabModel
    @State private var reportURL: URL?

    var body: some View {
        NavigationStack {
            List {
                Section("Bluetooth") {
                    LabeledContent("Adapter state", value: model.bluetoothState)
                    HStack {
                        Button("Start scan") { model.startScan() }
                        Button("Stop scan") { model.stopScan() }
                    }
                    if model.observations.isEmpty {
                        Text("No peripherals observed yet. Start a scan.")
                            .foregroundStyle(.secondary)
                    }
                    ForEach(model.observations) { item in
                        VStack(alignment: .leading, spacing: 3) {
                            Text(item.name).font(.headline)
                            Text("\(item.id.uuidString) • RSSI \(item.rssi) dBm")
                                .font(.caption).foregroundStyle(.secondary)
                            if !item.services.isEmpty {
                                Text("Services: \(item.services.joined(separator: ", "))")
                                    .font(.caption2)
                            }
                        }
                    }
                }

                Section("CoreMIDI") {
                    HStack {
                        Text("Sources: \(model.midiSources.count)")
                        Spacer()
                        Text("Destinations: \(model.midiDestinations.count)")
                    }
                    Button("Refresh MIDI endpoints") { model.refreshMIDI() }
                    if model.midiSources.isEmpty {
                        Text("No MIDI sources visible to this app.")
                            .foregroundStyle(.secondary)
                    }
                    ForEach(model.midiSources) { endpoint in
                        Label(endpoint.displayName, systemImage: "arrow.down.left.circle")
                    }
                    if model.midiDestinations.isEmpty {
                        Text("No MIDI destinations visible to this app.")
                            .foregroundStyle(.secondary)
                    } else {
                        Picker("MIDI destination", selection: $model.selectedDestinationID) {
                            ForEach(model.midiDestinations) { endpoint in
                                Text(endpoint.displayName).tag(Optional(endpoint.id))
                            }
                        }
                    }
                    HStack {
                        Stepper("Note: \(model.testNote)", value: $model.testNote, in: 36...84)
                        Stepper("Velocity: \(model.testVelocity)", value: $model.testVelocity, in: 1...96)
                    }
                    Button("Send test note (500 ms)") { model.sendTestSequence() }
                        .disabled(model.selectedDestinationID == nil)
                    Text("Low-velocity test only. Confirm which physical dolls sound; endpoint selection does not imply per-doll routing.")
                        .font(.caption).foregroundStyle(.secondary)
                }

                Section("Session log") {
                    HStack {
                        Text("\(model.log.count) events")
                        Spacer()
                        Button("Prepare report") { reportURL = model.exportReport() }
                        if let reportURL {
                            ShareLink(item: reportURL) { Label("Share report", systemImage: "square.and.arrow.up") }
                        }
                    }
                    ForEach(Array(model.log.prefix(80).enumerated()), id: \.offset) { _, line in
                        Text(line).font(.system(.caption, design: .monospaced))
                            .textSelection(.enabled)
                    }
                }

                Section("Not yet verified") {
                    Label("Four independent MIDI endpoints", systemImage: "questionmark.circle")
                    Label("Deterministic note-to-doll routing", systemImage: "questionmark.circle")
                    Label("Independent per-doll gain", systemImage: "questionmark.circle")
                    Label("Firmware backup and recovery", systemImage: "questionmark.circle")
                }
            }
            .navigationTitle("CHORUS Lab")
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button("Refresh") { model.refreshMIDI() }
                }
            }
        }
    }
}
