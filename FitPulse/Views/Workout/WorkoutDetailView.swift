import SwiftUI
import Charts

struct WorkoutDetailView: View {
    let workout: Workout
    @State private var appeared = false

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 24) {
                heroSection
                statsGrid
                heartRateSection
                effortGraphSection
                splitTimesSection
                notesSection
            }
            .padding(.bottom, 40)
        }
        .background(Theme.background)
        .navigationBarTitleDisplayMode(.inline)
        .onAppear { appeared = true }
    }

    // MARK: - Hero
    private var heroSection: some View {
        ZStack(alignment: .bottomLeading) {
            RoundedRectangle(cornerRadius: 0)
                .fill(
                    LinearGradient(
                        colors: [
                            workout.category.color.opacity(0.4),
                            workout.category.color.opacity(0.1),
                            Theme.background
                        ],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
                .frame(height: 220)

            VStack(alignment: .leading, spacing: 8) {
                HStack(spacing: 10) {
                    Image(systemName: workout.category.icon)
                        .font(.system(size: 32, weight: .bold))
                        .foregroundStyle(workout.category.color)

                    VStack(alignment: .leading, spacing: 2) {
                        Text(workout.category.rawValue)
                            .font(.system(size: 28, weight: .bold, design: .rounded))
                            .foregroundStyle(.white)

                        Text("\(workout.formattedDate) at \(workout.formattedTime)")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundStyle(Theme.textSecondary)
                    }
                }

                HStack(spacing: 4) {
                    Text(workout.intensity.rawValue)
                        .font(.system(size: 13, weight: .bold))
                        .foregroundStyle(workout.intensity.color)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 4)
                        .background(
                            Capsule().fill(workout.intensity.color.opacity(0.2))
                        )
                }
            }
            .padding(20)
        }
    }

    // MARK: - Stats Grid
    private var statsGrid: some View {
        LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 12), count: 2), spacing: 12) {
            detailStatCard(icon: "clock.fill", title: "Duration", value: workout.formattedDuration, color: Theme.primaryBlue)
            detailStatCard(icon: "flame.fill", title: "Calories", value: "\(workout.caloriesBurned) cal", color: Theme.energyOrange)
            detailStatCard(icon: "heart.fill", title: "Avg Heart Rate", value: "\(workout.heartRateAvg) bpm", color: Theme.heartRed)
            detailStatCard(icon: "heart.circle.fill", title: "Max Heart Rate", value: "\(workout.heartRateMax) bpm", color: Theme.pink)
        }
        .padding(.horizontal, 20)
    }

    private func detailStatCard(icon: String, title: String, value: String, color: Color) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 6) {
                Image(systemName: icon)
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundStyle(color)
                Text(title)
                    .font(.system(size: 12, weight: .medium))
                    .foregroundStyle(Theme.textSecondary)
            }

            Text(value)
                .font(.system(size: 22, weight: .bold, design: .rounded))
                .foregroundStyle(.white)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(16)
        .glassCard()
    }

    // MARK: - Heart Rate Zones
    private var heartRateSection: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("Heart Rate Zones")
                .font(.system(size: 18, weight: .bold))
                .foregroundStyle(.white)
                .padding(.horizontal, 20)

            VStack(spacing: 8) {
                ForEach(MockData.heartRateZones) { zone in
                    HStack(spacing: 12) {
                        Circle()
                            .fill(zone.color)
                            .frame(width: 8, height: 8)

                        Text(zone.name)
                            .font(.system(size: 13, weight: .semibold))
                            .foregroundStyle(.white)
                            .frame(width: 70, alignment: .leading)

                        GeometryReader { geometry in
                            RoundedRectangle(cornerRadius: 4)
                                .fill(zone.color.opacity(0.3))
                                .frame(width: geometry.size.width)
                                .overlay(alignment: .leading) {
                                    RoundedRectangle(cornerRadius: 4)
                                        .fill(zone.color)
                                        .frame(width: appeared ? geometry.size.width * zone.percentage : 0)
                                        .animation(.spring(response: 0.8, dampingFraction: 0.7).delay(0.1), value: appeared)
                                }
                        }
                        .frame(height: 20)

                        Text("\(zone.minutes)m")
                            .font(.system(size: 12, weight: .bold, design: .rounded))
                            .foregroundStyle(Theme.textSecondary)
                            .frame(width: 30)
                    }
                }
            }
            .padding(16)
            .glassCard()
            .padding(.horizontal, 20)
        }
    }

    // MARK: - Effort Graph
    private var effortGraphSection: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("Effort Over Time")
                .font(.system(size: 18, weight: .bold))
                .foregroundStyle(.white)
                .padding(.horizontal, 20)

            Chart {
                ForEach(effortData, id: \.minute) { point in
                    AreaMark(
                        x: .value("Minute", point.minute),
                        y: .value("Effort", point.effort)
                    )
                    .foregroundStyle(
                        LinearGradient(
                            colors: [workout.category.color.opacity(0.3), workout.category.color.opacity(0.05)],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
                    .interpolationMethod(.catmullRom)

                    LineMark(
                        x: .value("Minute", point.minute),
                        y: .value("Effort", point.effort)
                    )
                    .foregroundStyle(workout.category.color)
                    .interpolationMethod(.catmullRom)
                    .lineStyle(StrokeStyle(lineWidth: 2))
                }
            }
            .chartXAxis {
                AxisMarks(values: .automatic(desiredCount: 5)) { _ in
                    AxisValueLabel()
                        .foregroundStyle(Theme.textSecondary)
                }
            }
            .chartYAxis {
                AxisMarks { _ in
                    AxisValueLabel()
                        .foregroundStyle(Theme.textSecondary)
                }
            }
            .frame(height: 180)
            .padding(16)
            .glassCard()
            .padding(.horizontal, 20)
        }
    }

    // MARK: - Split Times
    private var splitTimesSection: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("Splits")
                .font(.system(size: 18, weight: .bold))
                .foregroundStyle(.white)
                .padding(.horizontal, 20)

            VStack(spacing: 0) {
                ForEach(Array(splitTimes.enumerated()), id: \.offset) { index, split in
                    HStack {
                        Text("Split \(index + 1)")
                            .font(.system(size: 14, weight: .semibold))
                            .foregroundStyle(.white)

                        Spacer()

                        Text(split.pace)
                            .font(.system(size: 14, weight: .medium, design: .monospaced))
                            .foregroundStyle(Theme.textSecondary)

                        Text(split.time)
                            .font(.system(size: 14, weight: .bold, design: .monospaced))
                            .foregroundStyle(split.isBest ? Theme.accentGreen : .white)
                            .frame(width: 70, alignment: .trailing)

                        if split.isBest {
                            Image(systemName: "star.fill")
                                .font(.system(size: 10))
                                .foregroundStyle(Theme.accentGreen)
                        }
                    }
                    .padding(.vertical, 12)
                    .padding(.horizontal, 16)

                    if index < splitTimes.count - 1 {
                        Divider()
                            .background(Color.white.opacity(0.06))
                    }
                }
            }
            .glassCard()
            .padding(.horizontal, 20)
        }
    }

    // MARK: - Notes
    private var notesSection: some View {
        Group {
            if !workout.notes.isEmpty {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Notes")
                        .font(.system(size: 18, weight: .bold))
                        .foregroundStyle(.white)

                    Text(workout.notes)
                        .font(.system(size: 14, weight: .regular))
                        .foregroundStyle(Theme.textSecondary)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(16)
                        .glassCard()
                }
                .padding(.horizontal, 20)
            }
        }
    }

    // MARK: - Mock Data
    private struct EffortPoint {
        let minute: Int
        let effort: Double
    }

    private var effortData: [EffortPoint] {
        let count = workout.durationMinutes
        return stride(from: 0, to: count, by: max(1, count / 20)).map { minute in
            let phase = Double(minute) / Double(count)
            let base: Double
            if phase < 0.1 {
                base = 30 + phase * 400
            } else if phase < 0.8 {
                base = 70 + sin(phase * .pi * 4) * 15
            } else {
                base = 70 - (phase - 0.8) * 200
            }
            return EffortPoint(minute: minute, effort: max(20, min(100, base + Double.random(in: -5...5))))
        }
    }

    private struct SplitTime {
        let time: String
        let pace: String
        let isBest: Bool
    }

    private var splitTimes: [SplitTime] {
        let count = max(3, workout.durationMinutes / 10)
        return (0..<min(count, 6)).map { i in
            let baseMinutes = Int.random(in: 4...6)
            let seconds = Int.random(in: 10...55)
            return SplitTime(
                time: "\(baseMinutes):\(String(format: "%02d", seconds))",
                pace: "\(baseMinutes + 1):\(String(format: "%02d", Int.random(in: 0...59)))/mi",
                isBest: i == 2
            )
        }
    }
}
