import SwiftUI
import OSLog

let logger = Logger(subsystem: "yutakahashi.wifi-aware-test", category: "App")

@main
struct WiFiAwareTestApp: App {
    var body: some Scene {
        WindowGroup {
            HomeScreen()
        }
    }
}
