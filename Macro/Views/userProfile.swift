//
//  userProfile.swift
//  Macro
//
//  Created by Nora Abdullah Alhumaydani on 17/12/1447 AH.
//

import SwiftUI

struct UserProfile: View {

    @EnvironmentObject var flowManager: AppFlowManager
    @Environment(\.dismiss) var dismiss
    @StateObject private var vm = UserProfileVM()

    @State private var isEditing = false
    @State private var showDeleteAlert = false

    var body: some View {
        ZStack(alignment: .leading) {
            VStack(spacing: 20) {

                // HEADER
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

                // NAME + USERNAME
                VStack(spacing: 2) {
                    HStack(spacing: 8) {

                        if isEditing {
                            TextField("Name", text: $vm.displayName)
                                .font(.appTitle2.bold())
                                .multilineTextAlignment(.center)
                                .onSubmit {
                                    isEditing = false
                                    Task {
                                        await vm.updateDisplayName(vm.displayName)
                                    }
                                }
                        } else {
                            Text(vm.displayName)
                                .font(.appTitle2.bold())
                        }

                        Button {
                            isEditing.toggle()
                        } label: {
                            Image(systemName: "pencil")
                                .foregroundStyle(.gray)
                        }
                    }

                    Text("@\(vm.username)")
                        .font(.appSubheadline)
                        .foregroundStyle(.gray)
                }

                // STATS
                HStack(spacing: 40) {

                    VStack(spacing: 4) {
                        Text("\(vm.spotsCount)")
                            .font(.appTitle2.bold())
                        Text(LocalizedStringKey("profile_spots"))
                            .font(.appCaption)
                            .foregroundStyle(.gray)
                    }

                    VStack(spacing: 4) {
                        Text("\(vm.friendsCount)")
                            .font(.appTitle2.bold())
                        Text(LocalizedStringKey("profile_friends"))
                            .font(.appCaption)
                            .foregroundStyle(.gray)
                    }

                    VStack(spacing: 4) {
                        Text("0")
                            .font(.appTitle2.bold())
                        Text(LocalizedStringKey("profile_badges"))
                            .font(.appCaption)
                            .foregroundStyle(.gray)
                    }
                }

                Spacer()

                // ACTIONS
                VStack(spacing: 12) {

                    Button {
                        Task {
                            try? await AuthService.shared.signOut()
                            flowManager.signOut()
                        }
                    } label: {
                        Text(LocalizedStringKey("profile_signout"))
                            .font(.appBody)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(.thinMaterial)
                            .clipShape(RoundedRectangle(cornerRadius: 24))
                    }

                    Button {
                        showDeleteAlert = true
                    } label: {
                        Text(LocalizedStringKey("profile_delete"))
                            .font(.appBody)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .foregroundStyle(.red)
                            .background(.red.opacity(0.1))
                            .clipShape(RoundedRectangle(cornerRadius: 24))
                    }
                }
                .padding(.horizontal)
                .padding(.bottom, 20)
            }
        }

        // DELETE ALERT
        .alert(
            LocalizedStringKey("profile_delete"),
            isPresented: $showDeleteAlert
        ) {

            Button(role: .cancel) {
                Text(LocalizedStringKey("profile_cancel"))
            }

            Button(role: .destructive) {
                Task {
                    await vm.deleteAccount()
                    dismiss()
                    flowManager.deleteAccount()
                }
            } label: {
                Text(LocalizedStringKey("profile_delete_btn"))
            }

        } message: {
            Text(LocalizedStringKey("profile_delete_confirm"))
        }

        // LOAD
        .task {
            await vm.loadProfileIfNeeded()
        }
    }
}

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
