//
//  ProfileInfo.swift
//  Macro
//
//  Created by Linda on 12/05/2026.
//


//component : ProfileInfoSection
import SwiftUI
struct ProfileInfoSection: View {
    var placeName: String = "Place Name"
    var username: String = "USERNAME"
    var imageName: String? = nil
    var action: () -> Void = {}
    
    var body: some View {
        
        HStack{
            ProfileButton(imageName: imageName)
            
            
            VStack(alignment: .leading,spacing: 2){
                
                Text(placeName)
                    .font(.headline)
                    .foregroundStyle(.white)
                Text(username)
                    .font(.caption)
                    .foregroundStyle(.white)
            }
        }
        
    }
}
#Preview {
    ProfileInfoSection()
}
