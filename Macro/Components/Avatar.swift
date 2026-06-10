import SwiftUI

struct Avatar: View {
    let imageUrl: String
    let size: CGFloat
    
    init(imageUrl: String, size: CGFloat = 176) {
        self.imageUrl = imageUrl
        self.size = size
    }
    
    var body: some View {
        AsyncImage(url: URL(string: imageUrl)) { phase in
            switch phase {
            case .success(let image):
                image
                    .resizable()
                    .scaledToFill()
                    .frame(width: size, height: size)
                    .clipShape(Circle())
            case .failure:
                // Fallback avatar on failure
                Circle()
                    .fill(Color("AccentColor"))
                    .frame(width: size, height: size)
                    .overlay {
                        Image(systemName: "person.fill")
                            .foregroundColor(.white.opacity(0.7))
                            .font(.system(size: size * 0.4))
                    }
            case .empty:
                // Loading placeholder
                Circle()
                    .fill(Color("PrimaryColor"))
                    .frame(width: size, height: size)
                    .overlay {
                        ProgressView()
                            .tint(.white)
                            .scaleEffect(size > 100 ? 1.0 : 0.8)
                    }
            @unknown default:
                // Unknown state fallback
                Circle()
                    .fill(Color.gray.opacity(0.3))
                    .frame(width: size, height: size)
            }
        }
    }
}

#Preview {
    VStack(spacing: 20) {
        Avatar(imageUrl: "https://upload.wikimedia.org/wikipedia/commons/4/47/PNG_transparency_demonstration_1.png", size: 120)
        Avatar(imageUrl: "invalid-url", size: 80)
        Avatar(imageUrl: "", size: 60)
    }
    .padding()
}
