import SwiftUI
import Foundation

// MARK: - Workout Category
enum WorkoutCategory: String, CaseIterable, Codable, Identifiable {
    case running = "Running"
    case cycling = "Cycling"
    case weights = "Weights"
    case yoga = "Yoga"
    case hiit = "HIIT"
    case swimming = "Swimming"

    var id: String { rawValue }

    var icon: String {
        switch self {
        case .running: return "figure.run"
        case .cycling: return "figure.outdoor.cycle"
        case .weights: return "dumbbell.fill"
        case .yoga: return "figure.mind.and.body"
        case .hiit: return "bolt.heart.fill"
        case .swimming: return "figure.pool.swim"
        }
    }

    var color: Color {
        switch self {
        case .running: return Theme.primaryBlue
        case .cycling: return Theme.accentGreen
        case .weights: return Theme.energyOrange
        case .yoga: return Theme.purple
        case .hiit: return Theme.heartRed
        case .swimming: return Theme.primaryCyan
        }
    }

    var gradient: LinearGradient {
        switch self {
        case .running: return Theme.primaryGradient
        case .cycling: return Theme.greenGradient
        case .weights: return Theme.orangeGradient
        case .yoga: return Theme.purpleGradient
        case .hiit: return Theme.redGradient
        case .swimming: return LinearGradient(colors: [Theme.primaryCyan, Theme.primaryBlue], startPoint: .topLeading, endPoint: .bottomTrailing)
        }
    }

    var caloriesPerMinute: Double {
        switch self {
        case .running: return 11.0
        case .cycling: return 8.5
        case .weights: return 6.0
        case .yoga: return 3.5
        case .hiit: return 13.0
        case .swimming: return 9.0
        }
    }
}

// MARK: - Intensity
enum Intensity: String, CaseIterable, Codable {
    case light = "Light"
    case moderate = "Moderate"
    case intense = "Intense"
    case extreme = "Extreme"

    var multiplier: Double {
        switch self {
        case .light: return 0.7
        case .moderate: return 1.0
        case .intense: return 1.3
        case .extreme: return 1.6
        }
    }

    var color: Color {
        switch self {
        case .light: return Theme.accentGreen
        case .moderate: return Theme.primaryBlue
        case .intense: return Theme.energyOrange
        case .extreme: return Theme.heartRed
        }
    }
}

// MARK: - Workout
struct Workout: Identifiable, Codable {
    let id: UUID
    let category: WorkoutCategory
    let intensity: Intensity
    let date: Date
    let durationMinutes: Int
    let caloriesBurned: Int
    let heartRateAvg: Int
    let heartRateMax: Int
    let notes: String

    init(
        id: UUID = UUID(),
        category: WorkoutCategory,
        intensity: Intensity,
        date: Date = Date(),
        durationMinutes: Int,
        caloriesBurned: Int? = nil,
        heartRateAvg: Int = 0,
        heartRateMax: Int = 0,
        notes: String = ""
    ) {
        self.id = id
        self.category = category
        self.intensity = intensity
        self.date = date
        self.durationMinutes = durationMinutes
        self.caloriesBurned = caloriesBurned ?? Int(Double(durationMinutes) * category.caloriesPerMinute * intensity.multiplier)
        self.heartRateAvg = heartRateAvg
        self.heartRateMax = heartRateMax
        self.notes = notes
    }

    var formattedDuration: String {
        let hours = durationMinutes / 60
        let minutes = durationMinutes % 60
        if hours > 0 {
            return "\(hours)h \(minutes)m"
        }
        return "\(minutes) min"
    }

    var formattedDate: String {
        let formatter = DateFormatter()
        if Calendar.current.isDateInToday(date) {
            return "Today"
        } else if Calendar.current.isDateInYesterday(date) {
            return "Yesterday"
        } else {
            formatter.dateFormat = "MMM d"
            return formatter.string(from: date)
        }
    }

    var formattedTime: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "h:mm a"
        return formatter.string(from: date)
    }
}

// MARK: - Goal
struct FitnessGoal: Identifiable, Codable {
    let id: UUID
    let title: String
    let description: String
    let targetValue: Double
    var currentValue: Double
    let unit: String
    let icon: String
    let colorHex: String
    let deadline: Date

    init(
        id: UUID = UUID(),
        title: String,
        description: String,
        targetValue: Double,
        currentValue: Double,
        unit: String,
        icon: String,
        colorHex: String,
        deadline: Date
    ) {
        self.id = id
        self.title = title
        self.description = description
        self.targetValue = targetValue
        self.currentValue = currentValue
        self.unit = unit
        self.icon = icon
        self.colorHex = colorHex
        self.deadline = deadline
    }

    var progress: Double {
        min(currentValue / targetValue, 1.0)
    }

    var color: Color {
        Color(hex: colorHex)
    }

    var isCompleted: Bool {
        currentValue >= targetValue
    }

    var daysRemaining: Int {
        Calendar.current.dateComponents([.day], from: Date(), to: deadline).day ?? 0
    }
}

// MARK: - Achievement
struct Achievement: Identifiable {
    let id: UUID
    let title: String
    let description: String
    let icon: String
    let colorHex: String
    let isUnlocked: Bool
    let unlockedDate: Date?

    var color: Color {
        Color(hex: colorHex)
    }

    init(
        id: UUID = UUID(),
        title: String,
        description: String,
        icon: String,
        colorHex: String,
        isUnlocked: Bool,
        unlockedDate: Date? = nil
    ) {
        self.id = id
        self.title = title
        self.description = description
        self.icon = icon
        self.colorHex = colorHex
        self.isUnlocked = isUnlocked
        self.unlockedDate = unlockedDate
    }
}

// MARK: - Workout Program
struct WorkoutProgram: Identifiable {
    let id: UUID
    let title: String
    let subtitle: String
    let description: String
    let duration: String
    let difficulty: String
    let category: WorkoutCategory
    let imageSystemName: String
    let workoutsCount: Int

    init(
        id: UUID = UUID(),
        title: String,
        subtitle: String,
        description: String,
        duration: String,
        difficulty: String,
        category: WorkoutCategory,
        imageSystemName: String,
        workoutsCount: Int
    ) {
        self.id = id
        self.title = title
        self.subtitle = subtitle
        self.description = description
        self.duration = duration
        self.difficulty = difficulty
        self.category = category
        self.imageSystemName = imageSystemName
        self.workoutsCount = workoutsCount
    }
}

// MARK: - Challenge
struct Challenge: Identifiable {
    let id: UUID
    let title: String
    let description: String
    let icon: String
    let colorHex: String
    let participants: Int
    let daysLeft: Int
    let progress: Double

    var color: Color {
        Color(hex: colorHex)
    }

    init(
        id: UUID = UUID(),
        title: String,
        description: String,
        icon: String,
        colorHex: String,
        participants: Int,
        daysLeft: Int,
        progress: Double
    ) {
        self.id = id
        self.title = title
        self.description = description
        self.icon = icon
        self.colorHex = colorHex
        self.participants = participants
        self.daysLeft = daysLeft
        self.progress = progress
    }
}

// MARK: - Weekly Data Point
struct DailyDataPoint: Identifiable {
    let id = UUID()
    let day: String
    let value: Double
}

// MARK: - Heart Rate Zone
struct HeartRateZone: Identifiable {
    let id = UUID()
    let name: String
    let range: String
    let minutes: Int
    let color: Color
    let percentage: Double
}
