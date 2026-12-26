import SwiftUI

/// The values under the finger while scrubbing hourly lanes, with a note when the hour was plugged in.
struct HourSelectionCard: View {
    struct Row: Identifiable {
        let name: LocalizedStringResource
        let value: String
        let color: Color
        var id: String { name.key }
    }

    let hour: Int
    let day: DayReport
    let hourly: HourlyLanes
    let rows: [Row]

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack {
                Text("\(day.axis.clock(Double(hour)))–\(day.axis.clock(Double(hour + 1)))")
                    .font(.headline)
                Spacer()
                if hourly.plugged[hour] >= 1800 {
                    Label("Plugged In", systemImage: "powerplug.portrait.fill")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
            Grid(alignment: .leading, horizontalSpacing: 16, verticalSpacing: 3) {
                ForEach(rows) { row in
                    GridRow {
                        HStack(spacing: 6) {
                            Circle().fill(row.color).frame(width: 7, height: 7)
                            Text(row.name)
                        }
                        Text(row.value)
                            .monospacedDigit()
                            .fontWeight(.semibold)
                            .gridColumnAlignment(.trailing)
                    }
                    .font(.footnote)
                }
            }
        }
        .inspectorCardStyle()
    }
}
