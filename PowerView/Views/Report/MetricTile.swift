import SwiftUI

struct MetricTile: View {
    let title: LocalizedStringResource
    let systemImage: String
    let tint: Color
    /// Shown as a dash, without the unit, when there's no value.
    let value: String?
    let unit: String
    let detail: String?
    var detailLineLimit = 1

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Label {
                Text(title)
            } icon: {
                Image(systemName: systemImage)
            }
                .labelStyle(.compact)
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(tint)
            HStack(alignment: .firstTextBaseline, spacing: 2) {
                Text(value ?? "—")
                    .font(.title.weight(.semibold))
                    .lineLimit(1)
                    .minimumScaleFactor(0.6)
                if value != nil {
                    Text(unit)
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(.secondary)
                }
            }
            .monospacedDigit()
            Text(detail ?? " ")
                .font(.caption)
                .foregroundStyle(.secondary)
                .lineLimit(detailLineLimit)
                .minimumScaleFactor(detailLineLimit == 1 ? 0.8 : 1)
        }
        .frame(maxWidth: .infinity, alignment: .topLeading)
        .padding(14)
        .background(Color(.secondarySystemGroupedBackground), in: .rect(cornerRadius: 20))
        .accessibilityElement(children: .combine)
    }
}
