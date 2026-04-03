import SwiftUI
import Foundation

@Observable
class AppState {
    var workouts: [Workout] = MockData.workouts
    var goals: [FitnessGoal] = MockData.goals
    var achievements: [Achievement] = MockData.achievements
    var programs: [WorkoutProgram] = MockData.programs
    var challenges: [Challenge] = MockData.challenges

    var userName: String = "Alex"
    var currentStreak: Int = 7
    var totalWorkouts: Int = 47
    var memberSince: String = "Jan 2026"

    // MARK: - Today's Stats
    var todayCalories: Int {
        workouts
            .filter { Calendar.current.isDateInToday($0.date) }
            .reduce(0) { $0 + $1.caloriesBurned }
    }

    var todaySteps: Int { 8_432 }

    var todayActiveMinutes: Int {
        workouts
            .filter { Calendar.current.isDateInToday($0.date) }
            .reduce(0) { $0 + $1.durationMinutes }
    }

    var calorieGoal: Int { 600 }
    var stepGoal: Int { 10_000 }
    var activeMinutesGoal: Int { 60 }

    var calorieProgress: Double {
        min(Double(todayCalories) / Double(calorieGoal), 1.0)
    }

    var stepProgress: Double {
        min(Double(todaySteps) / Double(stepGoal), 1.0)
    }

    var activeMinutesProgress: Double {
        min(Double(todayActiveMinutes) / Double(activeMinutesGoal), 1.0)
    }

    // MARK: - Stats
    var thisWeekWorkouts: Int {
        let calendar = Calendar.current
        let startOfWeek = calendar.date(from: calendar.dateComponents([.yearForWeekOfYear, .weekOfYear], from: Date()))!
        return workouts.filter { $0.date >= startOfWeek }.count
    }

    var thisWeekCalories: Int {
        let calendar = Calendar.current
        let startOfWeek = calendar.date(from: calendar.dateComponents([.yearForWeekOfYear, .weekOfYear], from: Date()))!
        return workouts.filter { $0.date >= startOfWeek }.reduce(0) { $0 + $1.caloriesBurned }
    }

    // MARK: - Actions
    func addWorkout(_ workout: Workout) {
        workouts.insert(workout, at: 0)
    }

    func deleteWorkout(at offsets: IndexSet) {
        workouts.remove(atOffsets: offsets)
    }

    func deleteWorkout(_ workout: Workout) {
        workouts.removeAll { $0.id == workout.id }
    }
}
