import SwiftUI

@main
struct WTFBibleVersesApp: App {
    @StateObject private var reminder = ReminderStore()

    var body: some Scene {
        WindowGroup {
            DailyVerseView()
                .environmentObject(reminder)
                .preferredColorScheme(.dark)
        }
    }
}
