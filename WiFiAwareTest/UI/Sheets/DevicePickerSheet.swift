import DeviceDiscoveryUI
import Network
import SwiftUI
import UIKit
import WiFiAware

struct DevicePickerSheet: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> UIViewController {
        let browser = WASubscriberBrowser.wifiAware(.connecting(to: .allPairedDevices, from: .testService))
        let viewController = DDDevicePickerViewController(
            browseDescriptor: browser.makeDescriptor(),
            parameters: browser.configureParameters(nil),
            access: .permanent
        )
        guard let viewController else {
            return UIHostingController(rootView: Text("Failed to create the controller"))
        }
        return viewController
    }

    func updateUIViewController(_ uiViewController: UIViewController, context: Context) {}
}
