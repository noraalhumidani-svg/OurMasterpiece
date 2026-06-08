//
//  OnboardingPage.swift
//  Macro
//
//  Created by aisha alh on 22/12/1447 AH.
//


import Foundation
import SwiftUI

// MARK: - OnboardingPage
struct OnboardingPage: Identifiable {
 
    let id = UUID()
    let title: String
    let subtitle: String
    let imageName: String
    let isLast: Bool
    let imageAlignment: HorizontalAlignment
    let imageBottomOffset: CGFloat
    let titleSize: CGFloat
}

// MARK: - Static Data
extension OnboardingPage {
    static let all: [OnboardingPage] = [
        .init(title: "مريـــت", subtitle: "بمكان رهيب؟", imageName: "plant_character", isLast: false, imageAlignment: .trailing, imageBottomOffset: -44, titleSize: 96),
        .init(title: "مــو كل مكــان يستحق\nالمشاركة", subtitle: "بعض الأماكن تستحق تبقى\nسر بينك وبين نفسك.", imageName: "flower_character", isLast: false, imageAlignment: .center, imageBottomOffset: -180, titleSize: 40),
        .init(title: "خريطتك الخاصة", subtitle: "اجمع أماكنك المفضلة \nبعيداً عن الزحمة.", imageName: "oud", isLast: false, imageAlignment: .leading, imageBottomOffset: 0, titleSize: 60),
        .init(title: "شاركها مع الي يستاهلون", subtitle: "احتفظ بأماكنك لنفسك أو شاركها مع الي يستاهل.", imageName: "bottle_character", isLast: false, imageAlignment: .trailing, imageBottomOffset: 0, titleSize: 50),
        .init(title: "خريطتك تنتظرك", subtitle: "ابدأ أول دبوس في خريطتك.", imageName: "coffee_pot", isLast: true, imageAlignment: .leading, imageBottomOffset: 0, titleSize: 55)
    ]
}
