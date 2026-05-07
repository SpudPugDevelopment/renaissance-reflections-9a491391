import Foundation

enum UserIdentity {
    private static let key = "wtf-user-id"

    /// Matches the web `localStorage` key so the same person gets the same verse if they use both.
    static var id: String {
        if let existing = UserDefaults.standard.string(forKey: key) {
            return existing
        }
        let nu = UUID().uuidString
        UserDefaults.standard.set(nu, forKey: key)
        return nu
    }
}
