import SwiftUI

struct ProgressRing: View {
    let progress: Double
    let lineWidth: CGFloat
    let gradient: LinearGradient
    let size: CGFloat

    @State private var animatedProgress: Double = 0

    var body: some View {
        ZStack {
            // Background ring
            Circle()
                .stroke(Color.white.opacity(0.08), lineWidth: lineWidth)

            // Progress ring
            Circle()
                .trim(from: 0, to: animatedProgress)
                .stroke(
                    gradient,
                    style: StrokeStyle(lineWidth: lineWidth, lineCap: .round)
                )
                .rotationEffect(.degrees(-90))
                .shadow(color: Theme.primaryBlue.opacity(0.3), radius: 4, x: 0, y: 0)
        }
        .frame(width: size, height: size)
        .onAppear {
            withAnimation(.spring(response: 1.2, dampingFraction: 0.8).delay(0.2)) {
                animatedProgress = progress
            }
        }
        .onChange(of: progress) { _, newValue in
            withAnimation(.spring(response: 0.8, dampingFraction: 0.8)) {
                animatedProgress = newValue
            }
        }
    }
}

struct TripleRingView: View {
    let calorieProgress: Double
    let stepProgress: Double
    let minuteProgress: Double

    var body: some View {
        ZStack {
            ProgressRing(
                progress: calorieProgress,
                lineWidth: 14,
                gradient: Theme.redGradient,
                size: 160
            )

            ProgressRing(
                progress: stepProgress,
                lineWidth: 14,
                gradient: Theme.greenGradient,
                size: 120
            )

            ProgressRing(
                progress: minuteProgress,
                lineWidth: 14,
                gradient: Theme.primaryGradient,
                size: 80
            )

            VStack(spacing: 2) {
                Image(systemName: "flame.fill")
                    .font(.system(size: 20))
                    .foregroundStyle(Theme.energyOrange)
                Text("Active")
                    .font(.system(size: 10, weight: .medium))
                    .foregroundStyle(Theme.textSecondary)
            }
        }
    }
}

struct StatRingCard: View {
    let title: String
    let value: String
    let unit: String
    let progress: Double
    let gradient: LinearGradient
    let icon: String

    var body: some View {
        VStack(spacing: 8) {
            ZStack {
                ProgressRing(
                    progress: progress,
                    lineWidth: 8,
                    gradient: gradient,
                    size: 64
                )

                Image(systemName: icon)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundStyle(gradient)
            }

            VStack(spacing: 2) {
                Text(value)
                    .font(.system(size: 18, weight: .bold, design: .rounded))
                    .foregroundStyle(.white)

                Text(unit)
                    .font(.system(size: 11, weight: .medium))
                    .foregroundStyle(Theme.textSecondary)
            }

            Text(title)
                .font(.system(size: 11, weight: .medium))
                .foregroundStyle(Theme.textTertiary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 16)
        .glassCard()
    }
}
