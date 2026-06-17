import WiFiAware

enum WiFiAwareUtil {
    static let serviceName = "_wifiawaretest._tcp"

    static var isAvailable: Bool {
        WACapabilities.supportedFeatures.contains(.wifiAware)
    }
}
