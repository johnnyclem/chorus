import SwiftUI

@main
struct CHORUSLabApp: App {
    @StateObject private var model = LabModel()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(model)
                .frame(minWidth: 720, minHeight: 640)
        }
    }
}
