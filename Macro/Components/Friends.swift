
//
//  RequestRowComponent.swift
//  Macro
//
//  Created by aisha alh on 24/11/1447 AH.
//

import SwiftUI

struct FriendRowt: View {
    let name: String
    let isFriend: Bool
    let onAccept: () -> Void
    let onDecline: () -> Void
    let onDelete: () -> Void

    var body: some View {
        HStack(spacing: 10) {
            Circle()
                .fill(Color.purple)
                .frame(width: 42, height: 42)
                .overlay(
                    Image(systemName: "triangle.fill")
                        .foregroundColor(.white)
                        .font(.system(size: 18))
                )//replace with avatar compnent

            Text(name)
                .foregroundColor(.white)
                .font(.caption)

            Spacer()

            if !isFriend {
                Button("Accept") {
                    onAccept()
                }
                .font(.caption)
                .foregroundColor(.white)
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
                .background(Color(.primary))
                .cornerRadius(15) // replace with button component
            }

            Button {
                onDecline()
            } label: {
                Image(systemName: "xmark")
                    .foregroundColor(.white)
                    .font(.caption)
            }
        }
        
    }
}

#Preview {
    FriendRowt(
        name: "Name",
        isFriend: false,
        onAccept: {},
        onDecline: {},
        onDelete: {}
    )
    .background(Color.black)
}
