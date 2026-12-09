import SwiftUI
import UIKit

struct DottedCanvas: View {
    private static let tile = makeTile()

    private static func makeTile() -> UIImage {
        let step: CGFloat = 18
        return UIGraphicsImageRenderer(size: CGSize(width: step, height: step)).image { context in
            UIColor(Palette.canvas).setFill()
            context.fill(CGRect(x: 0, y: 0, width: step, height: step))
            UIColor(Palette.dot).setFill()
            context.cgContext.fillEllipse(in: CGRect(x: step / 2 - 0.7, y: step / 2 - 0.7, width: 1.4, height: 1.4))
        }
    }

    var body: some View {
        Image(uiImage: Self.tile)
            .resizable(resizingMode: .tile)
            .ignoresSafeArea()
            .accessibilityHidden(true)
    }
}

extension View {
    func moyaiCanvas() -> some View {
        background { DottedCanvas() }
    }

    func moyaiScreen() -> some View {
        moyaiCanvas()
            .toolbarBackground(.hidden, for: .navigationBar)
    }

    func moyaiTabBar() -> some View {
        toolbarBackground(Palette.surface, for: .tabBar)
            .toolbarBackground(.visible, for: .tabBar)
    }

    func moyaiCard(radius: CGFloat = 20, border: Color = Palette.border) -> some View {
        background(Palette.surface, in: RoundedRectangle(cornerRadius: radius, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: radius, style: .continuous)
                    .strokeBorder(border)
            )
    }
}

struct InlineError: View {
    let text: String
    var body: some View {
        Label(text, systemImage: "exclamationmark.circle")
            .font(Fonts.caption).foregroundStyle(Palette.warn).lineSpacing(3)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(Space.s3 + 2)
            .background(Palette.warn.opacity(0.12), in: .rect(cornerRadius: Radius.inset, style: .continuous))
            .overlay(RoundedRectangle(cornerRadius: Radius.inset, style: .continuous).strokeBorder(Palette.warn.opacity(0.28)))
    }
}

struct ConnectionBadge: View {
    let online: Bool
    var body: some View {
        HStack(spacing: Space.s1 + 1) {
            Circle().fill(online ? Palette.good : Palette.inkSoft).frame(width: 6, height: 6)
            Text(online ? "Online" : "Offline").font(Fonts.caption.weight(.medium))
        }
        .foregroundStyle(online ? Palette.good : Palette.inkSoft)
    }
}

struct SectionHeading: View {
    let title: String
    let count: Int
    var body: some View {
        HStack(spacing: Space.s2 - 1) {
            Text(title).foregroundStyle(Palette.inkSoft)
            Text("\(count)").foregroundStyle(Palette.inkSoft.opacity(0.6)).monospacedDigit()
            Spacer()
        }
        .font(Fonts.eyebrow).textCase(.uppercase).tracking(1)
        .padding(.top, Space.s2 + 2).padding(.bottom, Space.s1 - 2)
    }
}

struct EmptyWorkspace: View {
    let title: String
    let text: String
    let symbol: String
    var body: some View {
        VStack(spacing: Space.s4) {
            Image(systemName: symbol).font(.system(size: 30, weight: .light)).foregroundStyle(Palette.accent)
                .frame(width: 72, height: 72)
                .moyaiCard(radius: Radius.container)
            Text(title).font(.title3.weight(.semibold)).tracking(-0.5)
            Text(text).font(Fonts.label).foregroundStyle(Palette.inkSoft)
                .multilineTextAlignment(.center).lineSpacing(4)
        }
        .frame(maxWidth: .infinity).padding(.horizontal, Space.s6).padding(.vertical, Space.s12 + Space.s3)
    }
}
