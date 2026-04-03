import Foundation

enum MockData {
    // MARK: - Workouts
    static let workouts: [Workout] = {
        let calendar = Calendar.current
        let now = Date()

        return [
            Workout(
                category: .running,
                intensity: .intense,
                date: calendar.date(byAdding: .hour, value: -2, to: now)!,
                durationMinutes: 45,
                caloriesBurned: 520,
                heartRateAvg: 156,
                heartRateMax: 178,
                notes: "Morning run through the park. Felt great!"
            ),
            Workout(
                category: .weights,
                intensity: .moderate,
                date: calendar.date(byAdding: .day, value: -1, to: now)!,
                durationMinutes: 60,
                caloriesBurned: 380,
                heartRateAvg: 132,
                heartRateMax: 155,
                notes: "Upper body day - bench, rows, shoulders"
            ),
            Workout(
                category: .yoga,
                intensity: .light,
                date: calendar.date(byAdding: .day, value: -1, to: now)!,
                durationMinutes: 30,
                caloriesBurned: 95,
                heartRateAvg: 98,
                heartRateMax: 115,
                notes: "Evening recovery session"
            ),
            Workout(
                category: .hiit,
                intensity: .extreme,
                date: calendar.date(byAdding: .day, value: -2, to: now)!,
                durationMinutes: 25,
                caloriesBurned: 410,
                heartRateAvg: 168,
                heartRateMax: 189,
                notes: "Tabata intervals - pushed hard"
            ),
            Workout(
                category: .cycling,
                intensity: .moderate,
                date: calendar.date(byAdding: .day, value: -3, to: now)!,
                durationMinutes: 50,
                caloriesBurned: 425,
                heartRateAvg: 142,
                heartRateMax: 162,
                notes: "Hill ride - great views"
            ),
            Workout(
                category: .swimming,
                intensity: .moderate,
                date: calendar.date(byAdding: .day, value: -4, to: now)!,
                durationMinutes: 40,
                caloriesBurned: 350,
                heartRateAvg: 138,
                heartRateMax: 158,
                notes: "Mixed laps - freestyle and backstroke"
            ),
            Workout(
                category: .running,
                intensity: .moderate,
                date: calendar.date(byAdding: .day, value: -5, to: now)!,
                durationMinutes: 35,
                caloriesBurned: 385,
                heartRateAvg: 148,
                heartRateMax: 170,
                notes: "Easy recovery run"
            ),
            Workout(
                category: .weights,
                intensity: .intense,
                date: calendar.date(byAdding: .day, value: -6, to: now)!,
                durationMinutes: 75,
                caloriesBurned: 520,
                heartRateAvg: 140,
                heartRateMax: 165,
                notes: "Leg day - squats, deadlifts, lunges"
            ),
            Workout(
                category: .hiit,
                intensity: .intense,
                date: calendar.date(byAdding: .day, value: -7, to: now)!,
                durationMinutes: 30,
                caloriesBurned: 390,
                heartRateAvg: 162,
                heartRateMax: 185,
                notes: "Full body HIIT circuit"
            ),
            Workout(
                category: .yoga,
                intensity: .light,
                date: calendar.date(byAdding: .day, value: -8, to: now)!,
                durationMinutes: 45,
                caloriesBurned: 140,
                heartRateAvg: 95,
                heartRateMax: 110,
                notes: "Vinyasa flow - deep stretches"
            ),
        ]
    }()

    // MARK: - Goals
    static let goals: [FitnessGoal] = {
        let calendar = Calendar.current
        let now = Date()

        return [
            FitnessGoal(
                title: "Weekly Workouts",
                description: "Complete 5 workouts this week",
                targetValue: 5,
                currentValue: 3,
                unit: "workouts",
                icon: "flame.fill",
                colorHex: "FF9500",
                deadline: calendar.date(byAdding: .day, value: 4, to: now)!
            ),
            FitnessGoal(
                title: "Burn 3,000 Cal",
                description: "Burn 3,000 calories this week",
                targetValue: 3000,
                currentValue: 2180,
                unit: "cal",
                icon: "bolt.fill",
                colorHex: "FF3B30",
                deadline: calendar.date(byAdding: .day, value: 4, to: now)!
            ),
            FitnessGoal(
                title: "Run 20 Miles",
                description: "Run 20 miles this month",
                targetValue: 20,
                currentValue: 14.5,
                unit: "miles",
                icon: "figure.run",
                colorHex: "007AFF",
                deadline: calendar.date(byAdding: .day, value: 18, to: now)!
            ),
            FitnessGoal(
                title: "Active Minutes",
                description: "300 active minutes per week",
                targetValue: 300,
                currentValue: 215,
                unit: "min",
                icon: "heart.fill",
                colorHex: "34C759",
                deadline: calendar.date(byAdding: .day, value: 4, to: now)!
            ),
            FitnessGoal(
                title: "10 Yoga Sessions",
                description: "Complete 10 yoga sessions this month",
                targetValue: 10,
                currentValue: 6,
                unit: "sessions",
                icon: "figure.mind.and.body",
                colorHex: "AF52DE",
                deadline: calendar.date(byAdding: .day, value: 18, to: now)!
            ),
        ]
    }()

    // MARK: - Achievements
    static let achievements: [Achievement] = {
        let calendar = Calendar.current
        let now = Date()

        return [
            Achievement(title: "First Step", description: "Complete your first workout", icon: "star.fill", colorHex: "FFD60A", isUnlocked: true, unlockedDate: calendar.date(byAdding: .day, value: -30, to: now)),
            Achievement(title: "Week Warrior", description: "Work out 5 days in a week", icon: "shield.fill", colorHex: "007AFF", isUnlocked: true, unlockedDate: calendar.date(byAdding: .day, value: -14, to: now)),
            Achievement(title: "Calorie Crusher", description: "Burn 5,000 calories total", icon: "flame.fill", colorHex: "FF9500", isUnlocked: true, unlockedDate: calendar.date(byAdding: .day, value: -7, to: now)),
            Achievement(title: "Iron Will", description: "Complete 10 weight sessions", icon: "dumbbell.fill", colorHex: "FF3B30", isUnlocked: true, unlockedDate: calendar.date(byAdding: .day, value: -3, to: now)),
            Achievement(title: "Early Bird", description: "Work out before 7 AM", icon: "sunrise.fill", colorHex: "FF9500", isUnlocked: true, unlockedDate: calendar.date(byAdding: .day, value: -2, to: now)),
            Achievement(title: "Streak Master", description: "Maintain a 14-day streak", icon: "bolt.fill", colorHex: "34C759", isUnlocked: false),
            Achievement(title: "Century Club", description: "Complete 100 workouts", icon: "crown.fill", colorHex: "AF52DE", isUnlocked: false),
            Achievement(title: "Marathon Ready", description: "Run 26.2 miles total", icon: "figure.run", colorHex: "00D4FF", isUnlocked: false),
            Achievement(title: "All-Rounder", description: "Try every workout category", icon: "circle.hexagongrid.fill", colorHex: "FF2D55", isUnlocked: false),
            Achievement(title: "Zen Master", description: "Complete 50 yoga sessions", icon: "figure.mind.and.body", colorHex: "AF52DE", isUnlocked: false),
        ]
    }()

    // MARK: - Programs
    static let programs: [WorkoutProgram] = [
        WorkoutProgram(
            title: "Couch to 5K",
            subtitle: "Start your running journey",
            description: "A progressive 8-week program designed to take you from zero to running 5 kilometers.",
            duration: "8 weeks",
            difficulty: "Beginner",
            category: .running,
            imageSystemName: "figure.run",
            workoutsCount: 24
        ),
        WorkoutProgram(
            title: "Strength Foundations",
            subtitle: "Build muscle, gain confidence",
            description: "Master the fundamental compound lifts with proper form and progressive overload.",
            duration: "6 weeks",
            difficulty: "Beginner",
            category: .weights,
            imageSystemName: "dumbbell.fill",
            workoutsCount: 18
        ),
        WorkoutProgram(
            title: "HIIT Shred",
            subtitle: "Maximum burn, minimum time",
            description: "High-intensity interval training sessions designed to torch fat and boost metabolism.",
            duration: "4 weeks",
            difficulty: "Advanced",
            category: .hiit,
            imageSystemName: "bolt.heart.fill",
            workoutsCount: 20
        ),
        WorkoutProgram(
            title: "Yoga Flow",
            subtitle: "Flexibility meets mindfulness",
            description: "Progressive yoga sessions that improve flexibility, balance, and mental clarity.",
            duration: "6 weeks",
            difficulty: "All Levels",
            category: .yoga,
            imageSystemName: "figure.mind.and.body",
            workoutsCount: 30
        ),
        WorkoutProgram(
            title: "Cycle Strong",
            subtitle: "Power up your pedaling",
            description: "Indoor and outdoor cycling program with hill climbs, intervals, and endurance rides.",
            duration: "8 weeks",
            difficulty: "Intermediate",
            category: .cycling,
            imageSystemName: "figure.outdoor.cycle",
            workoutsCount: 24
        ),
    ]

    // MARK: - Challenges
    static let challenges: [Challenge] = [
        Challenge(title: "30-Day Plank Challenge", description: "Build core strength with daily planks", icon: "figure.strengthtraining.traditional", colorHex: "FF9500", participants: 12_450, daysLeft: 22, progress: 0.27),
        Challenge(title: "10K Steps Daily", description: "Walk 10,000 steps every day for a month", icon: "figure.walk", colorHex: "34C759", participants: 28_300, daysLeft: 18, progress: 0.4),
        Challenge(title: "Morning Warrior", description: "Complete a workout before 8 AM for 2 weeks", icon: "sunrise.fill", colorHex: "FF9500", participants: 8_920, daysLeft: 9, progress: 0.36),
        Challenge(title: "Flexibility Focus", description: "Stretch for 15 minutes daily", icon: "figure.flexibility", colorHex: "AF52DE", participants: 15_670, daysLeft: 25, progress: 0.17),
    ]

    // MARK: - Weekly Data
    static let weeklyCalories: [DailyDataPoint] = [
        DailyDataPoint(day: "Mon", value: 520),
        DailyDataPoint(day: "Tue", value: 380),
        DailyDataPoint(day: "Wed", value: 450),
        DailyDataPoint(day: "Thu", value: 0),
        DailyDataPoint(day: "Fri", value: 410),
        DailyDataPoint(day: "Sat", value: 350),
        DailyDataPoint(day: "Sun", value: 520),
    ]

    static let weeklyMinutes: [DailyDataPoint] = [
        DailyDataPoint(day: "Mon", value: 45),
        DailyDataPoint(day: "Tue", value: 60),
        DailyDataPoint(day: "Wed", value: 55),
        DailyDataPoint(day: "Thu", value: 0),
        DailyDataPoint(day: "Fri", value: 25),
        DailyDataPoint(day: "Sat", value: 40),
        DailyDataPoint(day: "Sun", value: 45),
    ]

    static let monthlyWorkouts: [DailyDataPoint] = [
        DailyDataPoint(day: "W1", value: 4),
        DailyDataPoint(day: "W2", value: 5),
        DailyDataPoint(day: "W3", value: 3),
        DailyDataPoint(day: "W4", value: 6),
    ]

    // MARK: - Heart Rate Zones
    static let heartRateZones: [HeartRateZone] = [
        HeartRateZone(name: "Warm Up", range: "90-110 bpm", minutes: 5, color: Theme.accentGreen, percentage: 0.11),
        HeartRateZone(name: "Fat Burn", range: "110-130 bpm", minutes: 12, color: Theme.primaryBlue, percentage: 0.27),
        HeartRateZone(name: "Cardio", range: "130-155 bpm", minutes: 18, color: Theme.energyOrange, percentage: 0.40),
        HeartRateZone(name: "Peak", range: "155-178 bpm", minutes: 8, color: Theme.heartRed, percentage: 0.18),
        HeartRateZone(name: "Cool Down", range: "90-110 bpm", minutes: 2, color: Theme.textSecondary, percentage: 0.04),
    ]
}
