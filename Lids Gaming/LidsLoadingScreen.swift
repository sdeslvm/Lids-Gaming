import SwiftUI

protocol ProgressDisplayable {
    var progressPercentage: Int { get }
}

struct LidsLoadingOverlay: View, ProgressDisplayable {
    let progress: Double
    var progressPercentage: Int { Int(progress * 100) }

    @State private var animate = false

    var body: some View {
        ZStack {
            // Modern gradient background with blur
            LinearGradient(
                gradient: Gradient(colors: [
                    Color.purple.opacity(0.7),
                    Color.blue.opacity(0.7),
                    Color.cyan.opacity(0.7),
                    Color.indigo.opacity(0.7)
                ]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            .blur(radius: 24)

            VStack(spacing: 32) {
                // Animated spinner
                ZStack {
                    Circle()
                        .stroke(
                            LinearGradient(
                                gradient: Gradient(colors: [
                                    Color.cyan,
                                    Color.purple,
                                    Color.blue,
                                    Color.indigo
                                ]),
                                startPoint: .top,
                                endPoint: .bottom
                            ),
                            lineWidth: 10
                        )
                        .frame(width: 80, height: 80)
                        .opacity(0.25)

                    SpinnerShape(progress: progress)
                        .stroke(
                            AngularGradient(
                                gradient: Gradient(colors: [
                                    Color.cyan,
                                    Color.purple,
                                    Color.blue,
                                    Color.indigo
                                ]),
                                center: .center
                            ),
                            style: StrokeStyle(lineWidth: 10, lineCap: .round)
                        )
                        .frame(width: 80, height: 80)
                        .shadow(color: Color.cyan.opacity(0.7), radius: 12)
                        .rotationEffect(.degrees(animate ? 360 : 0))
                        .animation(
                            Animation.linear(duration: 1.2).repeatForever(autoreverses: false),
                            value: animate
                        )
                        .onAppear { animate = true }
                }

                // Loading text
                Text("Loading... \(progressPercentage)%")
                    .font(.system(size: 28, weight: .bold, design: .rounded))
                    .foregroundStyle(
                        LinearGradient(
                            colors: [Color.cyan, Color.purple, Color.blue],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .shadow(color: Color.cyan.opacity(0.5), radius: 8, y: 2)
                    .padding(.horizontal, 24)
                    .padding(.vertical, 12)
                    .background(
                        Color.white.opacity(0.08)
                            .blur(radius: 2)
                            .cornerRadius(16)
                    )
            }
        }
    }
}

// Custom spinner shape (arc)
private struct SpinnerShape: Shape {
    var progress: Double

    func path(in rect: CGRect) -> Path {
        var path = Path()
        let endAngle = Angle(degrees: 360 * progress)
        path.addArc(
            center: CGPoint(x: rect.midX, y: rect.midY),
            radius: rect.width / 2 - 5,
            startAngle: .degrees(-90),
            endAngle: .degrees(-90) + endAngle,
            clockwise: false
        )
        return path
    }
}

// Preview
#Preview("Modern Loading") {
    LidsLoadingOverlay(progress: 0.65)
}
