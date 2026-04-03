import SwiftUI

enum Tab: String, CaseIterable {
    case home = "Home"
    case progress = "Progress"
    case workout = "Workout"
    case goals = "Goals"
    case profile = "Profile"

    var icon: String {
        switch self {
        case .home: return "house.fill"
        case .progress: return "chart.bar.fill"
        case .workout: return "plus.circle.fill"
        case .goals: return "target"
        case .profile: return "person.fill"
        }
    }
}

struct ContentView: View {
    @State private var selectedTab: Tab = .home
    @State private var showWorkoutSheet = false
    @Namespace private var tabAnimation

    var body: some View {
        ZStack(alignment: .bottom) {
            Theme.background.ignoresSafeArea()

            TabView(selection: $selectedTab) {
                HomeView()
                    .tag(Tab.home)

                ProgressView()
                    .tag(Tab.progress)

                Color.clear
                    .tag(Tab.workout)

                GoalsView()
                    .tag(Tab.goals)

                ProfileView()
                    .tag(Tab.profile)
            }
            .tabViewStyle(.automatic)
            .toolbar(.hidden, for: .tabBar)

            // Custom Tab Bar
            customTabBar
        }
        .sheet(isPresented: $showWorkoutSheet) {
            WorkoutLoggingView()
        }
    }

    private var customTabBar: some View {
        HStack(spacing: 0) {
            ForEach(Tab.allCases, id: \.self) { tab in
                if tab == .workout {
                    workoutButton
                } else {
                    tabButton(tab)
                }
            }
        }
        .padding(.horizontal, 8)
        .padding(.top, 12)
        .padding(.bottom, 24)
        .background(
            Rectangle()
                .fill(Theme.cardBackground.opacity(0.95))
                .overlay(
                    Rectangle()
                        .fill(
                            LinearGradient(
                                colors: [Color.white.opacity(0.05), Color.clear],
                                startPoint: .top,
                                endPoint: .bottom
                            )
                        )
                        .frame(height: 1),
                    alignment: .top
                )
                .ignoresSafeArea()
        )
    }

    private func tabButton(_ tab: Tab) -> some View {
        Button {
            withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                selectedTab = tab
            }
        } label: {
            VStack(spacing: 4) {
                Image(systemName: tab.icon)
                    .font(.system(size: 20, weight: selectedTab == tab ? .bold : .regular))
                    .foregroundStyle(selectedTab == tab ? Theme.primaryCyan : Theme.textSecondary)
                    .scaleEffect(selectedTab == tab ? 1.1 : 1.0)

                Text(tab.rawValue)
                    .font(.system(size: 10, weight: .medium))
                    .foregroundStyle(selectedTab == tab ? Theme.primaryCyan : Theme.textSecondary)
            }
            .frame(maxWidth: .infinity)
        }
        .background(
            Group {
                if selectedTab == tab {
                    Theme.primaryCyan
                        .opacity(0.15)
                        .blur(radius: 20)
                        .frame(width: 60, height: 40)
                        .offset(y: -4)
                }
            }
        )
    }

    private var workoutButton: some View {
        Button {
            showWorkoutSheet = true
        } label: {
            ZStack {
                Circle()
                    .fill(Theme.primaryGradient)
                    .frame(width: 56, height: 56)
                    .shadow(color: Theme.primaryBlue.opacity(0.5), radius: 12, x: 0, y: 4)

                Image(systemName: "plus")
                    .font(.system(size: 24, weight: .bold))
                    .foregroundColor(.white)
            }
            .offset(y: -16)
        }
        .frame(maxWidth: .infinity)
    }
}
