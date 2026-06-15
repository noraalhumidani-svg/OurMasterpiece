//
//  FriendsDisplayButton.swift
//  Macro
//
//  Created by Nora Abdullah Alhumaydani on 26/11/1447 AH.
//
import SwiftUI
struct FriendsDisplayButton:View {
    
//    var friendsCount: Int = 0
    var action: () -> Void = {}
    
    var body: some View {
        
        Button(action: action){
            HStack(spacing: 6){
                Image(systemName: "person.2.fill")
                    .font(.appSubheadline)
                    .foregroundStyle(.black)
                //will be adjusted later /(friendsCount)
                Text("friends_btn").font(.appSubheadline)
                    .foregroundStyle(.black)
                    
            }
            .padding(.horizontal, 16)
            .padding(.vertical , 10)
            //as in figma
            .frame(width:200, height: 48)
            .background(.ultraThinMaterial)
            
            .overlay {
                            Capsule()
                                .fill(Color.white.opacity(0.35))
                        }
           
                        .overlay {
                            Capsule()
                                .stroke(Color.white.opacity(0.5), lineWidth: 1)
                        }
                        .clipShape(Capsule())
                        .shadow(color: .black.opacity(0.1), radius: 6, x: 1, y: 3)
            
        }
    }
    
}

#Preview {
    FriendsDisplayButton()
}
