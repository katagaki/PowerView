import SwiftUI

extension View {
    /// A card floating over a chart that shows the values under the finger while scrubbing.
    func inspectorCardStyle() -> some View {
        frame(maxWidth: .infinity, alignment: .leading)
            .padding(12)
            .background(.regularMaterial, in: .rect(cornerRadius: 16))
            .shadow(color: .black.opacity(0.15), radius: 12, y: 4)
            .transition(.opacity)
    }

    /// A name and value in an inspector card's grid.
    func row(_ name: LocalizedStringResource, _ value: String) -> some View {
        GridRow {
            Text(name)
            Text(value)
                .monospacedDigit()
                .fontWeight(.semibold)
                .gridColumnAlignment(.trailing)
        }
        .font(.footnote)
    }
}
