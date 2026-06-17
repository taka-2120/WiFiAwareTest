import WiFiAware

extension WAPublishableService {
    public static var testService: WAPublishableService {
        allServices[WiFiAwareUtil.serviceName]!
    }
}
