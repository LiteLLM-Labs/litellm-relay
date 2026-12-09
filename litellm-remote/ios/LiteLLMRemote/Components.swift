import SwiftUI

struct DottedCanvas: View {
    var body: some View {
        Canvas { context, size in
            context.fill(Path(CGRect(origin: .zero, size: size)), with: .color(Palette.canvas))
            let step: CGFloat = 18
            var dots = Path()
            var y = step / 2
            while y < size.height {
                var x = step / 2
                while x < size.width {
                    dots.addEllipse(in: CGRect(x: x - 0.7, y: y - 0.7, width: 1.4, height: 1.4))
                    x += step
                }
                y += step
            }
            context.fill(dots, with: .color(Palette.dot))
        }
        .ignoresSafeArea()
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
