import SwiftUI
import DeviceDiscoveryUI
import WiFiAware
import OSLog

struct ReceiverScreen: View {
    enum SheetItem: Int, Identifiable {
        var id: Int { rawValue }

        case devicePicker
    }

    @State private var observer = WiFiAwareReceiverObserver()
    @State private var pairedDevices = [WAPairedDevice]()
    @State private var presentedItem: SheetItem?

    var body: some View {
        List {
            Section("Settings") {
                Button("Pair") {
                    presentedItem = .devicePicker
                }

                Text(observer.isConnected ? "Connected" : "Not conencted")
            }

            Section("Content") {
                HStack {
                    Text("Latest message")

                    Spacer()

                    Text(observer.latestContent?.text ?? "-")
                }
            }
        }
        .navigationTitle("Receiver")
        .sheet(item: $presentedItem) { item in
            switch item {
            case .devicePicker: DevicePickerSheet()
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
