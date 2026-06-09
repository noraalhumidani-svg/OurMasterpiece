import SwiftUI

struct OnboardingView: View {

    @State private var currentIndex: Int = 0

    var onFinish: () -> Void

    private var pages: [OnboardingPage] { OnboardingPage.all }
    private var current: OnboardingPage { pages[currentIndex] }

    var body: some View {
        VStack(spacing: 0) {
            topBar
            ZStack {
                OnboardingPageView(page: current) {
                    withAnimation(.easeInOut(duration: 0.3)) {
                        if current.isLast {
                            onFinish()
                        } else {
                            currentIndex += 1
                        }
                    }
                }
                .transition(.asymmetric(
                    insertion: .move(edge: .leading),
                    removal: .move(edge: .trailing)
                ))
                .id(currentIndex)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .clipped()
            .ignoresSafeArea()
        }
        .background(Color.black.ignoresSafeArea())
        .environment(\.layoutDirection, .rightToLeft)
        .animation(.easeInOut(duration: 0.3), value: currentIndex)
    }

    // MARK: - Top Bar
    private var topBar: some View {
        HStack(spacing: 12) {
            Button {
                if currentIndex > 0 { currentIndex -= 1 }
            } label: {
                Image(systemName: "chevron.left")
                    .foregroundColor(.white)
                    .font(.system(size: 16, weight: .semibold))
            }

            HStack(spacing: 4) {
                ForEach(0..<pages.count, id: \.self) { index in
                    Capsule()
                        .fill(index <= currentIndex ? Color.orange : Color.white.opacity(0.25))
                        .frame(height: 4)
                }
            }

            Button("Skip", action: onFinish)
                .foregroundColor(.white)
                .font(.system(size: 20))
        }
        .environment(\.layoutDirection, .leftToRight)
        .padding(.horizontal, 20)
        .padding(.vertical, 12)
        .background(Color.black)
    }
}

#Preview {
    OnboardingView { }
}

