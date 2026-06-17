import DeviceDiscoveryUI
import Network
import SwiftUI
import UIKit
import WiFiAware

struct DevicePairingSheet: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> UIViewController {
        DDDevicePairingViewController(
            listenerProvider: .wifiAware(.connecting(to: .testService, from: .allPairedDevices)),
            access: .permanent
        )
    }

    func updateUIViewController(_ uiViewController: UIViewController, context: Context) {}
}
