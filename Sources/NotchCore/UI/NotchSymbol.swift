import SwiftUI

/// An SF Symbol for a page, pane or activity icon. SF Symbols draws some glyphs on a slant or very narrow;
/// those are stood upright and widened so they sit evenly beside the others.
public struct NotchSymbol: View {
    private struct Adjustment {
        var angle: Angle = .zero
        var widen: CGFloat = 1
    }

    private static let adjustments: [String: Adjustment] = ["paperclip": Adjustment(angle: .degrees(-45), widen: 1.35)]

    let name: String

    public init(_ name: String) {
        self.name = name
    }

    public var body: some View {
        let adjustment = Self.adjustments[name] ?? Adjustment()
        Image(systemName: name)
            .rotationEffect(adjustment.angle)
            .scaleEffect(x: adjustment.widen, y: 1)
    }
}
