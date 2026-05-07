import Foundation

struct VerseDTO: Codable, Sendable {
    let reference: String
    let text: String
    let context: String
}

struct DailyContent {
    let verse: VerseDTO
    let dayKey: String
    let artAssetName: String
}
