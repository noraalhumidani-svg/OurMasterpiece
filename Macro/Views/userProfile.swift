//
//  userProfile.swift
//  Macro
//
//  Created by Nora Abdullah Alhumaydani on 17/12/1447 AH.
//

import SwiftUI

struct CurveShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: 0, y: 0))
        path.addLine(to: CGPoint(x: rect.width, y: 0))
        path.addLine(to: CGPoint(x: rect.width, y: rect.height * 0.75))
        path.addQuadCurve(
            to: CGPoint(x: 0, y: rect.height * 0.75),
            control: CGPoint(x: rect.width / 2, y: rect.height * 1.1)
        )
        path.closeSubpath()
        return path
    }
}

struct userProfile: View {
    @Environment(\.dismiss) var dismiss
    @State private var name = "Name"
    @State private var isEditing = false

    var body: some View {
        ZStack(alignment: .leading) {
            VStack(spacing: 20) {
                ZStack{
                    Color("PrimaryColor")
                        .opacity(0.5)
                        .frame(height: 220)
                        .clipShape(CurveShape())
                        .ignoresSafeArea(edges: .top)
                    //add it in apple sign in view Cc:aisha
                    ProfileButton()
                        .frame(width: 50, height: 50)
                        .scaleEffect(3)
                        .offset(y: 33)
                }
                VStack(spacing: 2) {
                    HStack(spacing: 8) {
                        if isEditing {
                            TextField("Name", text: $name)
                                .font(.appTitle2.bold())
                                .multilineTextAlignment(.center)
                                .onSubmit { isEditing = false }
                        } else {
                            Text(name).font(.appTitle2.bold())
                        }
                        Button { isEditing.toggle() } label: {
                            Image(systemName: "pencil").foregroundStyle(.gray)
                        }
                    }
                    Text("@USERNAME").font(.appSubheadline).foregroundStyle(.gray)
                }
                HStack(spacing: 40) {
                    ForEach([("10", "Spots"), ("8", "Friends"), ("3", "Badges")], id: \.0) { val, label in
                        VStack(spacing: 4) {
                            Text(val).font(.appTitle2.bold())
                            Text(label).font(.appCaption).foregroundStyle(.gray)
                        }
                    }
                }
                Spacer()
                PrimaryButton(buttonLabel: "Share your profile").padding(.bottom, 300)
            }
        }
        .navigationBarHidden(true)
    }
}
#Preview { userProfile() }
