import SwiftUI

struct ActivityFeedView: View {
    @Environment(AppState.self) private var appState

    var body: some View {
        ScrollView(showsIndicators: false) {
            LazyVStack(spacing: 12) {
                ForEach(groupedWorkouts.keys.sorted(by: >), id: \.self) { date in
                    Section {
                        ForEach(groupedWorkouts[date] ?? []) { workout in
                            NavigationLink(destination: WorkoutDetailView(workout: workout)) {
                                ActivityRow(workout: workout, onDelete: {
                                    withAnimation(.spring(response: 0.3)) {
                                        appState.deleteWorkout(workout)
                                    }
                                })
                            }
                            .buttonStyle(.plain)
                        }
                    } header: {
                        HStack {
                            Text(sectionTitle(for: date))
                                .font(.system(size: 14, weight: .bold))
                                .foregroundStyle(Theme.textSecondary)
                            Spacer()
                        }
                        .padding(.top, 8)
                    }
                }
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 100)
        }
        .background(Theme.background)
        .navigationTitle("Activity")
        .navigationBarTitleDisplayMode(.large)
        .toolbarColorScheme(.dark, for: .navigationBar)
    }

    private var groupedWorkouts: [Date: [Workout]] {
        Dictionary(grouping: appState.workouts) { workout in
            Calendar.current.startOfDay(for: workout.date)
        }
    }

    private func sectionTitle(for date: Date) -> String {
        if Calendar.current.isDateInToday(date) {
            return "Today"
        } else if Calendar.current.isDateInYesterday(date) {
            return "Yesterday"
        } else {
            let formatter = DateFormatter()
            formatter.dateFormat = "EEEE, MMM d"
            return formatter.string(from: date)
        }
    }
}

struct ActivityRow: View {
    let workout: Workout
    let onDelete: () -> Void
    @State private var offset: CGFloat = 0
    @State private var showDelete = false

    var body: some View {
        ZStack(alignment: .trailing) {
            // Delete background
            HStack {
                Spacer()
                Button(action: onDelete) {
                    Image(systemName: "trash.fill")
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundStyle(.white)
                        .frame(width: 60, height: 60)
                }
                .background(Theme.heartRed)
                .cornerRadius(16)
            }

            // Main card
            HStack(spacing: 14) {
                // Timeline dot
                VStack(spacing: 0) {
                    Circle()
                        .fill(workout.category.color)
                        .frame(width: 12, height: 12)
                        .shadow(color: workout.category.color.opacity(0.5), radius: 4)

                    Rectangle()
                        .fill(Color.white.opacity(0.06))
                        .frame(width: 2)
                }

                // Icon
                ZStack {
                    RoundedRectangle(cornerRadius: 14)
                        .fill(workout.category.color.opacity(0.15))
                        .frame(width: 50, height: 50)

                    Image(systemName: workout.category.icon)
                        .font(.system(size: 22, weight: .semibold))
                        .foregroundStyle(workout.category.color)
                }

                // Info
                VStack(alignment: .leading, spacing: 4) {
                    Text(workout.category.rawValue)
                        .font(.system(size: 15, weight: .bold))
                        .foregroundStyle(.white)

                    HStack(spacing: 8) {
                        Label(workout.formattedDuration, systemImage: "clock")
                        Label("\(workout.caloriesBurned) cal", systemImage: "flame.fill")
                    }
                    .font(.system(size: 12, weight: .medium))
                    .foregroundStyle(Theme.textSecondary)
                }

                Spacer()

                // Time
                VStack(alignment: .trailing, spacing: 4) {
                    Text(workout.formattedTime)
                        .font(.system(size: 12, weight: .medium))
                        .foregroundStyle(Theme.textTertiary)

                    HStack(spacing: 2) {
                        Circle()
                            .fill(workout.intensity.color)
                            .frame(width: 6, height: 6)
                        Text(workout.intensity.rawValue)
                            .font(.system(size: 11, weight: .semibold))
                            .foregroundStyle(workout.intensity.color)
                    }
                }

                Image(systemName: "chevron.right")
                    .font(.system(size: 11, weight: .semibold))
                    .foregroundStyle(Theme.textTertiary)
            }
            .padding(14)
            .glassCard()
            .offset(x: offset)
            .gesture(
                DragGesture()
                    .onChanged { value in
                        if value.translation.width < 0 {
                            offset = value.translation.width
                        }
                    }
                    .onEnded { value in
                        withAnimation(.spring(response: 0.3)) {
                            if value.translation.width < -80 {
                                offset = -80
                                showDelete = true
                            } else {
                                offset = 0
                                showDelete = false
                            }
                        }
                    }
            )
        }
    }
}
