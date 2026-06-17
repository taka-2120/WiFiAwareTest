import Foundation

struct SenderContent: Codable, Sendable, Equatable {
    let text: String
    let options: [String]

    init(text: String, options: [String]) {
        self.text = text
        self.options = options
    }
}
