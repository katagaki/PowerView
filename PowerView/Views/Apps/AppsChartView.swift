import Charts
import SwiftUI

private let onScreenLabel = String(localized: "On Screen")
private let backgroundLabel = String(localized: "Background")

/// Top apps and processes, split into on-screen and background energy.
struct AppsChartView: View {
    let apps: [AppEnergy]
    @State private var selectedName: String?

    private var top: [AppEnergy] { Array(apps.prefix(10)) }

    var body: some View {
        let labels = ProcessNames.chartLabels(for: top.map { ($0.bundleID, $0.displayName) })
        VStack(alignment: .leading, spacing: 12) {
            Chart(top) { app in
                BarMark(x: .value(ChartLabel.energy, Double(app.screen) / 1000), y: .value(ChartLabel.app, labels[app.bundleID] ?? app.displayName))
                    .foregroundStyle(by: .value(ChartLabel.kind, onScreenLabel))
                BarMark(x: .value(ChartLabel.energy, Double(app.background) / 1000), y: .value(ChartLabel.app, labels[app.bundleID] ?? app.displayName))
                    .foregroundStyle(by: .value(ChartLabel.kind, backgroundLabel))
                    .annotation(position: .trailing, spacing: 4) {
                        Text(Format.decimal(Double(app.total) / 1000, digits: 2))
                            .font(.caption2.weight(.semibold))
                            .monospacedDigit()
                            .foregroundStyle(.secondary)
                    }
                    .opacity(selectedName == nil || selectedName == labels[app.bundleID] ? 1 : 0.35)
            }
            .chartForegroundStyleScale([onScreenLabel: Color.blue, backgroundLabel: Color.orange])
            .chartLegend(position: .top, alignment: .leading)
            .chartXAxis {
                AxisMarks { value in
                    AxisGridLine()
                    AxisValueLabel { Text("\(value.as(Double.self) ?? 0, format: .number.precision(.fractionLength(0...1))) Wh") }
                }
            }
            .chartYAxis {
                AxisMarks(preset: .extended, position: .leading) { _ in
                    AxisValueLabel(centered: true, horizontalSpacing: 8)
                }
            }
            .chartXScale(range: .plotDimension(endPadding: 32))
            .chartYSelection(value: $selectedName)
            .frame(height: CGFloat(top.count) * 30 + 50)

            if let app = top.first(where: { labels[$0.bundleID] == selectedName }) {
                AppSummary(app: app)
                    .transition(.opacity)
            }
        }
        .padding(.vertical, 8)
        .animation(.default, value: selectedName)
    }
}
