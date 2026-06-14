
//
//  RequestRowComponent.swift
//  Macro
//
//  Created by aisha alh on 24/11/1447 AH.
//

import SwiftUI

struct FriendRow: View {
    let name: String
    let isFriend: Bool
    let onAccept: () -> Void
    
    let onDelete: () -> Void

    var body: some View {
        HStack(spacing: 10) {
            Circle()
                .fill(Color.purple)
                .frame(width: 50, height: 50)
                .overlay(
                    Image(systemName: "triangle.fill")
                        .foregroundColor(.white)
                        .font(.appBody)
                )//replace with avatar compnent

            Text(name)
//                .foregroundColor(.white)
                .font(.appCaption)

            Spacer()

            if !isFriend {
                Button("Accept") {
                    onAccept()
                }
                .font(.appCaption)
                .foregroundColor(.white)
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
                .background(Color(.primary))
                .cornerRadius(15) // replace with button component
            }

            Button {
                onDelete()
            } label: {
                Image(systemName: "xmark")
                    .foregroundColor(.white)
                    .font(.appCaption)
            }
        }
        
    }
}

#Preview {
    FriendRow(
        name: "Name",
        isFriend: false,
        onAccept: {},
        
        onDelete: {}
    )
    .background(Color.black)
}
