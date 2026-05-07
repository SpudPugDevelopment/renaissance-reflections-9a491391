import Foundation

/// Matches the web app’s FNV-1a over UTF-16 code units (`charCodeAt`).
enum VerseEngine {
    private static let verseList: [VerseDTO] = {
        guard let url = Bundle.main.url(forResource: "verses", withExtension: "json"),
              let data = try? Data(contentsOf: url),
              let list = try? JSONDecoder().decode([VerseDTO].self, from: data)
        else {
            assertionFailure("verses.json must be in the app bundle")
            return []
        }
        return list
    }()

    static let artCount = 15

    static func dayKeyUTC(for date: Date = Date()) -> String {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = TimeZone(secondsFromGMT: 0)!
        let c = calendar.dateComponents([.year, .month, .day], from: date)
        guard let y = c.year, let m = c.month, let d = c.day else { return "" }
        return String(format: "%04d-%02d-%02d", y, m, d)
    }

    /// Same as `hashString` in `src/lib/verses.ts`.
    static func hashString(_ s: String) -> UInt32 {
        var h: UInt32 = 2_166_136_261
        for u in s.utf16 {
            h ^= UInt32(u)
            h = h &* 1_677_761_9
        }
        return h
    }

    static func dailyContent(userId: String, date: Date = Date()) -> DailyContent {
        let dayKey = dayKeyUTC(for: date)
        let vCount = max(verseList.count, 1)
        let verseIdx = Int(hashString("\(userId)::\(dayKey)")) % vCount
        let artIdx = Int(hashString("art::\(dayKey)")) % artCount
        let verse = verseList[verseIdx]
        let artName = "art-\(artIdx + 1)"
        return DailyContent(verse: verse, dayKey: dayKey, artAssetName: artName)
    }

    /// Matches web `getRandomVerse`: independent random verse and artwork indices.
    static func randomWildContent(dayKey: String) -> DailyContent {
        let vCount = max(verseList.count, 1)
        let verseIdx = Int.random(in: 0 ..< vCount)
        let artIdx = Int.random(in: 0 ..< artCount)
        let verse = verseList[verseIdx]
        let artName = "art-\(artIdx + 1)"
        return DailyContent(verse: verse, dayKey: dayKey, artAssetName: artName)
    }

    static func countdownToNextUTCVerse(from date: Date = Date()) -> (hours: Int, minutes: Int, seconds: Int) {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = TimeZone(secondsFromGMT: 0)!
        let startOfTodayUTC = calendar.startOfDay(for: date)
        guard let nextMidnight = calendar.date(byAdding: .day, value: 1, to: startOfTodayUTC) else {
            return (0, 0, 0)
        }
        let diff = max(0, nextMidnight.timeIntervalSince(date))
        let total = Int(diff.rounded(.down))
        let h = total / 3_600
        let m = (total % 3_600) / 60
        let s = total % 60
        return (h, m, s)
    }
}
