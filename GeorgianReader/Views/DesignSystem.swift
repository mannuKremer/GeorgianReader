import SwiftUI

extension View {
    /// Elevated, adaptive card surface used across the Practice screens —
    /// white in light mode, dark grey in dark mode — with a soft shadow.
    func practiceCard(cornerRadius: CGFloat = 24) -> some View {
        background(
            Color(.secondarySystemGroupedBackground),
            in: RoundedRectangle(cornerRadius: cornerRadius)
        )
        .shadow(color: .black.opacity(0.06), radius: 10, y: 4)
    }
}
