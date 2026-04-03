import SwiftUI

struct HomeView: View {
    @Environment(AppState.self) private var appState

    var body: some View {
        NavigationStack {
            ScrollView(showsIndicators: false) {
                VStack(spacing: 24) {
                    headerSection
                    progressRingsSection
                    quickStatsSection
                    recentWorkoutsSection
                    discoverSection
                }
                .padding(.bottom, 100)
            }
            .background(Theme.background)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    VStack(alignment: .leading, spacing: 2) {
                        Text("Good \(greeting)")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundStyle(Theme.textSecondary)
                        Text(appState.userName)
                            .font(.system(size: 24, weight: .bold, design: .rounded))
                            .foregroundStyle(.white)
                    }
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button(action: {}) {
                        Image(systemName: "bell.badge.fill")
                            .font(.system(size: 18))
                            .foregroundStyle(Theme.primaryCyan)
                    }
                }
            }
        }
    }

    // MARK: - Greeting
    private var greeting: String {
        let hour = Calendar.current.component(.hour, from: Date())
        switch hour {
        case 5..<12: return "Morning"
        case 12..<17: return "Afternoon"
        default: return "Evening"
        }
    }

    // MARK: - Header
    private var headerSection: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 24)
                .fill(
                    LinearGradient(
                        colors: [
                            Theme.primaryBlue.opacity(0.25),
                            Theme.primaryCyan.opacity(0.1),
                            Theme.cardBackground
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 24)
                        .stroke(Theme.primaryBlue.opacity(0.2), lineWidth: 1)
                )

            HStack {
                VStack(alignment: .leading, spacing: 8) {
                    HStack(spacing: 6) {
                        Image(systemName: "flame.fill")
                            .foregroundStyle(Theme.energyOrange)
                        Text("\(appState.currentStreak) Day Streak!")
                            .font(.system(size: 16, weight: .bold))
                            .foregroundStyle(.white)
                    }

                    Text("You're on fire! Keep pushing to hit your weekly goal.")
                        .font(.system(size: 13, weight: .regular))
                        .foregroundStyle(Theme.textSecondary)
                        .lineLimit(2)
                }

                Spacer()

                ZStack {
                    Circle()
                        .fill(Theme.energyOrange.opacity(0.15))
                        .frame(width: 64, height: 64)

                    Text("\(appState.currentStreak)")
                        .font(.system(size: 28, weight: .black, design: .rounded))
                        .foregroundStyle(Theme.energyOrange)
                }
            }
            .padding(20)
        }
        .padding(.horizontal, 20)
    }

    // MARK: - Progress Rings
    private var progressRingsSection: some View {
        VStack(spacing: 16) {
            HStack {
                Text("Today's Progress")
                    .font(.system(size: 18, weight: .bold))
                    .foregroundStyle(.white)
                Spacer()
            }
            .padding(.horizontal, 20)

            HStack(spacing: 16) {
                TripleRingView(
                    calorieProgress: appState.calorieProgress,
                    stepProgress: appState.stepProgress,
                    minuteProgress: appState.activeMinutesProgress
                )
                .frame(width: 170)

                VStack(alignment: .leading, spacing: 16) {
                    ringLegend(
                        color: Theme.heartRed,
                        title: "Calories",
                        value: "\(appState.todayCalories)",
                        goal: "/\(appState.calorieGoal) cal"
                    )
                    ringLegend(
                        color: Theme.accentGreen,
                        title: "Steps",
                        value: "\(appState.todaySteps)",
                        goal: "/\(appState.stepGoal)"
                    )
                    ringLegend(
                        color: Theme.primaryBlue,
                        title: "Minutes",
                        value: "\(appState.todayActiveMinutes)",
                        goal: "/\(appState.activeMinutesGoal) min"
                    )
                }
            }
            .padding(20)
            .glassCard()
            .padding(.horizontal, 20)
        }
    }

    private func ringLegend(color: Color, title: String, value: String, goal: String) -> some View {
        HStack(spacing: 10) {
            Circle()
                .fill(color)
                .frame(width: 10, height: 10)

            VStack(alignment: .leading, spacing: 1) {
                Text(title)
                    .font(.system(size: 12, weight: .medium))
                    .foregroundStyle(Theme.textSecondary)

                HStack(alignment: .firstTextBaseline, spacing: 2) {
                    Text(value)
                        .font(.system(size: 18, weight: .bold, design: .rounded))
                        .foregroundStyle(.white)
                    Text(goal)
                        .font(.system(size: 11, weight: .medium))
                        .foregroundStyle(Theme.textTertiary)
                }
            }
        }
    }

    // MARK: - Quick Stats
    private var quickStatsSection: some View {
        HStack(spacing: 12) {
            StatRingCard(
                title: "This Week",
                value: "\(appState.thisWeekWorkouts)",
                unit: "workouts",
                progress: Double(appState.thisWeekWorkouts) / 5.0,
                gradient: Theme.primaryGradient,
                icon: "dumbbell.fill"
            )

            StatRingCard(
                title: "Burned",
                value: "\(appState.thisWeekCalories)",
                unit: "calories",
                progress: Double(appState.thisWeekCalories) / 3000.0,
                gradient: Theme.orangeGradient,
                icon: "flame.fill"
            )

            StatRingCard(
                title: "Avg HR",
                value: "142",
                unit: "bpm",
                progress: 0.72,
                gradient: Theme.redGradient,
                icon: "heart.fill"
            )
        }
        .padding(.horizontal, 20)
    }

    // MARK: - Recent Workouts
    private var recentWorkoutsSection: some View {
        VStack(spacing: 12) {
            HStack {
                Text("Recent Activity")
                    .font(.system(size: 18, weight: .bold))
                    .foregroundStyle(.white)
                Spacer()
                NavigationLink(destination: ActivityFeedView()) {
                    Text("See All")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundStyle(Theme.primaryCyan)
                }
            }
            .padding(.horizontal, 20)

            ForEach(appState.workouts.prefix(3)) { workout in
                NavigationLink(destination: WorkoutDetailView(workout: workout)) {
                    WorkoutRowCard(workout: workout)
                }
                .buttonStyle(.plain)
            }
            .padding(.horizontal, 20)
        }
    }

    // MARK: - Discover
    private var discoverSection: some View {
        VStack(spacing: 12) {
            HStack {
                Text("Discover")
                    .font(.system(size: 18, weight: .bold))
                    .foregroundStyle(.white)
                Spacer()
                NavigationLink(destination: DiscoverView()) {
                    Text("Browse")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundStyle(Theme.primaryCyan)
                }
            }
            .padding(.horizontal, 20)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 14) {
                    ForEach(appState.programs.prefix(3)) { program in
                        MiniProgramCard(program: program)
                    }
                }
                .padding(.horizontal, 20)
            }
        }
    }
}

// MARK: - Workout Row Card
struct WorkoutRowCard: View {
    let workout: Workout

    var body: some View {
        HStack(spacing: 14) {
            ZStack {
                RoundedRectangle(cornerRadius: 14)
                    .fill(workout.category.color.opacity(0.15))
                    .frame(width: 48, height: 48)

                Image(systemName: workout.category.icon)
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundStyle(workout.category.color)
            }

            VStack(alignment: .leading, spacing: 4) {
                Text(workout.category.rawValue)
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundStyle(.white)

                Text("\(workout.formattedDate) \u{2022} \(workout.formattedTime)")
                    .font(.system(size: 12, weight: .medium))
                    .foregroundStyle(Theme.textSecondary)
            }

            Spacer()

            VStack(alignment: .trailing, spacing: 4) {
                Text("\(workout.caloriesBurned) cal")
                    .font(.system(size: 14, weight: .bold, design: .rounded))
                    .foregroundStyle(Theme.energyOrange)

                Text(workout.formattedDuration)
                    .font(.system(size: 12, weight: .medium))
                    .foregroundStyle(Theme.textSecondary)
            }

            Image(systemName: "chevron.right")
                .font(.system(size: 12, weight: .semibold))
                .foregroundStyle(Theme.textTertiary)
        }
        .padding(14)
        .glassCard()
    }
}

// MARK: - Mini Program Card
struct MiniProgramCard: View {
    let program: WorkoutProgram

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            ZStack {
                RoundedRectangle(cornerRadius: 14)
                    .fill(program.category.color.opacity(0.15))
                    .frame(width: 44, height: 44)

                Image(systemName: program.imageSystemName)
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundStyle(program.category.color)
            }

            Text(program.title)
                .font(.system(size: 14, weight: .bold))
                .foregroundStyle(.white)
                .lineLimit(1)

            Text(program.duration)
                .font(.system(size: 12, weight: .medium))
                .foregroundStyle(Theme.textSecondary)
        }
        .frame(width: 140)
        .padding(16)
        .glassCard()
    }
}
