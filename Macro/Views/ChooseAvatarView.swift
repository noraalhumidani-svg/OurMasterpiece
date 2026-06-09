
import SwiftUI

struct ChooseAvatarView: View {
    
    @StateObject private var viewModel = ChooseAvatarViewModel()
    var onAvatarSelected: (String) -> Void
    
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color(red: 44/255, green: 26/255, blue: 14/255),
                    Color(red: 26/255, green: 10/255, blue: 0/255)
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            
            VStack(spacing: 0) {
                
                // ── Top Bar ───────────────────────────────────────────────
                HStack {
                    Button(action: {}) {
                        Image(systemName: "chevron.left")
                            .foregroundColor(.white)
                            .padding(15)
                            .background(Color.white.opacity(0.15))
                            .clipShape(Circle())
                    }
                    Spacer()
                    Button("Skip") {
                        if let url = viewModel.selectedAvatarURL {
                            onAvatarSelected(url)
                        }
                    }
                    .foregroundColor(.white)
                    
                }
                .padding(.horizontal, 20)
                .padding(.top, 16)
                
                // ── Title ─────────────────────────────────────────────────
                Text("Choose your character")
                    .font(.title2)
                    .fontWeight(.semibold)
                    .foregroundColor(.white)
                    .padding(.top, 32)
                
                Spacer()
                
                // ── Loading / Avatars ─────────────────────────────────────
                if viewModel.isLoading {
                    ProgressView()
                        .tint(.white)
                        .frame(height: 280)
                } else {
                    TabView(selection: $viewModel.selectedIndex) {
                        ForEach(0..<viewModel.avatarURLs.count, id: \.self) { index in
                            AsyncImage(url: URL(string: viewModel.avatarURLs[index])) { phase in
                                switch phase {
                                case .success(let image):
                                    image
                                        .resizable()
                                        .scaledToFit()
                                        .frame(width: 220, height: 220)
                                case .failure:
                                    Image(systemName: "person.circle.fill")
                                        .resizable()
                                        .frame(width: 220, height: 220)
                                        .foregroundColor(.gray)
                                case .empty:
                                    ProgressView()
                                        .frame(width: 220, height: 220)
                                @unknown default:
                                    EmptyView()
                                }
                            }
                            .tag(index)
                        }
                    }
                    .tabViewStyle(.page(indexDisplayMode: .never))
                    .frame(height: 280)
                }
                
                // ── Dots Indicator ────────────────────────────────────────
                HStack(spacing: 8) {
                    ForEach(0..<viewModel.avatarURLs.count, id: \.self) { index in
                        Circle()
                            .fill(index == viewModel.selectedIndex ? Color.white : Color.white.opacity(0.3))
                            .frame(width: index == viewModel.selectedIndex ? 10 : 7,
                                   height: index == viewModel.selectedIndex ? 10 : 7)
                            .animation(.easeInOut, value: viewModel.selectedIndex)
                    }
                }
                .padding(.top, 20)
                
                Spacer()
                
                // ── Next Button ───────────────────────────────────────────
                Button(action: {
                    if let url = viewModel.selectedAvatarURL {
                        onAvatarSelected(url)
                    }
                }) {
                    Text("Next")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 18)
                        .background(Color.accent)
                        .cornerRadius(30)
                }
                .padding(.horizontal, 24)
                .padding(.bottom, 40)
            }
        }
        .onAppear {
            viewModel.loadAvatars()
        }
    }
}

#Preview {
    ChooseAvatarView(onAvatarSelected: { _ in })
}

