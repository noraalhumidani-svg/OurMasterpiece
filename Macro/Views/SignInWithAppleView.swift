//
//  SignInWithAppleView.swift
//  Macro
//
//  Created by aisha alh on 18/12/1447 AH.
//


import Foundation
import SwiftUI
import AuthenticationServices

struct SignInWithAppleView: View {
    
    var body: some View {
        ZStack {
            // Background gradient - dark brown
            LinearGradient(
                colors: [
                    Color(red: 0.20, green: 0.11, blue: 0.07),
                    Color(red: 0.07, green: 0.04, blue: 0.02)
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            
            VStack(spacing: -30) {
                
                Spacer()
                
                // Orange circle
                ProfileButton()
                    .frame(width: 50, height: 50)
                    .scaleEffect(3.6)
                    .offset(y: 33)
            
                Spacer()
                    
                // Title
                Text("Heya!")
                    .font(.system(size: 32, weight: .bold))
                    .foregroundColor(.white)
                
                Spacer()
                    .frame(height: 70)
                
                // Subtitle
                Text("fnekjwbhfiewhbifhwbnuiofhbnwie")
                    .font(.system(size: 15, weight: .regular))
                    .foregroundColor(.white.opacity(0.80))
                    .multilineTextAlignment(.center)
                
                Spacer()
                
                SignInView()
                    .frame(width: 345, height: 54)
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                
                Spacer().frame(height: 250)
            }
        }
    }
}

#Preview {
    SignInWithAppleView()
}
