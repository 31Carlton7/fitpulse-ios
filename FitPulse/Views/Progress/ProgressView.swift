import SwiftUI
import Charts

struct ProgressView: View {
    @Environment(AppState.self) private var appState
    @State private var selectedTimeframe: Timeframe = .week

    enum Timeframe: String, CaseIterable {
        case week = "Week"
        case month = "Month"
    }

    var body: some View {
        NavigationStack {
            ScrollView(showsIndicators: false) {
                VStack(spacing: 24) {
                    timeframePicker
                    caloriesChart
                    workoutFrequencyChart
                    categoryBreakdown
                    personalRecords
                }
                .padding(.bottom, 100)
            }
            .background(Theme.background)
            .navigationTitle("Progress")
            .navigationBarTitleDisplayMode(.large)
            .toolbarColorScheme(.dark, for: .navigationBar)
        }
    }

    // MARK: - Timeframe Picker
    private var timeframePicker: some View {
        HStack(spacing: 4) {
            ForEach(Timeframe.allCases, id: \.self) { tf in
                Button {
                    withAnimation(.spring(response: 0.3)) {
                        selectedTimeframe = tf
                    }
                } label: {
                    Text(tf.rawValue)
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundStyle(selectedTimeframe == tf ? .white : Theme.textSecondary)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 10)
                        .background(
                            RoundedRectangle(cornerRadius: 10)
                                .fill(selectedTimeframe == tf ? Theme.primaryBlue.opacity(0.3) : Color.clear)
                        )
                }
            }
        }
        .padding(4)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Theme.cardBackground)
        )
        .padding(.horizontal, 20)
    }

    // MARK: - Calories Chart
    private var caloriesChart: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Calories Burned")
                        .font(.system(size: 16, weight: .bold))
                        .foregroundStyle(.white)

                    Text(selectedTimeframe == .week ? "This Week" : "This Month")
                        .font(.system(size: 13, weight: .medium))
                        .foregroundStyle(Theme.textSecondary)
                }

                Spacer()

                VStack(alignment: .trailing, spacing: 4) {
                    Text("2,630")
                        .font(.system(size: 22, weight: .bold, design: .rounded))
                        .foregroundStyle(Theme.energyOrange)
                    Text("total cal")
                        .font(.system(size: 12, weight: .medium))
                        .foregroundStyle(Theme.textSecondary)
                }
            }

            Chart {
                ForEach(MockData.weeklyCalories) { point in
                    BarMark(
                        x: .value("Day", point.day),
                        y: .value("Calories", point.value)
                    )
                    .foregroundStyle(
                        LinearGradient(
                            colors: [Theme.energyOrange, Theme.energyOrange.opacity(0.5)],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
                    .cornerRadius(6)
                }
            }
            .chartXAxis {
                AxisMarks { _ in
                    AxisValueLabel()
                        .foregroundStyle(Theme.textSecondary)
                }
            }
            .chartYAxis {
                AxisMarks(position: .leading) { _ in
                    AxisValueLabel()
                        .foregroundStyle(Theme.textTertiary)
                    AxisGridLine()
                        .foregroundStyle(Color.white.opacity(0.05))
                }
            }
            .frame(height: 200)
        }
        .padding(20)
        .glassCard()
        .padding(.horizontal, 20)
    }

    // MARK: - Workout Frequency
    private var workoutFrequencyChart: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack {
                Text("Active Minutes")
                    .font(.system(size: 16, weight: .bold))
                    .foregroundStyle(.white)
                Spacer()
                Text("270 min")
                    .font(.system(size: 18, weight: .bold, design: .rounded))
                    .foregroundStyle(Theme.primaryCyan)
            }

            Chart {
                ForEach(MockData.weeklyMinutes) { point in
                    AreaMark(
                        x: .value("Day", point.day),
                        y: .value("Minutes", point.value)
                    )
                    .foregroundStyle(
                        LinearGradient(
                            colors: [Theme.primaryCyan.opacity(0.3), Theme.primaryCyan.opacity(0.02)],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
                    .interpolationMethod(.catmullRom)

                    LineMark(
                        x: .value("Day", point.day),
                        y: .value("Minutes", point.value)
                    )
                    .foregroundStyle(Theme.primaryCyan)
                    .interpolationMethod(.catmullRom)
                    .lineStyle(StrokeStyle(lineWidth: 2.5))

                    PointMark(
                        x: .value("Day", point.day),
                        y: .value("Minutes", point.value)
                    )
                    .foregroundStyle(Theme.primaryCyan)
                    .symbolSize(point.value > 0 ? 40 : 0)
                }
            }
            .chartXAxis {
                AxisMarks { _ in
                    AxisValueLabel()
                        .foregroundStyle(Theme.textSecondary)
                }
            }
            .chartYAxis {
                AxisMarks(position: .leading) { _ in
                    AxisValueLabel()
                        .foregroundStyle(Theme.textTertiary)
                    AxisGridLine()
                        .foregroundStyle(Color.white.opacity(0.05))
                }
            }
            .frame(height: 180)
        }
        .padding(20)
        .glassCard()
        .padding(.horizontal, 20)
    }

    // MARK: - Category Breakdown
    private var categoryBreakdown: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("Workout Mix")
                .font(.system(size: 16, weight: .bold))
                .foregroundStyle(.white)

            let breakdown = categoryData

            ForEach(breakdown, id: \.category) { item in
                HStack(spacing: 12) {
                    Image(systemName: item.category.icon)
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundStyle(item.category.color)
                        .frame(width: 24)

                    Text(item.category.rawValue)
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundStyle(.white)
                        .frame(width: 70, alignment: .leading)

                    GeometryReader { geometry in
                        RoundedRectangle(cornerRadius: 4)
                            .fill(item.category.color.opacity(0.15))
                            .overlay(alignment: .leading) {
                                RoundedRectangle(cornerRadius: 4)
                                    .fill(item.category.color)
                                    .frame(width: geometry.size.width * item.percentage)
                            }
                    }
                    .frame(height: 16)

                    Text("\(item.count)")
                        .font(.system(size: 13, weight: .bold, design: .rounded))
                        .foregroundStyle(Theme.textSecondary)
                        .frame(width: 24)
                }
            }
        }
        .padding(20)
        .glassCard()
        .padding(.horizontal, 20)
    }

    private struct CategoryItem {
        let category: WorkoutCategory
        let count: Int
        let percentage: Double
    }

    private var categoryData: [CategoryItem] {
        let grouped = Dictionary(grouping: appState.workouts, by: { $0.category })
        let total = max(appState.workouts.count, 1)
        return WorkoutCategory.allCases.compactMap { cat in
            let count = grouped[cat]?.count ?? 0
            guard count > 0 else { return nil }
            return CategoryItem(category: cat, count: count, percentage: Double(count) / Double(total))
        }
        .sorted { $0.count > $1.count }
    }

    // MARK: - Personal Records
    private var personalRecords: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack {
                Text("Personal Records")
                    .font(.system(size: 16, weight: .bold))
                    .foregroundStyle(.white)
                Spacer()
                Image(systemName: "trophy.fill")
                    .foregroundStyle(Theme.yellow)
            }

            LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 12), count: 2), spacing: 12) {
                prCard(title: "Longest Workout", value: "75 min", icon: "clock.fill", color: Theme.primaryBlue)
                prCard(title: "Most Calories", value: "520 cal", icon: "flame.fill", color: Theme.energyOrange)
                prCard(title: "Highest HR", value: "189 bpm", icon: "heart.fill", color: Theme.heartRed)
                prCard(title: "Best Streak", value: "12 days", icon: "bolt.fill", color: Theme.accentGreen)
            }
        }
        .padding(20)
        .glassCard()
        .padding(.horizontal, 20)
    }

    private func prCard(title: String, value: String, icon: String, color: Color) -> some View {
        VStack(spacing: 8) {
            Image(systemName: icon)
                .font(.system(size: 20, weight: .semibold))
                .foregroundStyle(color)

            Text(value)
                .font(.system(size: 18, weight: .bold, design: .rounded))
                .foregroundStyle(.white)

            Text(title)
                .font(.system(size: 11, weight: .medium))
                .foregroundStyle(Theme.textSecondary)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 14)
        .background(
            RoundedRectangle(cornerRadius: 14)
                .fill(color.opacity(0.08))
        )
    }
}
