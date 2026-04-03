import SwiftUI

struct ProfileView: View {
    @Environment(AppState.self) private var appState
    @State private var showAllAchievements = false

    var body: some View {
        NavigationStack {
            ScrollView(showsIndicators: false) {
                VStack(spacing: 24) {
                    profileHeader
                    statsOverview
                    streakSection
                    achievementsSection
                }
                .padding(.bottom, 100)
            }
            .background(Theme.background)
            .navigationTitle("Profile")
            .navigationBarTitleDisplayMode(.large)
            .toolbarColorScheme(.dark, for: .navigationBar)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button(action: {}) {
                        Image(systemName: "gearshape.fill")
                            .foregroundStyle(Theme.textSecondary)
                    }
                }
            }
        }
    }

    // MARK: - Profile Header
    private var profileHeader: some View {
        VStack(spacing: 16) {
            ZStack {
                Circle()
                    .fill(
                        LinearGradient(
                            colors: [Theme.primaryBlue, Theme.primaryCyan],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 90, height: 90)
                    .shadow(color: Theme.primaryBlue.opacity(0.4), radius: 16, x: 0, y: 4)

                Text(String(appState.userName.prefix(1)))
                    .font(.system(size: 36, weight: .bold, design: .rounded))
                    .foregroundStyle(.white)
            }

            VStack(spacing: 4) {
                Text(appState.userName)
                    .font(.system(size: 24, weight: .bold, design: .rounded))
                    .foregroundStyle(.white)

                Text("Member since \(appState.memberSince)")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundStyle(Theme.textSecondary)
            }
        }
        .padding(.top, 10)
    }

    // MARK: - Stats Overview
    private var statsOverview: some View {
        HStack(spacing: 0) {
            profileStat(value: "\(appState.totalWorkouts)", label: "Workouts")
            Divider()
                .frame(height: 40)
                .background(Color.white.opacity(0.1))
            profileStat(value: "\(appState.currentStreak)", label: "Day Streak")
            Divider()
                .frame(height: 40)
                .background(Color.white.opacity(0.1))
            profileStat(value: "\(appState.achievements.filter(\.isUnlocked).count)", label: "Badges")
        }
        .padding(.vertical, 20)
        .glassCard()
        .padding(.horizontal, 20)
    }

    private func profileStat(value: String, label: String) -> some View {
        VStack(spacing: 4) {
            Text(value)
                .font(.system(size: 24, weight: .bold, design: .rounded))
                .foregroundStyle(.white)
            Text(label)
                .font(.system(size: 12, weight: .medium))
                .foregroundStyle(Theme.textSecondary)
        }
        .frame(maxWidth: .infinity)
    }

    // MARK: - Streak
    private var streakSection: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack {
                Text("Weekly Activity")
                    .font(.system(size: 16, weight: .bold))
                    .foregroundStyle(.white)
                Spacer()
            }

            HStack(spacing: 8) {
                ForEach(weekDays, id: \.self) { day in
                    VStack(spacing: 8) {
                        ZStack {
                            Circle()
                                .fill(day.isActive ? Theme.accentGreen.opacity(0.2) : Theme.surfaceGray)
                                .frame(width: 36, height: 36)

                            if day.isActive {
                                Image(systemName: "checkmark")
                                    .font(.system(size: 14, weight: .bold))
                                    .foregroundStyle(Theme.accentGreen)
                            }
                        }

                        Text(day.label)
                            .font(.system(size: 11, weight: .medium))
                            .foregroundStyle(day.isToday ? .white : Theme.textSecondary)
                    }
                    .frame(maxWidth: .infinity)
                }
            }
        }
        .padding(20)
        .glassCard()
        .padding(.horizontal, 20)
    }

    private struct WeekDay: Hashable {
        let label: String
        let isActive: Bool
        let isToday: Bool
    }

    private var weekDays: [WeekDay] {
        let labels = ["M", "T", "W", "T", "F", "S", "S"]
        let active = [true, true, true, false, true, true, false]
        let todayIndex = (Calendar.current.component(.weekday, from: Date()) + 5) % 7
        return labels.enumerated().map { index, label in
            WeekDay(label: label, isActive: active[index], isToday: index == todayIndex)
        }
    }

    // MARK: - Achievements
    private var achievementsSection: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack {
                Text("Achievements")
                    .font(.system(size: 16, weight: .bold))
                    .foregroundStyle(.white)

                Spacer()

                Button {
                    showAllAchievements.toggle()
                } label: {
                    Text(showAllAchievements ? "Show Less" : "See All")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundStyle(Theme.primaryCyan)
                }
            }
            .padding(.horizontal, 20)

            let displayedAchievements = showAllAchievements ? appState.achievements : Array(appState.achievements.prefix(6))

            LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 12), count: 3), spacing: 12) {
                ForEach(displayedAchievements) { achievement in
                    AchievementBadge(achievement: achievement)
                }
            }
            .padding(.horizontal, 20)
        }
    }
}

struct AchievementBadge: View {
    let achievement: Achievement
    @State private var appeared = false

    var body: some View {
        VStack(spacing: 8) {
            ZStack {
                Circle()
                    .fill(
                        achievement.isUnlocked
                            ? achievement.color.opacity(0.2)
                            : Theme.surfaceGray
                    )
                    .frame(width: 56, height: 56)

                if achievement.isUnlocked {
                    Circle()
                        .stroke(achievement.color.opacity(0.4), lineWidth: 2)
                        .frame(width: 56, height: 56)
                        .scaleEffect(appeared ? 1 : 0.5)
                        .opacity(appeared ? 1 : 0)
                }

                Image(systemName: achievement.icon)
                    .font(.system(size: 22, weight: .semibold))
                    .foregroundStyle(
                        achievement.isUnlocked ? achievement.color : Theme.textTertiary
                    )
            }
            .shadow(color: achievement.isUnlocked ? achievement.color.opacity(0.3) : .clear, radius: 8)

            Text(achievement.title)
                .font(.system(size: 11, weight: .semibold))
                .foregroundStyle(achievement.isUnlocked ? .white : Theme.textTertiary)
                .multilineTextAlignment(.center)
                .lineLimit(2)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 12)
        .glassCard()
        .opacity(achievement.isUnlocked ? 1 : 0.6)
        .onAppear {
            withAnimation(.spring(response: 0.6, dampingFraction: 0.6).delay(0.1)) {
                appeared = true
            }
        }
    }
}
