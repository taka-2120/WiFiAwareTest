import Foundation

struct ResponseContent: Codable, Sendable, Equatable {
    let selectedOption: String

    init(selectedOption: String) {
        self.selectedOption = selectedOption
    }
}
