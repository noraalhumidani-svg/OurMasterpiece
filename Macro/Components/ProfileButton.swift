//Component : profile iconbutton with avatar inside it

import SwiftUI

struct ProfileButton: View {
    let avatarURL: String?
    let action: () -> Void
    
    init(avatarURL: String? = nil, action: @escaping () -> Void = {}) {
        self.avatarURL = avatarURL
        self.action = action
    }
    
    var body: some View {
        Button(action: action) {
            Circle()
                .fill(Color("AccentColor"))
                .frame(width: 53, height: 53)
                .overlay {
                    if let avatarURL = avatarURL, !avatarURL.isEmpty {
                        AsyncImage(url: URL(string: avatarURL)) { phase in
                            switch phase {
                            case .success(let image):
                                image
                                    .resizable()
                                    .scaledToFill()
                                    .frame(width: 53, height: 53)
                                    .clipShape(Circle())
                            case .failure, .empty:
                                Image(systemName: "person.fill")
                                    .foregroundColor(.white.opacity(0.7))
                                    .font(.title2)
                            @unknown default:
                                Image(systemName: "person.fill")
                                    .foregroundColor(.white.opacity(0.7))
                                    .font(.title2)
                            }
                        }
                    } else {
                        Image(systemName: "person.fill")
                            .foregroundColor(.white.opacity(0.7))
                            .font(.title2)
                    }
                }
                .overlay {
                    Circle()
                        .stroke(Color.white.opacity(0.15), lineWidth: 1)
                }
        }
    }
}

#Preview {
    VStack(spacing: 20) {
        ProfileButton(avatarURL: "https://example.com/avatar.png") {
            print("Profile tapped")
        }
        ProfileButton(avatarURL: nil) {
            print("Profile tapped")
        }
    }
    .padding()
}
