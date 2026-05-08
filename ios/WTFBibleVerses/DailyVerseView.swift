import SwiftUI
import UIKit

/// JPEG art ships in the bundle `assets` folder (`ios/WTFBibleVerses/Resources/assets`); `UIImage(named:)` only reliably resolves asset-catalog / PNG naming.
private enum WTFBundledArt {
    static func image(baseName: String) -> UIImage? {
        if let catalog = UIImage(named: baseName) { return catalog }
        let roots: [String?] = [nil, "assets"]
        for dir in roots {
            let url: URL?
            if let dir {
                url = Bundle.main.url(forResource: baseName, withExtension: "jpg", subdirectory: dir)
            } else {
                url = Bundle.main.url(forResource: baseName, withExtension: "jpg")
            }
            if let url, let img = UIImage(contentsOfFile: url.path) { return img }
        }
        return nil
    }
}

private enum ShareOutreach {
    static func sms(full: String, url: URL) {
        var c = URLComponents(string: "sms:")
        c?.queryItems = [URLQueryItem(name: "body", value: "\(full) \(url.absoluteString)")]
        if let u = c?.url { UIApplication.shared.open(u) }
    }

    static func facebook(full: String, url: URL) {
        var c = URLComponents(string: "https://www.facebook.com/sharer/sharer.php")
        c?.queryItems = [
            URLQueryItem(name: "u", value: url.absoluteString),
            URLQueryItem(name: "quote", value: full),
        ]
        if let u = c?.url { UIApplication.shared.open(u) }
    }

    static func xPost(full: String, url: URL) {
        var c = URLComponents(string: "https://twitter.com/intent/tweet")
        c?.queryItems = [
            URLQueryItem(name: "text", value: full),
            URLQueryItem(name: "url", value: url.absoluteString),
        ]
        if let u = c?.url { UIApplication.shared.open(u) }
    }
}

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
    /// Carter Goes Wild — matches web: random verse + art every 30s (`getRandomVerse` + background `key`).
    @State private var wildMode = false
    @State private var wildSlice: DailyContent?
    @State private var wildSecondsLeft = 30

    init() {
        let initial = VerseEngine.dailyContent(userId: UserIdentity.id)
        _content = State(initialValue: initial)
    }

    /// Verse + background art currently shown (daily or wild rotation).
    private var displayContent: DailyContent {
        if wildMode, let w = wildSlice { return w }
        return content
    }

    var body: some View {
        GeometryReader { geo in
            ZStack(alignment: .top) {
                backgroundLayer(size: geo.size, artAssetName: displayContent.artAssetName)
                    .frame(width: geo.size.width, height: geo.size.height)
                    .ignoresSafeArea()

                VStack(spacing: 0) {
                    header

                    GeometryReader { midGeo in
                        let maxCardWidth = hSize == .regular ? min(midGeo.size.width - 8, 560) : midGeo.size.width
                        let unrevealedBandHeight = geo.size.height * (1.0 / 3.0)

                        HStack {
                            Spacer(minLength: 0)
                            if revealed {
                                ViewThatFits(in: .vertical) {
                                    VStack {
                                        Spacer(minLength: 0)
                                        quoteCardAndDisclaimer(maxWidth: maxCardWidth)
                                        Spacer(minLength: 0)
                                    }
                                    .frame(maxWidth: .infinity, maxHeight: midGeo.size.height)

                                    ScrollView(.vertical, showsIndicators: false) {
                                        quoteCardAndDisclaimer(maxWidth: maxCardWidth)
                                    }
                                    .scrollBounceBehavior(.basedOnSize, axes: .vertical)
                                    .frame(maxWidth: .infinity, maxHeight: midGeo.size.height)
                                }
                            } else {
                                VStack {
                                    Spacer(minLength: 0)
                                    ScrollView(.vertical, showsIndicators: false) {
                                        quoteCardAndDisclaimer(maxWidth: maxCardWidth)
                                    }
                                    .scrollBounceBehavior(.basedOnSize, axes: .vertical)
                                    .frame(maxHeight: unrevealedBandHeight)
                                    Spacer(minLength: 0)
                                }
                                .frame(maxWidth: .infinity, maxHeight: midGeo.size.height)
                            }
                            Spacer(minLength: 0)
                        }
                    }
                    .frame(maxHeight: .infinity)

                    footer
                }
                .frame(width: geo.size.width, height: geo.size.height)
            }
        }
        .ignoresSafeArea(edges: [.horizontal, .bottom])
        .tint(WTFPalette.gold)
        .dynamicTypeSize(.medium ... .large)
        .background(WTFPalette.background.ignoresSafeArea())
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
        .onReceive(Timer.publish(every: 1, on: .main, in: .common).autoconnect()) { _ in
            let nextKey = VerseEngine.dayKeyUTC()
            if nextKey != content.dayKey {
                content = VerseEngine.dailyContent(userId: UserIdentity.id)
                revealed = UserDefaults.standard.bool(forKey: seenKey(for: content.dayKey))
                if wildMode {
                    wildSlice = VerseEngine.randomWildContent(dayKey: content.dayKey)
                    wildSecondsLeft = 30
                    return
                }
            }
            guard wildMode else { return }
            if wildSecondsLeft <= 1 {
                wildSlice = VerseEngine.randomWildContent(dayKey: content.dayKey)
                wildSecondsLeft = 30
            } else {
                wildSecondsLeft -= 1
            }
        }
    }

    private func seenKey(for dayKey: String) -> String {
        "wtf-seen-\(dayKey)"
    }

    private func refreshDaily() {
        let next = VerseEngine.dailyContent(userId: UserIdentity.id)
        content = next
        revealed = UserDefaults.standard.bool(forKey: seenKey(for: next.dayKey))
    }

    private func toggleWildMode() {
        if wildMode {
            wildMode = false
        } else {
            wildMode = true
            revealed = true
            wildSlice = VerseEngine.randomWildContent(dayKey: content.dayKey)
            wildSecondsLeft = 30
        }
    }

    // MARK: - Layers

    @ViewBuilder
    private func backgroundLayer(size: CGSize, artAssetName: String) -> some View {
        ZStack {
            if let ui = WTFBundledArt.image(baseName: artAssetName) {
                Image(uiImage: ui)
                    .resizable()
                    .scaledToFill()
                    .frame(width: size.width, height: size.height)
                    .clipped()
                    .scaleEffect(1.1)
                    .id(artAssetName)
            } else {
                WTFPalette.background
            }

            RadialGradient(
                colors: [.clear, .black.opacity(0.68)],
                center: .center,
                startRadius: size.width * 0.28,
                endRadius: size.width * 0.92
            )
            .allowsHitTesting(false)

            NoiseGrainOverlay()
                .opacity(0.11)
                .blendMode(.overlay)
                .allowsHitTesting(false)
        }
        .animation(.easeInOut(duration: 0.65), value: artAssetName)
        .frame(width: size.width, height: size.height)
    }

    private var header: some View {
        ViewThatFits(in: .horizontal) {
            HStack(alignment: .center, spacing: 10) {
                brandCluster
                Spacer(minLength: 8)
                headerTrailing
            }
            VStack(alignment: .leading, spacing: 12) {
                brandCluster
                HStack {
                    Spacer(minLength: 0)
                    headerTrailing
                }
            }
        }
        .padding(.horizontal, hSize == .regular ? 24 : 16)
        .padding(.top, 8)
        .padding(.bottom, 6)
    }

    private var brandCluster: some View {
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
            .layoutPriority(1)
        }
    }

    private var headerTrailing: some View {
        VStack(alignment: .trailing, spacing: 6) {
            Text(longDate(for: content.dayKey))
                .font(.system(size: 13, weight: .regular, design: .serif))
                .italic()
                .foregroundStyle(WTFPalette.muted)
                .lineLimit(2)
                .multilineTextAlignment(.trailing)
                .minimumScaleFactor(0.75)

            HStack(spacing: 10) {
                Button(action: refreshDaily) {
                    Image(systemName: "arrow.clockwise")
                        .font(.system(size: 15, weight: .medium))
                        .foregroundStyle(WTFPalette.gold.opacity(0.95))
                        .frame(width: 40, height: 40)
                        .background(.clear)
                        .overlay {
                            RoundedRectangle(cornerRadius: 10, style: .continuous)
                                .stroke(WTFPalette.gold.opacity(0.35), lineWidth: 1)
                        }
                }
                .buttonStyle(.plain)
                .accessibilityLabel("Refresh today’s verse")

                wildModeButton

                reminderButton
            }
        }
        .frame(maxWidth: .infinity, alignment: .trailing)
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
                    .lineLimit(1)
                    .minimumScaleFactor(0.8)
            }
            .foregroundStyle(WTFPalette.gold.opacity(0.95))
            .padding(.horizontal, 12)
            .padding(.vertical, 10)
            .background(.clear)
            .overlay {
                RoundedRectangle(cornerRadius: 10, style: .continuous)
                    .stroke(WTFPalette.gold.opacity(0.4), lineWidth: 1)
            }
        }
        .buttonStyle(.plain)
        .accessibilityLabel(reminder.isEnabled ? "Daily reminder on" : "Enable daily reminder")
    }

    private var wildModeButton: some View {
        Button(action: toggleWildMode) {
            HStack(spacing: 6) {
                Image(systemName: "flame.fill")
                    .font(.system(size: 13, weight: .semibold))
                Text(wildMode ? "CALM\nCARTER" : "CARTER\nGOES WILD")
                    .font(.system(size: 8, weight: .semibold, design: .serif))
                    .tracking(1.2)
                    .multilineTextAlignment(.center)
                    .lineLimit(2)
                    .minimumScaleFactor(0.85)
                    .frame(width: 78)
            }
            .foregroundStyle(WTFPalette.gold.opacity(wildMode ? 1 : 0.92))
            .padding(.horizontal, 8)
            .padding(.vertical, 8)
            .background {
                RoundedRectangle(cornerRadius: 10, style: .continuous)
                    .fill(wildMode ? WTFPalette.gold.opacity(0.12) : Color.clear)
            }
            .overlay {
                RoundedRectangle(cornerRadius: 10, style: .continuous)
                    .stroke(wildMode ? WTFPalette.gold.opacity(0.65) : WTFPalette.gold.opacity(0.38), lineWidth: 1)
            }
        }
        .buttonStyle(.plain)
        .accessibilityLabel(wildMode ? "Calm Carter, return to today’s verse and art" : "Carter goes wild: new verse and art every thirty seconds")
    }

    private var mainCard: some View {
        VStack(spacing: 0) {
            Text("✦ TODAY'S DISPATCH ✦")
                .font(.system(size: 9, weight: .semibold, design: .serif))
                .tracking(4)
                .foregroundStyle(WTFPalette.gold.opacity(0.85))
                .padding(.top, revealed ? 14 : 20)

            Group {
                if !revealed {
                    unrevealedStack
                } else {
                    revealedStack
                }
            }
            .padding(.horizontal, 18)
            .padding(.vertical, revealed ? 12 : 18)
            .padding(.bottom, revealed ? 10 : 14)
            .animation(.easeOut(duration: 0.55), value: revealed)
        }
        .background {
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .fill(.ultraThinMaterial)
                .environment(\.colorScheme, .dark)
                .opacity(0.5)
        }
        .overlay {
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .stroke(WTFPalette.cardStroke, lineWidth: 1)
        }
        .overlay {
            CathedralCorners()
                .padding(12)
        }
        .compositingGroup()
        .shadow(color: .black.opacity(0.55), radius: 32, y: 18)
        .padding(.horizontal, hSize == .regular ? 22 : 14)
    }

    private func quoteCardAndDisclaimer(maxWidth: CGFloat) -> some View {
        VStack(spacing: 8) {
            mainCard
            disclaimerCaption
        }
        .frame(maxWidth: maxWidth)
    }

    private var disclaimerCaption: some View {
        Text("The text is real. The Bible is wild. Discretion advised.")
            .font(.system(size: 11, weight: .regular, design: .serif))
            .italic()
            .foregroundStyle(WTFPalette.foreground.opacity(0.38))
            .multilineTextAlignment(.center)
            .lineLimit(2)
            .minimumScaleFactor(0.85)
            .padding(.horizontal, 20)
    }

    private var unrevealedStack: some View {
        VStack(spacing: 18) {
            Text("A new verse has been chosen for you from the depths of scripture. Brace yourself.")
                .font(.system(.body, design: .serif))
                .italic()
                .multilineTextAlignment(.center)
                .foregroundStyle(WTFPalette.foreground.opacity(0.82))
                .lineLimit(5)
                .minimumScaleFactor(0.88)
                .padding(.top, 8)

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
                    .padding(.horizontal, 22)
                    .padding(.vertical, 13)
                    .background(.clear)
                    .overlay {
                        RoundedRectangle(cornerRadius: 10, style: .continuous)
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

            VStack(spacing: 6) {
                Rectangle()
                    .fill(WTFPalette.gold.opacity(0.4))
                    .frame(width: 88, height: 1)
                Text("— \(displayContent.verse.reference)")
                    .font(.system(size: 13, weight: .semibold, design: .serif))
                    .tracking(2)
                    .foregroundStyle(WTFPalette.gold)
                    .lineLimit(2)
                    .minimumScaleFactor(0.85)
                    .multilineTextAlignment(.center)
            }
            .padding(.top, 10)

            shareSection

            Text(displayContent.verse.context)
                .font(.system(.caption, design: .serif))
                .italic()
                .foregroundStyle(WTFPalette.foreground.opacity(0.62))
                .multilineTextAlignment(.center)
                .fixedSize(horizontal: false, vertical: true)
                .padding(.top, 8)

            VStack(spacing: 4) {
                Text(wildMode ? "NEXT WILD VERSE IN" : "NEXT VERSE IN")
                    .font(.system(size: 8, weight: .semibold, design: .serif))
                    .tracking(2)
                    .foregroundStyle(WTFPalette.foreground.opacity(0.45))

                Group {
                    if wildMode {
                        Text(String(format: "00:%02d", wildSecondsLeft))
                            .font(.system(size: 22, weight: .medium, design: .serif))
                            .tracking(3)
                            .foregroundStyle(WTFPalette.gold)
                            .monospacedDigit()
                    } else {
                        CountdownClock()
                            .font(.system(size: 22, weight: .medium, design: .serif))
                            .tracking(3)
                            .foregroundStyle(WTFPalette.gold)
                            .monospacedDigit()
                    }
                }
            }
            .padding(.top, 12)
            .overlay(alignment: .top) {
                Rectangle()
                    .fill(WTFPalette.gold.opacity(0.2))
                    .frame(height: 1)
                    .padding(.top, 6)
            }
            .padding(.top, 12)

            if wildMode {
                Text("Carter is off the leash. New verse every 30 seconds.")
                    .font(.system(size: 11, weight: .regular, design: .serif))
                    .italic()
                    .foregroundStyle(WTFPalette.foreground.opacity(0.48))
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 8)
                    .padding(.top, 8)
            }
        }
        .transition(.opacity.combined(with: .move(edge: .bottom)))
    }

    private var verseBlock: some View {
        VStack(spacing: 6) {
            HStack {
                Text("“")
                    .font(.system(size: 36, weight: .bold, design: .serif))
                    .foregroundStyle(
                        LinearGradient(
                            colors: [WTFPalette.gold, WTFPalette.goldDeep],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                Spacer(minLength: 0)
            }
            Text(displayContent.verse.text)
                .font(.system(.callout, design: .serif))
                .foregroundStyle(WTFPalette.foreground)
                .multilineTextAlignment(.center)
                .lineSpacing(3)
                .fixedSize(horizontal: false, vertical: true)
            HStack {
                Spacer(minLength: 0)
                Text("”")
                    .font(.system(size: 22, weight: .bold, design: .serif))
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
        .padding(.top, 6)
    }

    private var shareSection: some View {
        let url = URL(string: "https://wtfbibleverses.app")!
        let line = "\"\(displayContent.verse.text)\" — \(displayContent.verse.reference)"
        let full = "\(line)\n\nvia WTF Bible Verses"
        return VStack(spacing: 6) {
            Text("✦ SPREAD THE WORD ✦")
                .font(.system(size: 8, weight: .semibold, design: .serif))
                .tracking(2)
                .foregroundStyle(WTFPalette.foreground.opacity(0.45))
                .padding(.top, 8)

            HStack(spacing: 12) {
                shareIconButton(systemImage: "message.fill", accessibilityLabel: "Share via Messages") {
                    ShareOutreach.sms(full: full, url: url)
                }
                shareIconButton(accessibilityLabel: "Share on Facebook") {
                    ShareOutreach.facebook(full: full, url: url)
                } label: {
                    Text("f")
                        .font(.system(size: 18, weight: .bold, design: .rounded))
                        .foregroundStyle(WTFPalette.gold.opacity(0.95))
                }
                shareIconButton(accessibilityLabel: "Share on X") {
                    ShareOutreach.xPost(full: full, url: url)
                } label: {
                    Image(systemName: "xmark")
                        .font(.system(size: 16, weight: .bold))
                        .foregroundStyle(WTFPalette.gold.opacity(0.95))
                }
                shareIconButton(systemImage: "square.and.arrow.up", accessibilityLabel: "More sharing options") {
                    sharePayload = SharePayload(message: "\(full) \(url.absoluteString)", url: url)
                }
            }
            .frame(maxWidth: .infinity)
        }
    }

    private func shareIconButton(
        systemImage: String,
        accessibilityLabel: String,
        action: @escaping () -> Void
    ) -> some View {
        shareIconButton(accessibilityLabel: accessibilityLabel, action: action) {
            Image(systemName: systemImage)
                .font(.system(size: 17, weight: .medium))
                .foregroundStyle(WTFPalette.gold.opacity(0.95))
        }
    }

    private func shareIconButton(
        accessibilityLabel: String,
        action: @escaping () -> Void,
        @ViewBuilder label: () -> some View
    ) -> some View {
        Button(action: action) {
            label()
                .frame(width: 40, height: 40)
                .background(.clear)
                .overlay {
                    RoundedRectangle(cornerRadius: 12, style: .continuous)
                        .stroke(WTFPalette.gold.opacity(0.4), lineWidth: 1)
                }
        }
        .buttonStyle(.plain)
        .accessibilityLabel(accessibilityLabel)
    }

    private var footer: some View {
        Text("✦ DAILY SCRIPTURE FROM THE WEIRDER PAGES ✦")
            .font(.system(size: 9, weight: .medium, design: .serif))
            .tracking(3)
            .foregroundStyle(WTFPalette.foreground.opacity(0.38))
            .multilineTextAlignment(.center)
            .lineLimit(2)
            .minimumScaleFactor(0.85)
            .padding(.horizontal, 20)
            .padding(.top, 10)
            .padding(.bottom, 10)
            .safeAreaPadding(.bottom, 4)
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
