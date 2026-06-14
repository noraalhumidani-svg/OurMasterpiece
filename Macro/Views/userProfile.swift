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

struct UserProfile: View {

    @EnvironmentObject var flowManager: AppFlowManager
    @Environment(\.dismiss) var dismiss
    @StateObject private var vm = UserProfileVM()
    @State private var isEditing = false
    @State private var showDeleteAlert = false

    var body: some View {
        ZStack(alignment: .leading) {
            VStack(spacing: 20) {
                ZStack {
                    Color("PrimaryColor")
                        .opacity(0.5)
                        .frame(height: 220)
                        .clipShape(CurveShape())
                        .ignoresSafeArea(edges: .top)
                    ProfileButton(avatarURL: vm.avatarUrl) { }
                        .frame(width: 50, height: 50)
                        .scaleEffect(3)
                        .offset(y: 33)
                }

                VStack(spacing: 2) {
                    HStack(spacing: 8) {
                        if isEditing {
                            TextField("profile_name_field", text: $vm.displayName)
                                .font(.appTitle2.bold())
                                .multilineTextAlignment(.center)
                                .onSubmit {
                                    isEditing = false
                                    Task { await vm.updateDisplayName(vm.displayName) }
                                }
                        } else {
                            Text(vm.displayName).font(.appTitle2.bold())
                        }
                        Button { isEditing.toggle() } label: {
                            Image(systemName: "pencil").foregroundStyle(.gray)
                        }
                    }
                    Text("@\(vm.username)").font(.appSubheadline).foregroundStyle(.gray)
                }

                HStack(spacing: 40) {
                    ForEach([
                        ("\(vm.spotsCount)",   "profile_spots"),
                        ("\(vm.friendsCount)", "profile_friends"),
                        ("0",                  "profile_badges")
                    ], id: \.0) { val, label in
                        VStack(spacing: 4) {
                            Text(val).font(.appTitle2.bold())
                            Text(LocalizedStringKey(label)).font(.appCaption).foregroundStyle(.gray)
                        }
                    }
                }

                Spacer()

                // MARK: Actions (Sign out + Delete)
                VStack(spacing: 12) {
                    Button {
                        Task {
                            try? await AuthService.shared.signOut()
                            flowManager.signOut()
                        }
                    } label: {
                        Text("profile_signout")
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(.thinMaterial)
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                    }

                    Button {
                        showDeleteAlert = true
                    } label: {
                        Text("profile_delete")
                            .frame(maxWidth: .infinity)
                            .padding()
                            .foregroundStyle(.red)
                            .background(.red.opacity(0.1))
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                    }
                }
                .padding(.horizontal)
                .padding(.bottom, 20)
            }
        }

        // MARK: Delete Confirmation
        .alert("profile_delete_title", isPresented: $showDeleteAlert) {
            Button("profile_cancel", role: .cancel) { }
            Button("profile_delete_btn", role: .destructive) {
                Task {
                    dismiss()
                }
            }
        } message: {
            Text("profile_delete_confirm")
        }
        .task {
            await vm.loadProfileIfNeeded()
        }
    }
}
