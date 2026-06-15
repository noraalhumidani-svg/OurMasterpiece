import SwiftUI

// MARK: - OnboardingView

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
        .background(Color(.systemBackground).ignoresSafeArea())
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
                    .foregroundColor(.primary)
                    .font(.appCallout)
            }
            .opacity(currentIndex == 0 ? 0 : 1)
            .disabled(currentIndex == 0)

            HStack(spacing: 4) {
                ForEach(0..<pages.count, id: \.self) { index in
                    Capsule()
                        .fill(index <= currentIndex ? Color.orange : Color.primary.opacity(0.25))
                        .frame(height: 4)
                }
            }

            Button("Skip", action: onFinish)
                .foregroundColor(.primary)
                .font(.appHeadline)
        }
        .environment(\.layoutDirection, .leftToRight)
        .padding(.horizontal, 20)
        .padding(.vertical, 12)
        .background(Color(.systemBackground))
    }
}

// MARK: - OnboardingPageView

struct OnboardingPageView: View {

    let page: OnboardingPage
    let onAction: () -> Void

    var body: some View {
        ZStack(alignment: .bottom) {
            VStack(alignment: .leading, spacing: 16) {
                Text(page.title)
                    .font(titleFont)
                    .foregroundColor(.accent)
                    .multilineTextAlignment(titleTextAlignment)
                    .lineLimit(3)
                    .minimumScaleFactor(0.5)
                    .frame(maxWidth: .infinity, alignment: titleFrameAlignment)
                    .padding(.horizontal, 24)
                    .padding(.top, 16)

                if !page.subtitle.isEmpty {
                    Text(page.subtitle.replacingOccurrences(of: "|", with: "\n"))
                        .font(.appTitle)
                        .multilineTextAlignment(.leading)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.leading, subtitleLeadingPadding)
                        .padding(.trailing, 24)
                }

                Spacer()

                Image(page.imageName)
                    .resizable()
                    .scaledToFit()
                    .frame(width: imageWidth, height: imageHeight)
                    .frame(maxWidth: .infinity, alignment: imageFrameAlignment)
                    .padding(horizontalPaddingEdge, horizontalPaddingValue)
                    .padding(.bottom, page.imageBottomOffset)
            }

            nextButton
                .padding(.bottom, buttonBottomPadding)
        }
    }

    private var buttonBottomPadding: CGFloat {
        80
    }

    private var subtitleSize: CGFloat {
        if page.imageName == "plant_character" { return 40 }
        if page.imageName == "oud" { return 36 }
        if page.imageName == "flower_character" { return 30 }
        if page.imageName == "bottle_character" { return 32 }
        if page.imageName == "coffee_pot" { return 40 }
        return page.imageAlignment == .center ? 35 : 32
    }

    private var titleTextAlignment: TextAlignment { .leading }

    private var titleFrameAlignment: Alignment { .leading }

    private var titleFont: Font {
        switch page.imageName {
        case "plant_character": return .appHeroTitle
        case "flower_character": return .appTitle
        default: return .appLargeTitle
        }
    }

    private var subtitleLeadingPadding: CGFloat {
        switch page.imageName {
        case "flower_character": return 80
        case "oud", "bottle_character", "coffee_pot": return 24
        default: return 140
        }
    }

    private var subtitleTextAlignment: TextAlignment {
        if page.imageName == "plant_character" { return .center }
        return page.imageAlignment == .center ? .center : .leading
    }

    private var nextButton: some View {
        Button {
            onAction()
        } label: {
            Text(page.isLast ? "ابدأ" : "التالي")
                .font(.appSubheadline)
                .foregroundColor(.white)
                .frame(width: page.isLast ? 205 : 100, height: 36)
                .background(Color(red: 236/255, green: 99/255, blue: 44/255))
                .clipShape(Capsule())
                .glassEffect()
        }
    }

    private var imageWidth: CGFloat {
        if page.imageName == "plant_character" { return 497 }
        if page.imageName == "oud" { return 286 }
        if page.imageName == "bottle_character" { return 257 }
        if page.imageName == "flower_character" { return 350 }
        if page.imageName == "coffee_pot" { return 420 }
        return page.imageAlignment == .center ? 520 : 510
    }

    private var imageHeight: CGFloat {
        if page.imageName == "plant_character" { return 502 }
        if page.imageName == "oud" { return 409 }
        if page.imageName == "bottle_character" { return 288 }
        if page.imageName == "coffee_pot" { return 420 }
        if page.imageName == "flower_character" { return 337 }
        return page.imageAlignment == .center ? 520 : 510
    }

    private var imageFrameAlignment: Alignment {
        switch page.imageAlignment {
        case .leading: return .leading
        case .trailing: return .trailing
        default: return .center
        }
    }

    private var horizontalPaddingEdge: Edge.Set {
        switch page.imageAlignment {
        case .leading: return .leading
        case .trailing: return .trailing
        default: return []
        }
    }

    private var horizontalPaddingValue: CGFloat {
        if page.imageName == "plant_character" { return -243 }
        if page.imageName == "oud" { return -40 }
        if page.imageName == "bottle_character" { return -50 }
        if page.imageName == "coffee_pot" { return -70 }
        if page.imageName == "flower_character" { return 0 }
        return page.imageAlignment == .center ? 0 : -260
    }
}

// MARK: - Previews

#Preview("Onboarding Flow") {
    OnboardingView { }
}

#Preview("Single Page") {
    ZStack {
        OnboardingPageView(page: .all[1]) { }
    }
    .environment(\.layoutDirection, .rightToLeft)
}
