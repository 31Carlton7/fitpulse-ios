import SwiftUI

struct GoalsView: View {
    @Environment(AppState.self) private var appState
    @State private var showAddGoal = false

    var body: some View {
        NavigationStack {
            ScrollView(showsIndicators: false) {
                VStack(spacing: 24) {
                    overallProgress
                    activeGoals
                    motivationCard
                }
                .padding(.bottom, 100)
            }
            .background(Theme.background)
            .navigationTitle("Goals")
            .navigationBarTitleDisplayMode(.large)
            .toolbarColorScheme(.dark, for: .navigationBar)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button(action: { showAddGoal = true }) {
                        Image(systemName: "plus.circle.fill")
                            .font(.system(size: 22))
                            .foregroundStyle(Theme.primaryCyan)
                    }
                }
            }
        }
    }

    // MARK: - Overall Progress
    private var overallProgress: some View {
        VStack(spacing: 16) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Overall Progress")
                        .font(.system(size: 18, weight: .bold))
                        .foregroundStyle(.white)
                    Text("\(completedGoals) of \(appState.goals.count) goals on track")
                        .font(.system(size: 13, weight: .medium))
                        .foregroundStyle(Theme.textSecondary)
                }
                Spacer()

                ZStack {
                    ProgressRing(
                        progress: overallPercentage,
                        lineWidth: 8,
                        gradient: Theme.primaryGradient,
                        size: 64
                    )

                    Text("\(Int(overallPercentage * 100))%")
                        .font(.system(size: 14, weight: .bold, design: .rounded))
                        .foregroundStyle(.white)
                }
            }
        }
        .padding(20)
        .glassCard()
        .padding(.horizontal, 20)
    }

    private var completedGoals: Int {
        appState.goals.filter { $0.progress >= 0.5 }.count
    }

    private var overallPercentage: Double {
        guard !appState.goals.isEmpty else { return 0 }
        return appState.goals.reduce(0) { $0 + $1.progress } / Double(appState.goals.count)
    }

    // MARK: - Active Goals
    private var activeGoals: some View {
        VStack(spacing: 14) {
            HStack {
                Text("Active Goals")
                    .font(.system(size: 18, weight: .bold))
                    .foregroundStyle(.white)
                Spacer()
            }
            .padding(.horizontal, 20)

            ForEach(appState.goals) { goal in
                GoalCard(goal: goal)
            }
            .padding(.horizontal, 20)
        }
    }

    // MARK: - Motivation
    private var motivationCard: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 20)
                .fill(
                    LinearGradient(
                        colors: [
                            Theme.accentGreen.opacity(0.2),
                            Theme.primaryCyan.opacity(0.1),
                            Theme.cardBackground
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(Theme.accentGreen.opacity(0.2), lineWidth: 1)
                )

            VStack(spacing: 12) {
                Image(systemName: "sparkles")
                    .font(.system(size: 28))
                    .foregroundStyle(Theme.yellow)

                Text("Keep Going!")
                    .font(.system(size: 20, weight: .bold))
                    .foregroundStyle(.white)

                Text("You're making incredible progress. Every workout brings you closer to your goals.")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundStyle(Theme.textSecondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 20)
            }
            .padding(24)
        }
        .padding(.horizontal, 20)
    }
}

struct GoalCard: View {
    let goal: FitnessGoal
    @State private var animatedProgress: Double = 0

    var body: some View {
        VStack(spacing: 14) {
            HStack(spacing: 12) {
                ZStack {
                    RoundedRectangle(cornerRadius: 12)
                        .fill(goal.color.opacity(0.15))
                        .frame(width: 44, height: 44)

                    Image(systemName: goal.icon)
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundStyle(goal.color)
                }

                VStack(alignment: .leading, spacing: 2) {
                    Text(goal.title)
                        .font(.system(size: 15, weight: .bold))
                        .foregroundStyle(.white)

                    Text(goal.description)
                        .font(.system(size: 12, weight: .medium))
                        .foregroundStyle(Theme.textSecondary)
                }

                Spacer()

                VStack(alignment: .trailing, spacing: 2) {
                    Text("\(Int(goal.progress * 100))%")
                        .font(.system(size: 16, weight: .bold, design: .rounded))
                        .foregroundStyle(goal.color)

                    if goal.daysRemaining > 0 {
                        Text("\(goal.daysRemaining)d left")
                            .font(.system(size: 11, weight: .medium))
                            .foregroundStyle(Theme.textTertiary)
                    }
                }
            }

            // Progress bar
            GeometryReader { geometry in
                ZStack(alignment: .leading) {
                    RoundedRectangle(cornerRadius: 6)
                        .fill(goal.color.opacity(0.12))

                    RoundedRectangle(cornerRadius: 6)
                        .fill(
                            LinearGradient(
                                colors: [goal.color, goal.color.opacity(0.7)],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .frame(width: geometry.size.width * animatedProgress)
                        .shadow(color: goal.color.opacity(0.4), radius: 4, x: 0, y: 0)
                }
            }
            .frame(height: 10)

            // Value labels
            HStack {
                Text("\(Int(goal.currentValue)) \(goal.unit)")
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundStyle(Theme.textSecondary)

                Spacer()

                Text("\(Int(goal.targetValue)) \(goal.unit)")
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundStyle(Theme.textTertiary)
            }
        }
        .padding(16)
        .glassCard()
        .onAppear {
            withAnimation(.spring(response: 1.0, dampingFraction: 0.8).delay(0.1)) {
                animatedProgress = goal.progress
            }
        }
    }
}
