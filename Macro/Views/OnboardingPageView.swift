//
//  OnboardingPageView.swift
//  Macro
//
//  Created by aisha alh on 22/12/1447 AH.
//


import SwiftUI

struct OnboardingPageView: View {

    let page: OnboardingPage
    let onAction: () -> Void

    var body: some View {
        ZStack(alignment: .bottom) {
            VStack(alignment: .leading, spacing: 16) {
                if page.imageAlignment == .center {
                    Text(page.title)
                        .font(.appLargeTitle)
                        .foregroundColor(.accent)
                        .multilineTextAlignment(titleTextAlignment)
                        .frame(width: 348, height: 111, alignment: titleFrameAlignment)
                        .padding(.leading, 70)
                        .padding(.top)
                } else {
                    Text(page.title)
                        .font(.appLargeTitle)
                        .foregroundColor(.accent)
                        .multilineTextAlignment(titleTextAlignment)
                        .frame(maxWidth: .infinity, alignment: titleFrameAlignment)
                        .padding(.horizontal, 24)
                        .padding(.top, 16)
                }

                if !page.subtitle.isEmpty {
                    if page.imageAlignment == .center {
                        Text(page.subtitle)
                            .font(. appBody)
//                            .foregroundColor(.white)
//                            .multilineTextAlignment(.trailing)
                            .frame(maxWidth: .infinity, alignment: .trailing)
                            .padding(.trailing, 100)
                            .padding(.top, 35)

                    } else if page.subtitle.contains("|") {
                        VStack(alignment: .leading, spacing: 8) {
                            ForEach(page.subtitle.split(separator: "|").map(String.init), id: \.self) { line in
                                Text(line)
                                    .font(.appBody)
//                                    .foregroundColor(.white)
//                                    .multilineTextAlignment(subtitleTextAlignment)
                                    .frame(maxWidth: .infinity, /*alignment: subtitleFrameAlignment*/
                                    )
                            }
                        }
                        .padding(.top, 35)
                    } else {
                        Text(page.subtitle)
                            .font(.appBody)
//                            .foregroundColor(.white)
                            .multilineTextAlignment(subtitleTextAlignment)
                            .frame(maxWidth: .infinity, /*alignment: subtitleFrameAlignment*/)
                            .padding(.top, 35)
                    }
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
        page.imageAlignment == .center ? 80 : 32
    }
//
//    private var titleFont: Font {
//        .custom("thmanyahseriftext-Black", size: page.titleSize)
//    }
//
//    private var subtitleFont: Font {
//        .custom("thmanyahserifdisplay-Medium", size: subtitleSize)
//    }

    private var subtitleSize: CGFloat {
        if page.imageName == "plant_character" { return 40 }
        if page.imageName == "oud" { return 36 }
        if page.imageName == "bottle_character" { return 32 }
        if page.imageName == "coffee_pot" { return 40 }
        return page.imageAlignment == .center ? 35 : 32
    }

    private var titleTextAlignment: TextAlignment {
        .leading
    }

    private var titleFrameAlignment: Alignment {
        .leading
    }

    private var subtitleTextAlignment: TextAlignment {
        if page.imageName == "plant_character" { return .center }
        return page.imageAlignment == .center ? .center : .leading
    }

//    private var subtitleFrameAlignment: Alignment {
//        if page.imageName == "plant_character" { return .center }
//        return page.imageAlignment == .center ? .center : .leading
//    }

    private var nextButton: some View {
        Button {
            onAction()
        } label: {
            Text(page.isLast ? "ابدأ" : "التالي")
                .font(.appSubheadline)
                .foregroundColor(.white)
                .frame(width: page.isLast ? 205 : 100, height: 44)
                .background(Color(red: 236/255, green: 99/255, blue: 44/255))
                .clipShape(Capsule())
                .glassEffect()
        }
    }

    private var imageWidth: CGFloat {
        if page.imageName == "plant_character" { return 497 }
        if page.imageName == "oud" { return 286 }
        if page.imageName == "bottle_character" { return 257 }
        if page.imageName == "coffee_pot" { return 420 }
        return page.imageAlignment == .center ? 520 : 510
    }

    private var imageHeight: CGFloat {
        if page.imageName == "plant_character" { return 502 }
        if page.imageName == "oud" { return 409 }
        if page.imageName == "bottle_character" { return 288 }
        if page.imageName == "coffee_pot" { return 420 }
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
        return page.imageAlignment == .center ? 0 : -260
    }
}

#Preview {
    ZStack {
//        Color.black.ignoresSafeArea()
        OnboardingPageView(page: .all[1]) { }
    }
    .environment(\.layoutDirection, .rightToLeft)
}
