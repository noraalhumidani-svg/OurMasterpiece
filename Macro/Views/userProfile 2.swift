import SwiftUI

struct userProfile: View {
    @StateObject private var viewModel = userProfileVM()
    @State private var showChooseAvatar = false
    @State private var showEditName = false
    @State private var editedName = ""
    
    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                
                // MARK: - Profile Header
                VStack(spacing: 16) {
                    
                    // Avatar with tap to change
                    Button {
                        showChooseAvatar = true
                    } label: {
                        if let avatarURL = viewModel.avatarUrl {
                            Avatar(imageUrl: avatarURL, size: 120)
                        } else {
                            Circle()
                                .fill(Color("AccentColor"))
                                .frame(width: 120, height: 120)
                                .overlay {
                                    Image(systemName: "person.fill")
                                        .foregroundColor(.white.opacity(0.7))
                                        .font(.system(size: 40))
                                }
                        }
                    }
                    .overlay(alignment: .bottomTrailing) {
                        Circle()
                            .fill(Color.primary)
                            .frame(width: 32, height: 32)
                            .overlay {
                                Image(systemName: "camera.fill")
                                    .foregroundColor(.white)
                                    .font(.system(size: 12))
                            }
                            .offset(x: -8, y: -8)
                    }
                    
                    // Display Name with edit button
                    HStack {
                        Text(viewModel.displayName)
                            .font(.appLargeTitle)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                        
                        Button {
                            editedName = viewModel.displayName
                            showEditName = true
                        } label: {
                            Image(systemName: "pencil")
                                .foregroundColor(.white.opacity(0.7))
                                .font(.system(size: 16))
                        }
                    }
                    
                    // Username (read-only)
                    Text("@\(viewModel.username)")
                        .font(.appSubheadline)
                        .foregroundColor(.white.opacity(0.7))
                }
                .padding(.top, 20)
                
                // MARK: - Stats
                HStack(spacing: 40) {
                    VStack(spacing: 8) {
                        Text("\(viewModel.spotsCount)")
                            .font(.appTitle2)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                        Text("Spots")
                            .font(.appCaption)
                            .foregroundColor(.white.opacity(0.7))
                    }
                    
                    VStack(spacing: 8) {
                        Text("\(viewModel.friendsCount)")
                            .font(.appTitle2)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                        Text("Friends")
                            .font(.appCaption)
                            .foregroundColor(.white.opacity(0.7))
                    }
                }
                .padding()
                .background(Color.white.opacity(0.1))
                .cornerRadius(16)
                
                // MARK: - Loading State
                if viewModel.isLoading {
                    ProgressView()
                        .tint(.white)
                        .padding()
                }
                
                // MARK: - Error State
                if let error = viewModel.error {
                    Text(error)
                        .foregroundColor(.red)
                        .font(.appCaption)
                        .multilineTextAlignment(.center)
                        .padding()
                }
                
                Spacer()
            }
            .padding()
        }
        .background(Color.black.ignoresSafeArea())
        .navigationTitle("Profile")
        .navigationBarTitleDisplayMode(.inline)
        .task {
            await viewModel.loadProfileIfNeeded()
        }
        .sheet(isPresented: $showChooseAvatar) {
            ChooseAvatarView { avatarURL in
                showChooseAvatar = false
                Task {
                    await viewModel.updateAvatar(avatarURL)
                }
            }
        }
        .alert("Edit Name", isPresented: $showEditName) {
            TextField("Display Name", text: $editedName)
                .autocorrectionDisabled()
            
            Button("Save") {
                guard !editedName.trimmingCharacters(in: .whitespaces).isEmpty else { return }
                Task {
                    await viewModel.updateDisplayName(editedName.trimmingCharacters(in: .whitespaces))
                }
            }
            .disabled(editedName.trimmingCharacters(in: .whitespaces).isEmpty)
            
            Button("Cancel", role: .cancel) {}
        } message: {
            Text("Enter your new display name")
        }
    }
}

//#Preview {
//    NavigationStack {
//        userProfile()
//    }
//}