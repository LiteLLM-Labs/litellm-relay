import SwiftUI
import UIKit

@main
struct LiteLLMRemoteApp: App {
    @State private var store = RemoteStore()
    @Environment(\.scenePhase) private var scenePhase

    var body: some Scene {
        WindowGroup {
            VStack(spacing: 0) {
                if store.configuration?.identity != nil {
                    WorkspaceView(store: store)
                } else if store.restoring {
                    ProgressView("Restoring your session")
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .moyaiCanvas()
                } else {
                    ConnectionView(store: store)
                }
            }
            .foregroundStyle(Palette.ink)
            .tint(Palette.accent)
            .preferredColorScheme(.dark)
            .task { await store.restore() }
            .onChange(of: scenePhase) {
                if scenePhase == .active { Task { await store.restore() } }
            }
        }
    }
}

// The LiteLLM Remote design language. Every color, distance, radius, and font
// in the app resolves through these four enums.

enum Palette {
    static let canvas = color(0.043, 0.043, 0.051)
    static let surface = color(0.086, 0.086, 0.094)
    static let raised = color(0.118, 0.118, 0.133)
    static let border = color(0.173, 0.173, 0.196)
    static let dot = color(0.227, 0.227, 0.255)
    static let ink = color(0.957, 0.957, 0.965)
    static let inkSoft = color(0.557, 0.557, 0.596)
    static let accent = color(0.545, 0.486, 1)
    static let onAccent = Color.white
    static let good = color(0.290, 0.871, 0.502)
    static let warn = color(0.949, 0.651, 0.353)

    private static func color(_ red: CGFloat, _ green: CGFloat, _ blue: CGFloat) -> Color {
        Color(uiColor: UIColor(displayP3Red: red, green: green, blue: blue, alpha: 1))
    }
}

enum Space {
    static let s1: CGFloat = 4
    static let s2: CGFloat = 8
    static let s3: CGFloat = 12
    static let s4: CGFloat = 16
    static let s5: CGFloat = 20
    static let s6: CGFloat = 24
    static let s8: CGFloat = 32
    static let s12: CGFloat = 48
}

enum Radius {
    static let inset: CGFloat = 12
    static let container: CGFloat = 24
}

enum Fonts {
    static let title = Font.headline
    static let body = Font.body
    static let label = Font.subheadline.weight(.medium)
    static let caption = Font.footnote
    static let eyebrow = Font.caption2.weight(.bold)
    static let mono = Font.footnote.monospaced()
}

struct BrandMark: View {
    var size: CGFloat = 28
    @Environment(\.colorScheme) private var scheme

    var body: some View {
        // The monogram is solid navy, so dark mode places it on a small light chip.
        Image("LiteLLMMark")
            .resizable()
            .scaledToFit()
            .frame(width: size, height: size)
            .padding(scheme == .dark ? size * 0.14 : 0)
            .background(
                scheme == .dark ? AnyShapeStyle(.white) : AnyShapeStyle(.clear),
                in: RoundedRectangle(cornerRadius: size * 0.3)
            )
            .accessibilityHidden(true)
    }
}
