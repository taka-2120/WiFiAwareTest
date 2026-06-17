import Foundation
import WiFiAware
import OSLog
import Network

@Observable
final class WiFiAwareSenderObserver {
    private typealias DisplayProtocol = Coder<SenderContent, ResponseContent, NetworkJSONCoder>
    private var connections = [UUID: NetworkConnection<DisplayProtocol>]()
    private var latestContent: SenderContent?
    var connectionCount: Int {
        connections.count
    }

    func listen() async throws {
        logger.info("Start NetworkListener")

        try await NetworkListener(
            for: .wifiAware(.connecting(to: .testService, from: .allPairedDevices))
        ) {
            Coder(receiving: ResponseContent.self, sending: SenderContent.self, using: .json) {
                TCP()
            }
        }
        .run { connection in
            let id = UUID()
            self.connections[id] = connection
            defer {
                self.connections[id] = nil
            }

            if let latestContent = self.latestContent {
                try? await connection.send(latestContent)
            }

            do {
                for try await message in connection.messages {
                    print(message.content.selectedOption)
                }
            } catch {
                print(error)
            }
        }
    }

    func send(content: SenderContent) {
        latestContent = content
        for connection in connections.values {
            Task {
                try? await connection.send(content)
            }
        }
    }
}
