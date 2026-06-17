import SwiftUI
import WiFiAware
import DeviceDiscoveryUI
import Network
import OSLog

struct SenderScreen: View {
    enum SheetItem: Int, Identifiable {
        var id: Int { rawValue }

        case devicePairing
    }

    @State private var observer = WiFiAwareSenderObserver()
    @State private var pairedDevices = [WAPairedDevice]()
    @State private var presentedItem: SheetItem?
    @State private var sentCount = 0

    var body: some View {
        List {
            Section("Settings") {
                Button("Pair") {
                    presentedItem = .devicePairing
                }
                HStack {
                    Text("Devices")

                    Spacer()

                    Text("\(observer.connectionCount)")
                }
            }

            Section("Content") {
                Button("Send") {
                    observer.send(content: .init(text: sentCount == 0 ? "Hello!" : "Count \(sentCount)", options: []))
                }
            }
        }
        .navigationTitle("Sender")
        .sheet(item: $presentedItem) { item in
            switch item {
            case .devicePairing: DevicePairingSheet()
            }
        }
        .task {
            do {
                for try await updatedDeviceList in WAPairedDevice.allDevices {
                    pairedDevices = Array(updatedDeviceList.values)
                }
            } catch {
                logger.error("Failed to get paired devices: \(error)")
            }
        }
        .onChange(of: pairedDevices) {
            if pairedDevices.isEmpty { return }
            Task {
                do {
                    try await observer.listen()
                } catch {
                    print(error)
                }
            }
        }
    }
}
