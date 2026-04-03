import SwiftUI

struct DiscoverView: View {
    @Environment(AppState.self) private var appState
    @State private var selectedFilter: WorkoutCategory?
    @State private var searchText = ""

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 24) {
                searchBar
                filterChips
                featuredProgram
                programsSection
                challengesSection
            }
            .padding(.bottom, 100)
        }
        .background(Theme.background)
        .navigationTitle("Discover")
        .navigationBarTitleDisplayMode(.large)
        .toolbarColorScheme(.dark, for: .navigationBar)
    }

    // MARK: - Search
    private var searchBar: some View {
        HStack(spacing: 10) {
            Image(systemName: "magnifyingglass")
                .foregroundStyle(Theme.textSecondary)

            TextField("Search programs & challenges", text: $searchText)
                .font(.system(size: 15))
                .foregroundStyle(.white)
        }
        .padding(14)
        .background(
            RoundedRectangle(cornerRadius: 14)
                .fill(Theme.cardBackground)
                .overlay(
                    RoundedRectangle(cornerRadius: 14)
                        .stroke(Color.white.opacity(0.06), lineWidth: 1)
                )
        )
        .padding(.horizontal, 20)
    }

    // MARK: - Filters
    private var filterChips: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 10) {
                filterChip(title: "All", isSelected: selectedFilter == nil) {
                    withAnimation(.spring(response: 0.3)) { selectedFilter = nil }
                }

                ForEach(WorkoutCategory.allCases) { category in
                    filterChip(
                        title: category.rawValue,
                        isSelected: selectedFilter == category,
                        color: category.color
                    ) {
                        withAnimation(.spring(response: 0.3)) { selectedFilter = category }
                    }
                }
            }
            .padding(.horizontal, 20)
        }
    }

    private func filterChip(title: String, isSelected: Bool, color: Color = Theme.primaryCyan, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 13, weight: .semibold))
                .foregroundStyle(isSelected ? .white : Theme.textSecondary)
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
                .background(
                    Capsule()
                        .fill(isSelected ? color.opacity(0.3) : Theme.cardBackground)
                        .overlay(
                            Capsule()
                                .stroke(isSelected ? color.opacity(0.5) : Color.white.opacity(0.06), lineWidth: 1)
                        )
                )
        }
    }

    // MARK: - Featured
    private var featuredProgram: some View {
        let program = appState.programs[0]

        return ZStack(alignment: .bottomLeading) {
            RoundedRectangle(cornerRadius: 24)
                .fill(
                    LinearGradient(
                        colors: [
                            program.category.color.opacity(0.4),
                            program.category.color.opacity(0.15),
                            Theme.cardBackground
                        ],
                        startPoint: .topTrailing,
                        endPoint: .bottomLeading
                    )
                )
                .frame(height: 200)
                .overlay(
                    RoundedRectangle(cornerRadius: 24)
                        .stroke(program.category.color.opacity(0.2), lineWidth: 1)
                )

            // Decorative icon
            Image(systemName: program.imageSystemName)
                .font(.system(size: 100, weight: .ultraLight))
                .foregroundStyle(program.category.color.opacity(0.1))
                .offset(x: 120, y: -30)

            VStack(alignment: .leading, spacing: 8) {
                HStack(spacing: 6) {
                    Text("FEATURED")
                        .font(.system(size: 10, weight: .bold))
                        .foregroundStyle(program.category.color)
                        .tracking(1.5)

                    Image(systemName: "star.fill")
                        .font(.system(size: 8))
                        .foregroundStyle(Theme.yellow)
                }

                Text(program.title)
                    .font(.system(size: 24, weight: .bold, design: .rounded))
                    .foregroundStyle(.white)

                Text(program.subtitle)
                    .font(.system(size: 14, weight: .medium))
                    .foregroundStyle(Theme.textSecondary)

                HStack(spacing: 12) {
                    Label(program.duration, systemImage: "clock")
                    Label(program.difficulty, systemImage: "chart.bar.fill")
                    Label("\(program.workoutsCount) sessions", systemImage: "figure.run")
                }
                .font(.system(size: 11, weight: .medium))
                .foregroundStyle(Theme.textSecondary)

                Button {
                    // Start program
                } label: {
                    Text("Start Program")
                        .font(.system(size: 14, weight: .bold))
                        .foregroundStyle(.white)
                        .padding(.horizontal, 20)
                        .padding(.vertical, 10)
                        .background(
                            Capsule().fill(program.category.gradient)
                        )
                }
                .padding(.top, 4)
            }
            .padding(24)
        }
        .padding(.horizontal, 20)
    }

    // MARK: - Programs
    private var programsSection: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack {
                Text("Programs")
                    .font(.system(size: 18, weight: .bold))
                    .foregroundStyle(.white)
                Spacer()
            }
            .padding(.horizontal, 20)

            let filtered = selectedFilter == nil
                ? appState.programs
                : appState.programs.filter { $0.category == selectedFilter }

            ForEach(filtered) { program in
                ProgramCard(program: program)
            }
            .padding(.horizontal, 20)
        }
    }

    // MARK: - Challenges
    private var challengesSection: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack {
                Text("Active Challenges")
                    .font(.system(size: 18, weight: .bold))
                    .foregroundStyle(.white)

                Spacer()

                HStack(spacing: 4) {
                    Image(systemName: "person.2.fill")
                        .font(.system(size: 12))
                    Text("Community")
                        .font(.system(size: 12, weight: .semibold))
                }
                .foregroundStyle(Theme.primaryCyan)
            }
            .padding(.horizontal, 20)

            ForEach(appState.challenges) { challenge in
                ChallengeCard(challenge: challenge)
            }
            .padding(.horizontal, 20)
        }
    }
}

// MARK: - Program Card
struct ProgramCard: View {
    let program: WorkoutProgram

    var body: some View {
        HStack(spacing: 16) {
            ZStack {
                RoundedRectangle(cornerRadius: 16)
                    .fill(program.category.color.opacity(0.15))
                    .frame(width: 64, height: 64)

                Image(systemName: program.imageSystemName)
                    .font(.system(size: 26, weight: .semibold))
                    .foregroundStyle(program.category.color)
            }

            VStack(alignment: .leading, spacing: 4) {
                Text(program.title)
                    .font(.system(size: 16, weight: .bold))
                    .foregroundStyle(.white)

                Text(program.subtitle)
                    .font(.system(size: 13, weight: .medium))
                    .foregroundStyle(Theme.textSecondary)
                    .lineLimit(1)

                HStack(spacing: 10) {
                    Label(program.duration, systemImage: "clock")
                    Label(program.difficulty, systemImage: "chart.bar.fill")
                }
                .font(.system(size: 11, weight: .medium))
                .foregroundStyle(Theme.textTertiary)
            }

            Spacer()

            Image(systemName: "chevron.right")
                .font(.system(size: 13, weight: .semibold))
                .foregroundStyle(Theme.textTertiary)
        }
        .padding(14)
        .glassCard()
    }
}

// MARK: - Challenge Card
struct ChallengeCard: View {
    let challenge: Challenge
    @State private var animatedProgress: Double = 0

    var body: some View {
        VStack(spacing: 14) {
            HStack(spacing: 12) {
                ZStack {
                    RoundedRectangle(cornerRadius: 12)
                        .fill(challenge.color.opacity(0.15))
                        .frame(width: 44, height: 44)

                    Image(systemName: challenge.icon)
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundStyle(challenge.color)
                }

                VStack(alignment: .leading, spacing: 2) {
                    Text(challenge.title)
                        .font(.system(size: 15, weight: .bold))
                        .foregroundStyle(.white)

                    Text(challenge.description)
                        .font(.system(size: 12, weight: .medium))
                        .foregroundStyle(Theme.textSecondary)
                        .lineLimit(1)
                }

                Spacer()
            }

            // Progress
            GeometryReader { geometry in
                ZStack(alignment: .leading) {
                    RoundedRectangle(cornerRadius: 4)
                        .fill(challenge.color.opacity(0.12))

                    RoundedRectangle(cornerRadius: 4)
                        .fill(challenge.color)
                        .frame(width: geometry.size.width * animatedProgress)
                }
            }
            .frame(height: 6)

            HStack {
                HStack(spacing: 4) {
                    Image(systemName: "person.2.fill")
                        .font(.system(size: 10))
                    Text("\(challenge.participants.formatted()) joined")
                        .font(.system(size: 11, weight: .medium))
                }
                .foregroundStyle(Theme.textSecondary)

                Spacer()

                Text("\(challenge.daysLeft) days left")
                    .font(.system(size: 11, weight: .semibold))
                    .foregroundStyle(challenge.color)
            }
        }
        .padding(16)
        .glassCard()
        .onAppear {
            withAnimation(.spring(response: 0.8, dampingFraction: 0.7).delay(0.1)) {
                animatedProgress = challenge.progress
            }
        }
    }
}
