import SwiftUI

struct WorkoutLoggingView: View {
    @Environment(AppState.self) private var appState
    @Environment(\.dismiss) private var dismiss

    @State private var selectedCategory: WorkoutCategory = .running
    @State private var selectedIntensity: Intensity = .moderate
    @State private var timerRunning = false
    @State private var elapsedSeconds: Int = 0
    @State private var timer: Timer?
    @State private var notes: String = ""
    @State private var showSaveConfirmation = false

    var body: some View {
        NavigationStack {
            ScrollView(showsIndicators: false) {
                VStack(spacing: 28) {
                    timerSection
                    categorySection
                    intensitySection
                    liveStatsSection
                    notesSection
                    saveButton
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 40)
            }
            .background(Theme.background)
            .navigationTitle("Log Workout")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Cancel") { dismiss() }
                        .foregroundStyle(Theme.textSecondary)
                }
            }
            .overlay {
                if showSaveConfirmation {
                    saveConfirmationOverlay
                }
            }
        }
    }

    // MARK: - Timer
    private var timerSection: some View {
        VStack(spacing: 20) {
            ZStack {
                // Outer glow ring
                Circle()
                    .stroke(
                        selectedCategory.color.opacity(timerRunning ? 0.3 : 0.1),
                        lineWidth: 4
                    )
                    .frame(width: 220, height: 220)
                    .shadow(color: selectedCategory.color.opacity(timerRunning ? 0.4 : 0), radius: 20)
                    .animation(.easeInOut(duration: 1).repeatForever(autoreverses: true), value: timerRunning)

                // Progress ring
                Circle()
                    .trim(from: 0, to: timerRunning ? Double(elapsedSeconds % 60) / 60.0 : 0)
                    .stroke(
                        selectedCategory.gradient,
                        style: StrokeStyle(lineWidth: 8, lineCap: .round)
                    )
                    .frame(width: 200, height: 200)
                    .rotationEffect(.degrees(-90))

                // Timer display
                VStack(spacing: 4) {
                    Text(formatTime(elapsedSeconds))
                        .font(.system(size: 48, weight: .bold, design: .monospaced))
                        .foregroundStyle(.white)

                    Text(timerRunning ? "In Progress" : "Ready")
                        .font(.system(size: 14, weight: .medium))
                        .foregroundStyle(timerRunning ? selectedCategory.color : Theme.textSecondary)
                }
            }
            .padding(.top, 10)

            // Timer controls
            HStack(spacing: 20) {
                Button {
                    elapsedSeconds = 0
                    timerRunning = false
                    timer?.invalidate()
                } label: {
                    Image(systemName: "arrow.counterclockwise")
                        .font(.system(size: 20, weight: .semibold))
                        .foregroundStyle(Theme.textSecondary)
                        .frame(width: 56, height: 56)
                        .background(Theme.surfaceGray)
                        .clipShape(Circle())
                }

                Button {
                    toggleTimer()
                } label: {
                    Image(systemName: timerRunning ? "pause.fill" : "play.fill")
                        .font(.system(size: 28, weight: .bold))
                        .foregroundStyle(.white)
                        .frame(width: 72, height: 72)
                        .background(selectedCategory.gradient)
                        .clipShape(Circle())
                        .shadow(color: selectedCategory.color.opacity(0.5), radius: 12, x: 0, y: 4)
                }

                Button {
                    // Lap marker placeholder
                } label: {
                    Image(systemName: "flag.fill")
                        .font(.system(size: 20, weight: .semibold))
                        .foregroundStyle(Theme.textSecondary)
                        .frame(width: 56, height: 56)
                        .background(Theme.surfaceGray)
                        .clipShape(Circle())
                }
            }
        }
    }

    // MARK: - Category Selection
    private var categorySection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Workout Type")
                .font(.system(size: 16, weight: .bold))
                .foregroundStyle(.white)

            LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 12), count: 3), spacing: 12) {
                ForEach(WorkoutCategory.allCases) { category in
                    Button {
                        withAnimation(.spring(response: 0.3)) {
                            selectedCategory = category
                        }
                    } label: {
                        VStack(spacing: 8) {
                            Image(systemName: category.icon)
                                .font(.system(size: 24, weight: .semibold))
                                .foregroundStyle(selectedCategory == category ? .white : category.color)

                            Text(category.rawValue)
                                .font(.system(size: 12, weight: .semibold))
                                .foregroundStyle(selectedCategory == category ? .white : Theme.textSecondary)
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .background(
                            RoundedRectangle(cornerRadius: 16)
                                .fill(selectedCategory == category ? category.color.opacity(0.3) : Theme.cardBackground)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 16)
                                        .stroke(
                                            selectedCategory == category ? category.color.opacity(0.5) : Color.white.opacity(0.06),
                                            lineWidth: 1
                                        )
                                )
                        )
                    }
                }
            }
        }
    }

    // MARK: - Intensity
    private var intensitySection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Intensity")
                .font(.system(size: 16, weight: .bold))
                .foregroundStyle(.white)

            HStack(spacing: 10) {
                ForEach(Intensity.allCases, id: \.self) { intensity in
                    Button {
                        withAnimation(.spring(response: 0.3)) {
                            selectedIntensity = intensity
                        }
                    } label: {
                        Text(intensity.rawValue)
                            .font(.system(size: 13, weight: .semibold))
                            .foregroundStyle(selectedIntensity == intensity ? .white : Theme.textSecondary)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 12)
                            .background(
                                RoundedRectangle(cornerRadius: 12)
                                    .fill(selectedIntensity == intensity ? intensity.color.opacity(0.3) : Theme.cardBackground)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 12)
                                            .stroke(
                                                selectedIntensity == intensity ? intensity.color.opacity(0.5) : Color.white.opacity(0.06),
                                                lineWidth: 1
                                            )
                                    )
                            )
                    }
                }
            }
        }
    }

    // MARK: - Live Stats
    private var liveStatsSection: some View {
        HStack(spacing: 12) {
            liveStatCard(
                icon: "flame.fill",
                value: "\(estimatedCalories)",
                label: "Calories",
                color: Theme.energyOrange
            )
            liveStatCard(
                icon: "heart.fill",
                value: timerRunning ? "\(Int.random(in: 120...165))" : "--",
                label: "Heart Rate",
                color: Theme.heartRed
            )
            liveStatCard(
                icon: "bolt.fill",
                value: selectedIntensity.rawValue,
                label: "Intensity",
                color: selectedIntensity.color
            )
        }
    }

    private func liveStatCard(icon: String, value: String, label: String, color: Color) -> some View {
        VStack(spacing: 6) {
            Image(systemName: icon)
                .font(.system(size: 16, weight: .semibold))
                .foregroundStyle(color)

            Text(value)
                .font(.system(size: 20, weight: .bold, design: .rounded))
                .foregroundStyle(.white)

            Text(label)
                .font(.system(size: 11, weight: .medium))
                .foregroundStyle(Theme.textSecondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 16)
        .glassCard()
    }

    // MARK: - Notes
    private var notesSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Notes")
                .font(.system(size: 16, weight: .bold))
                .foregroundStyle(.white)

            TextField("How did it feel?", text: $notes, axis: .vertical)
                .lineLimit(3...5)
                .font(.system(size: 14))
                .foregroundStyle(.white)
                .padding(14)
                .background(
                    RoundedRectangle(cornerRadius: 14)
                        .fill(Theme.cardBackground)
                        .overlay(
                            RoundedRectangle(cornerRadius: 14)
                                .stroke(Color.white.opacity(0.06), lineWidth: 1)
                        )
                )
        }
    }

    // MARK: - Save Button
    private var saveButton: some View {
        Button {
            saveWorkout()
        } label: {
            HStack(spacing: 8) {
                Image(systemName: "checkmark.circle.fill")
                    .font(.system(size: 18, weight: .semibold))
                Text("Save Workout")
                    .font(.system(size: 17, weight: .bold))
            }
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 16)
            .background(
                RoundedRectangle(cornerRadius: 16)
                    .fill(selectedCategory.gradient)
                    .shadow(color: selectedCategory.color.opacity(0.4), radius: 12, x: 0, y: 4)
            )
        }
        .disabled(elapsedSeconds == 0 && !timerRunning)
        .opacity(elapsedSeconds == 0 && !timerRunning ? 0.5 : 1)
    }

    // MARK: - Save Confirmation
    private var saveConfirmationOverlay: some View {
        ZStack {
            Color.black.opacity(0.6)
                .ignoresSafeArea()

            VStack(spacing: 20) {
                Image(systemName: "checkmark.circle.fill")
                    .font(.system(size: 64))
                    .foregroundStyle(Theme.accentGreen)

                Text("Workout Saved!")
                    .font(.system(size: 24, weight: .bold))
                    .foregroundStyle(.white)

                Text("\(estimatedCalories) cal \u{2022} \(formatTime(elapsedSeconds))")
                    .font(.system(size: 16, weight: .medium))
                    .foregroundStyle(Theme.textSecondary)
            }
            .padding(40)
            .glassCard()
            .transition(.scale.combined(with: .opacity))
        }
    }

    // MARK: - Helpers
    private var estimatedCalories: Int {
        let minutes = Double(elapsedSeconds) / 60.0
        return Int(minutes * selectedCategory.caloriesPerMinute * selectedIntensity.multiplier)
    }

    private func formatTime(_ seconds: Int) -> String {
        let h = seconds / 3600
        let m = (seconds % 3600) / 60
        let s = seconds % 60
        if h > 0 {
            return String(format: "%d:%02d:%02d", h, m, s)
        }
        return String(format: "%02d:%02d", m, s)
    }

    private func toggleTimer() {
        timerRunning.toggle()
        if timerRunning {
            timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { _ in
                elapsedSeconds += 1
            }
        } else {
            timer?.invalidate()
        }
    }

    private func saveWorkout() {
        timer?.invalidate()
        timerRunning = false

        let durationMinutes = max(elapsedSeconds / 60, 1)
        let workout = Workout(
            category: selectedCategory,
            intensity: selectedIntensity,
            durationMinutes: durationMinutes,
            caloriesBurned: estimatedCalories,
            heartRateAvg: Int.random(in: 120...155),
            heartRateMax: Int.random(in: 160...185),
            notes: notes
        )

        appState.addWorkout(workout)

        withAnimation(.spring(response: 0.5)) {
            showSaveConfirmation = true
        }

        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            dismiss()
        }
    }
}
