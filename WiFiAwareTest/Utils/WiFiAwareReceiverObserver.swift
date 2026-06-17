import Foundation
import WiFiAware
import OSLog
import Network

// need to restart to connect
// connection won't be removed

@Observable
final class WiFiAwareReceiverObserver {
    private typealias DisplayProtocol = Coder<ResponseContent, SenderContent, NetworkJSONCoder>
    private var connection: NetworkConnection<DisplayProtocol>?
    private(set) var latestContent: SenderContent?
    var isConnected: Bool {
        connection != nil
    }

    func listen() async throws {
        logger.info("Start NetworkListener")

        try await NetworkBrowser(
            for: .wifiAware(.connecting(to: .allPairedDevices, from: .testService))
        )
        .run { endpoints in
            guard let endpoint = endpoints.first else {
                return
            }

            let connection = NetworkConnection(to: endpoint) {
                Coder(sending: ResponseContent.self, receiving: SenderContent.self, using: .json) {
                    TCP()
                }
            }
            self.connection = connection
            defer {
                self.connection = nil
            }

            for try await message in connection.messages {
                self.latestContent = message.content
            }
        }
    }

    func send(option: String) {
        guard let connection else { return }
        let response = ResponseContent(selectedOption: option)
        Task {
            try? await connection.send(response)
        }
    }
}
