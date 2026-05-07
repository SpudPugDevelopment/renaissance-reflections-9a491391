import SwiftUI
import UIKit

private enum WTFPalette {
    static let background = Color(red: 0.11, green: 0.095, blue: 0.085)
    static let foreground = Color(red: 0.94, green: 0.91, blue: 0.88)
    static let gold = Color(red: 0.82, green: 0.71, blue: 0.48)
    static let goldDeep = Color(red: 0.58, green: 0.48, blue: 0.36)
    static let muted = Color(red: 0.94, green: 0.91, blue: 0.88).opacity(0.55)
    static let cardStroke = Color(red: 0.82, green: 0.71, blue: 0.48).opacity(0.35)
}

struct DailyVerseView: View {
    @EnvironmentObject private var reminder: ReminderStore
    @Environment(\.horizontalSizeClass) private var hSize

    @State private var content: DailyContent
    @State private var revealed = false
    @State private var sharePayload: SharePayload?

    init() {
        let initial = VerseEngine.dailyContent(userId: UserIdentity.id)
        _content = State(initialValue: initial)
    }

    var body: some View {
        GeometryReader { geo in
            ZStack {
                backgroundLayer(size: geo.size)

                ScrollView {
                    VStack(spacing: 0) {
                        header
                        mainCard
                            .padding(.top, 8)
                            .frame(maxWidth: hSize == .regular ? 560 : .infinity)
                            .frame(maxWidth: .infinity)

                        footer
                    }
                    .padding(.bottom, geo.safeAreaInsets.bottom > 0 ? 12 : 24)
                }
            }
            .ignoresSafeArea(edges: .top)
        }
        .background(WTFPalette.background)
        .task {
            await reminder.syncWithSettings()
            if UserDefaults.standard.bool(forKey: seenKey(for: content.dayKey)) {
                revealed = true
            }
        }
        .onChange(of: content.dayKey) { _, newKey in
            revealed = UserDefaults.standard.bool(forKey: seenKey(for: newKey))
        }
        .sheet(item: $sharePayload) { payload in
            ActivityView(activityItems: payload.items)
        }
        .refreshable {
            let next = VerseEngine.dailyContent(userId: UserIdentity.id)
            content = next
            revealed = UserDefaults.standard.bool(forKey: seenKey(for: next.dayKey))
        }
        .onReceive(Timer.publish(every: 30, on: .main, in: .common).autoconnect()) { _ in
            let nextKey = VerseEngine.dayKeyUTC()
            if nextKey != content.dayKey {
                content = VerseEngine.dailyContent(userId: UserIdentity.id)
                revealed = UserDefaults.standard.bool(forKey: seenKey(for: content.dayKey))
            }
        }
    }

    private func seenKey(for dayKey: String) -> String {
        "wtf-seen-\(dayKey)"
    }

    // MARK: - Layers

    @ViewBuilder
    private func backgroundLayer(size: CGSize) -> some View {
        ZStack {
            if let ui = UIImage(named: content.artAssetName) {
                Image(uiImage: ui)
                    .resizable()
                    .scaledToFill()
                    .frame(width: size.width, height: size.height)
                    .clipped()
                    .scaleEffect(1.08)
                    .blur(radius: 3)
            } else {
                WTFPalette.background
            }

            WTFPalette.background.opacity(0.72)

            RadialGradient(
                colors: [.clear, .black.opacity(0.82)],
                center: .center,
                startRadius: size.width * 0.12,
                endRadius: size.width * 0.95
            )
            .allowsHitTesting(false)

            NoiseGrainOverlay()
                .opacity(0.14)
                .blendMode(.overlay)
                .allowsHitTesting(false)
        }
        .frame(width: size.width, height: size.height)
    }

    private var header: some View {
        HStack(alignment: .center) {
            HStack(spacing: 12) {
                Circle()
                    .fill(
                        LinearGradient(
                            colors: [WTFPalette.gold, WTFPalette.goldDeep],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 40, height: 40)
                    .shadow(color: WTFPalette.gold.opacity(0.35), radius: 16)

                VStack(alignment: .leading, spacing: 2) {
                    Text("WTF")
                        .font(.system(size: 11, weight: .semibold, design: .serif))
                        .tracking(5)
                        .foregroundStyle(WTFPalette.gold)
                    Text("BIBLE VERSES")
                        .font(.system(size: 10, weight: .medium, design: .serif))
                        .tracking(3)
                        .foregroundStyle(WTFPalette.foreground.opacity(0.65))
                }
            }

            Spacer(minLength: 8)

            VStack(alignment: .trailing, spacing: 6) {
                Text(longDate(for: content.dayKey))
                    .font(.system(size: 13, weight: .regular, design: .serif))
                    .italic()
                    .foregroundStyle(WTFPalette.muted)
                    .lineLimit(2)
                    .multilineTextAlignment(.trailing)
                    .minimumScaleFactor(0.85)

                reminderButton
            }
        }
        .padding(.horizontal, 20)
        .padding(.top, 12)
        .padding(.bottom, 4)
        .safeAreaPadding(.top, 8)
    }

    private var reminderButton: some View {
        Button {
            Task { await reminder.toggleReminder() }
        } label: {
            HStack(spacing: 8) {
                Image(systemName: reminder.isEnabled ? "bell.badge.fill" : "bell")
                    .font(.system(size: 15, weight: .medium))
                Text(reminder.isEnabled ? "REMINDER ON" : "REMIND ME")
                    .font(.system(size: 9, weight: .semibold, design: .serif))
                    .tracking(2)
            }
            .foregroundStyle(WTFPalette.gold.opacity(0.95))
            .padding(.horizontal, 12)
            .padding(.vertical, 10)
            .background(.clear)
            .overlay {
                RoundedRectangle(cornerRadius: 3)
                    .stroke(WTFPalette.gold.opacity(0.4), lineWidth: 1)
            }
        }
        .buttonStyle(.plain)
        .accessibilityLabel(reminder.isEnabled ? "Daily reminder on" : "Enable daily reminder")
    }

    private var mainCard: some View {
        VStack(spacing: 0) {
            ZStack {
                RoundedRectangle(cornerRadius: 4)
                    .fill(.ultraThinMaterial)
                    .environment(\.colorScheme, .dark)

                RoundedRectangle(cornerRadius: 4)
                    .stroke(WTFPalette.cardStroke, lineWidth: 1)

                CathedralCorners()
                    .padding(12)

                VStack(spacing: 0) {
                    Text("✦ TODAY'S DISPATCH ✦")
                        .font(.system(size: 9, weight: .semibold, design: .serif))
                        .tracking(4)
                        .foregroundStyle(WTFPalette.gold.opacity(0.85))
                        .padding(.top, 22)

                    Group {
                        if !revealed {
                            unrevealedStack
                        } else {
                            revealedStack
                        }
                    }
                    .padding(.horizontal, 20)
                    .padding(.vertical, 20)
                    .padding(.bottom, 14)
                    .animation(.easeOut(duration: 0.55), value: revealed)
                }
            }
            .compositingGroup()
            .shadow(color: .black.opacity(0.55), radius: 32, y: 18)

            Text("The text is real. The Bible is wild. Discretion advised.")
                .font(.system(size: 12, weight: .regular, design: .serif))
                .italic()
                .foregroundStyle(WTFPalette.foreground.opacity(0.38))
                .multilineTextAlignment(.center)
                .padding(.horizontal, 24)
                .padding(.top, 18)
        }
        .padding(.horizontal, 18)
    }

    private var unrevealedStack: some View {
        VStack(spacing: 28) {
            Text("A new verse has been chosen for you from the depths of scripture. Brace yourself.")
                .font(.system(.title3, design: .serif))
                .italic()
                .multilineTextAlignment(.center)
                .foregroundStyle(WTFPalette.foreground.opacity(0.82))
                .padding(.top, 16)

            Button {
                withAnimation {
                    revealed = true
                }
                UserDefaults.standard.set(true, forKey: seenKey(for: content.dayKey))
            } label: {
                Text("REVEAL THE WORD")
                    .font(.system(size: 10, weight: .bold, design: .serif))
                    .tracking(4)
                    .foregroundStyle(WTFPalette.gold)
                    .padding(.horizontal, 28)
                    .padding(.vertical, 16)
                    .background(.clear)
                    .overlay {
                        RoundedRectangle(cornerRadius: 3)
                            .stroke(WTFPalette.gold.opacity(0.55), lineWidth: 1)
                    }
            }
            .buttonStyle(RevealButtonStyle())
            .padding(.bottom, 8)
            .accessibilityHint("Shows the verse text for today")
        }
        .frame(maxWidth: .infinity)
    }

    private var revealedStack: some View {
        VStack(spacing: 0) {
            verseBlock

            VStack(spacing: 8) {
                Rectangle()
                    .fill(WTFPalette.gold.opacity(0.4))
                    .frame(width: 96, height: 1)
                Text("— \(content.verse.reference)")
                    .font(.system(size: 14, weight: .semibold, design: .serif))
                    .tracking(3)
                    .foregroundStyle(WTFPalette.gold)
            }
            .padding(.top, 20)

            Text(content.verse.context)
                .font(.system(.body, design: .serif))
                .italic()
                .foregroundStyle(WTFPalette.foreground.opacity(0.62))
                .multilineTextAlignment(.center)
                .padding(.top, 20)
                .fixedSize(horizontal: false, vertical: true)

            shareSection

            VStack(spacing: 8) {
                Text("NEXT VERSE IN")
                    .font(.system(size: 9, weight: .semibold, design: .serif))
                    .tracking(3)
                    .foregroundStyle(WTFPalette.foreground.opacity(0.45))

                CountdownClock()
                    .font(.system(size: 28, weight: .medium, design: .serif))
                    .tracking(4)
                    .foregroundStyle(WTFPalette.gold)
                    .monospacedDigit()
            }
            .padding(.top, 26)
            .overlay(alignment: .top) {
                Rectangle()
                    .fill(WTFPalette.gold.opacity(0.2))
                    .frame(height: 1)
                    .padding(.top, 8)
            }
            .padding(.top, 22)
        }
        .transition(.opacity.combined(with: .move(edge: .bottom)))
    }

    private var verseBlock: some View {
        VStack(spacing: 10) {
            HStack {
                Text("“")
                    .font(.system(size: 48, weight: .bold, design: .serif))
                    .foregroundStyle(
                        LinearGradient(
                            colors: [WTFPalette.gold, WTFPalette.goldDeep],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                Spacer(minLength: 0)
            }
            Text(content.verse.text)
                .font(.system(size: 22, weight: .regular, design: .serif))
                .foregroundStyle(WTFPalette.foreground)
                .multilineTextAlignment(.center)
                .lineSpacing(6)
                .minimumScaleFactor(0.75)
                .fixedSize(horizontal: false, vertical: true)
            HStack {
                Spacer(minLength: 0)
                Text("”")
                    .font(.system(size: 28, weight: .bold, design: .serif))
                    .foregroundStyle(
                        LinearGradient(
                            colors: [WTFPalette.gold, WTFPalette.goldDeep],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
            }
        }
        .frame(maxWidth: .infinity)
        .padding(.top, 12)
    }

    private var shareSection: some View {
        let url = URL(string: "https://wtfbibleverses.app")!
        let line = "\"\(content.verse.text)\" — \(content.verse.reference)"
        let full = "\(line)\n\nvia WTF Bible Verses"
        return VStack(spacing: 14) {
            Text("✦ SPREAD THE WORD ✦")
                .font(.system(size: 9, weight: .semibold, design: .serif))
                .tracking(3)
                .foregroundStyle(WTFPalette.foreground.opacity(0.45))
                .padding(.top, 22)

            VStack(spacing: 10) {
                HStack(spacing: 10) {
                    shareChip(title: "MESSAGE") {
                        var c = URLComponents(string: "sms:")
                        c?.queryItems = [URLQueryItem(name: "body", value: "\(full) \(url.absoluteString)")]
                        if let u = c?.url { UIApplication.shared.open(u) }
                    }
                    shareChip(title: "FACEBOOK") {
                        var c = URLComponents(string: "https://www.facebook.com/sharer/sharer.php")
                        c?.queryItems = [
                            URLQueryItem(name: "u", value: url.absoluteString),
                            URLQueryItem(name: "quote", value: full),
                        ]
                        if let u = c?.url { UIApplication.shared.open(u) }
                    }
                    shareChip(title: "X") {
                        var c = URLComponents(string: "https://twitter.com/intent/tweet")
                        c?.queryItems = [
                            URLQueryItem(name: "text", value: full),
                            URLQueryItem(name: "url", value: url.absoluteString),
                        ]
                        if let u = c?.url { UIApplication.shared.open(u) }
                    }
                }
                .frame(maxWidth: .infinity)

                Button {
                    sharePayload = SharePayload(message: "\(full) \(url.absoluteString)", url: url)
                } label: {
                    HStack(spacing: 8) {
                        Image(systemName: "square.and.arrow.up")
                        Text("SHARE")
                    }
                    .font(.system(size: 9, weight: .semibold, design: .serif))
                    .tracking(2)
                    .foregroundStyle(WTFPalette.gold.opacity(0.95))
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 12)
                    .background(.clear)
                    .overlay {
                        RoundedRectangle(cornerRadius: 3)
                            .stroke(WTFPalette.gold.opacity(0.4), lineWidth: 1)
                    }
                }
                .buttonStyle(.plain)
            }
        }
    }

    private func shareChip(title: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 8, weight: .semibold, design: .serif))
                .tracking(2)
                .foregroundStyle(WTFPalette.gold.opacity(0.95))
                .padding(.horizontal, 12)
                .padding(.vertical, 11)
                .frame(maxWidth: .infinity)
                .background(.clear)
                .overlay {
                    RoundedRectangle(cornerRadius: 3)
                        .stroke(WTFPalette.gold.opacity(0.4), lineWidth: 1)
                }
        }
        .buttonStyle(.plain)
    }

    private var footer: some View {
        Text("✦ DAILY SCRIPTURE FROM THE WEIRDER PAGES ✦")
            .font(.system(size: 9, weight: .medium, design: .serif))
            .tracking(3)
            .foregroundStyle(WTFPalette.foreground.opacity(0.38))
            .multilineTextAlignment(.center)
            .padding(.horizontal, 20)
            .padding(.top, 28)
            .padding(.bottom, 8)
    }

    private func longDate(for dayKey: String) -> String {
        let fmt = DateFormatter()
        fmt.locale = Locale.autoupdatingCurrent
        fmt.timeZone = TimeZone(secondsFromGMT: 0)
        fmt.dateFormat = "yyyy-MM-dd"
        guard let d = fmt.date(from: dayKey) else { return dayKey }
        let out = DateFormatter()
        out.locale = Locale.autoupdatingCurrent
        out.timeZone = TimeZone.current
        out.dateStyle = .full
        out.timeStyle = .none
        return out.string(from: d)
    }
}

// MARK: - Small views

private struct CathedralCorners: View {
    var body: some View {
        GeometryReader { g in
            let arm: CGFloat = min(22, min(g.size.width, g.size.height) * 0.06)
            let w: CGFloat = 1
            ZStack {
                Path { p in
                    p.move(to: CGPoint(x: 0, y: arm))
                    p.addLine(to: CGPoint(x: 0, y: 0))
                    p.addLine(to: CGPoint(x: arm, y: 0))
                }
                .stroke(WTFPalette.gold.opacity(0.55), lineWidth: w)

                Path { p in
                    p.move(to: CGPoint(x: g.size.width - arm, y: 0))
                    p.addLine(to: CGPoint(x: g.size.width, y: 0))
                    p.addLine(to: CGPoint(x: g.size.width, y: arm))
                }
                .stroke(WTFPalette.gold.opacity(0.55), lineWidth: w)

                Path { p in
                    p.move(to: CGPoint(x: g.size.width, y: g.size.height - arm))
                    p.addLine(to: CGPoint(x: g.size.width, y: g.size.height))
                    p.addLine(to: CGPoint(x: g.size.width - arm, y: g.size.height))
                }
                .stroke(WTFPalette.gold.opacity(0.55), lineWidth: w)

                Path { p in
                    p.move(to: CGPoint(x: arm, y: g.size.height))
                    p.addLine(to: CGPoint(x: 0, y: g.size.height))
                    p.addLine(to: CGPoint(x: 0, y: g.size.height - arm))
                }
                .stroke(WTFPalette.gold.opacity(0.55), lineWidth: w)
            }
        }
        .allowsHitTesting(false)
    }
}

/// Subtle film grain via dots (no external assets).
private struct NoiseGrainOverlay: View {
    var body: some View {
        Canvas { ctx, size in
            var rng = SeededRandom(seed: 42)
            let count = Int((size.width * size.height) / 900)
            for _ in 0..<count {
                let x = rng.nextCGFloat() * size.width
                let y = rng.nextCGFloat() * size.height
                let r = rng.nextCGFloat() * 1.2 + 0.2
                let rect = CGRect(x: x, y: y, width: r, height: r)
                ctx.fill(
                    Path(ellipseIn: rect),
                    with: .color(.white.opacity(rng.nextCGFloat() * 0.08 + 0.02))
                )
            }
        }
    }
}

private struct SeededRandom {
    private var state: UInt64
    init(seed: UInt64) { state = seed }
    mutating func nextCGFloat() -> CGFloat {
        state = state &* 6_364_136_223_391_239_685 &+ 1
        return CGFloat((state >> 33) & 0xFFFF) / CGFloat(0xFFFF)
    }
}

private struct RevealButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .background(
                configuration.isPressed
                    ? WTFPalette.gold.opacity(0.95)
                    : Color.clear
            )
            .foregroundStyle(configuration.isPressed ? WTFPalette.background : WTFPalette.gold)
            .animation(.easeOut(duration: 0.2), value: configuration.isPressed)
    }
}

private struct CountdownClock: View {
    var body: some View {
        TimelineView(.periodic(from: .now, by: 1)) { context in
            let t = VerseEngine.countdownToNextUTCVerse(from: context.date)
            Text(String(format: "%02d:%02d:%02d", t.hours, t.minutes, t.seconds))
        }
    }
}

// MARK: - Share

private struct SharePayload: Identifiable {
    let id = UUID()
    let items: [Any]

    init(message: String, url: URL) {
        items = [message, url]
    }
}

private struct ActivityView: UIViewControllerRepresentable {
    let activityItems: [Any]

    func makeUIViewController(context _: Context) -> UIActivityViewController {
        UIActivityViewController(activityItems: activityItems, applicationActivities: nil)
    }

    func updateUIViewController(_: UIActivityViewController, context _: Context) {}
}

#if DEBUG
#Preview {
    DailyVerseView()
        .environmentObject(ReminderStore())
}
#endif
