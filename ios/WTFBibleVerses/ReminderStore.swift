import Foundation
import UserNotifications

@MainActor
final class ReminderStore: NSObject, ObservableObject, UNUserNotificationCenterDelegate {
    private static let prefKey = "wtf-reminder-on"
    private static let notifId = "wtf-daily-verse"

    @Published private(set) var isEnabled = false
    @Published private(set) var authorizationDenied = false

    override init() {
        super.init()
        UNUserNotificationCenter.current().delegate = self
        isEnabled = UserDefaults.standard.bool(forKey: Self.prefKey)
        refreshAuthState()
    }

    nonisolated func userNotificationCenter(
        _: UNUserNotificationCenter,
        willPresent _: UNNotification,
        withCompletionHandler completion: @escaping (UNNotificationPresentationOptions) -> Void
    ) {
        completion([.banner, .sound])
    }

    func refreshAuthState() {
        Task {
            let settings = await UNUserNotificationCenter.current().notificationSettings()
            await MainActor.run {
                if settings.authorizationStatus == .denied {
                    authorizationDenied = true
                }
            }
        }
    }

    func syncWithSettings() async {
        let settings = await UNUserNotificationCenter.current().notificationSettings()
        if settings.authorizationStatus != .authorized, settings.authorizationStatus != .provisional {
            if UserDefaults.standard.bool(forKey: Self.prefKey) {
                UserDefaults.standard.set(false, forKey: Self.prefKey)
                await MainActor.run { isEnabled = false }
            }
        }
    }

    func toggleReminder() async {
        if isEnabled {
            UserDefaults.standard.set(false, forKey: Self.prefKey)
            UNUserNotificationCenter.current().removePendingNotificationRequests(withIdentifiers: [Self.notifId])
            isEnabled = false
            authorizationDenied = false
            return
        }

        let center = UNUserNotificationCenter.current()
        let granted: Bool
        switch await center.notificationSettings().authorizationStatus {
        case .authorized, .provisional, .ephemeral:
            granted = true
        case .notDetermined:
            do {
                granted = try await center.requestAuthorization(options: [.alert, .sound])
            } catch {
                granted = false
            }
        case .denied:
            granted = false
        @unknown default:
            granted = false
        }

        if !granted {
            authorizationDenied = true
            return
        }

        authorizationDenied = false
        UserDefaults.standard.set(true, forKey: Self.prefKey)
        isEnabled = true
        scheduleDailyUTC()
    }

    /// Aligns with the web app: new verse at UTC midnight; nudge shortly after.
    private func scheduleDailyUTC() {
        UNUserNotificationCenter.current().removePendingNotificationRequests(withIdentifiers: [Self.notifId])
        var dc = DateComponents()
        dc.timeZone = TimeZone(secondsFromGMT: 0)
        dc.hour = 0
        dc.minute = 1

        let content = UNMutableNotificationContent()
        content.title = "Today's WTF Bible Verse"
        content.body = "Your daily dose of sacred chaos is ready. Tap to reveal."
        content.sound = .default

        let trigger = UNCalendarNotificationTrigger(dateMatching: dc, repeats: true)
        let req = UNNotificationRequest(identifier: Self.notifId, content: content, trigger: trigger)
        UNUserNotificationCenter.current().add(req, withCompletionHandler: nil)
    }
}
