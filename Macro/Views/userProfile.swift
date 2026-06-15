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
                            TextField("Name", text: $vm.displayName)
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
                        ("\(vm.spotsCount)", "Spots"),
                        ("\(vm.friendsCount)", "Friends"),
                        ("0", "Badges")
                    ], id: \.0) { val, label in
                        VStack(spacing: 4) {
                            Text(val).font(.appTitle2.bold())
                            Text(label).font(.appCaption).foregroundStyle(.gray)
                        }
                    }
                }

                Spacer()
                // MARK: Actions (Sign out + Delete)
                VStack(spacing: 12) {

                    Button {
                        Task {
                            try? await AuthService.shared.signOut()
//                            dismiss()
                            flowManager.signOut()
                        }
                    } label: {
                        Text("Sign Out").font(.appBody)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(.thinMaterial)
                            .clipShape(RoundedRectangle(cornerRadius: 24))
                    }

                    Button {
                        showDeleteAlert = true
                    } label: {
                        Text("Delete Account").font(.appBody)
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

        // MARK: Delete Confirmation
        .alert("Delete Account?", isPresented: $showDeleteAlert) {
            Button("Cancel", role: .cancel) { }

            Button("Delete", role: .destructive) {
                Task {
                    await vm.deleteAccount()

                    dismiss()
                    flowManager.deleteAccount()

                }
            }
        } message: {
            Text("This action cannot be undone.")
        }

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
