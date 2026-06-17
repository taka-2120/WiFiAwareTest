import WiFiAware

extension WASubscribableService {
    public static var testService: WASubscribableService {
        allServices[WiFiAwareUtil.serviceName]!
    }
}
