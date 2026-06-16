
import SwiftUI
struct SocialButtonComponent: View {
    
    let imageName: String
    let color: Color
    let action: () -> Void

    var body: some View {

        Button {
            action()
        } label: {

            Circle()
                .fill(color)
                .frame(width: 56, height: 56)
                .overlay(
                    Image(imageName)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 60, height: 60)
                )
        }
    }
}

struct SocialMediaComponent: View {

    var username: String = ""
    @Environment(\.openURL) private var openURL

    var body: some View {

        VStack(alignment: .leading, spacing: 15) {

            Text("Find friends from other apps")
                .foregroundColor(.white.opacity(0.30))
                .font(.appSubheadline)

            HStack() {

                SocialButtonComponent(
                    imageName: "snapchat",
                    color: .yellow,
                    action: {
                        openApp("snapchat://send?text=Add me on Marreet! My username is @\(username)")
                    }
                )
Spacer()
                SocialButtonComponent(
                    imageName: "whatsApp",
                    color: .green,
                    action: {
                        openApp("whatsapp://send?text=Add me on Marreet! My username is @\(username)")
                    }
                )
                Spacer()
                SocialButtonComponent(
                    imageName: "insta",
                    color: .pink,
                    action: {
                        openApp("instagram://")                    }
                )
                Spacer()
                SocialButtonComponent(
                    imageName: "tiktok",
                    color: .pink,
                    action: {
                        openApp("tiktok://")                    }
                )
//                SocialButtonComponent(
//                    imageName: "link",
//                    color: .gray,
//                    action: {
//                            UIPasteboard.general.string = "Add me on Marreet! My username is @\(username)"
//                        }
//                )
            }
        }
        .padding(.horizontal, 24)
             .padding(.vertical, 16)
             .frame(maxWidth: .infinity, minHeight: 110, alignment: .center).glassEffect(in: .rect(cornerRadius: 16))
        .background(Color.gray.opacity(0.24))
        .overlay(
            RoundedRectangle(cornerRadius: 10)
                .stroke(Color.white.opacity(0.08), lineWidth: 1)
        )
        .cornerRadius(26)
    }

    
    private func openApp(_ urlString: String) {

        guard let url = URL(string: urlString) else {
            return
        }

        openURL(url)
    }
    
    
    private func shareViaSheet(_ text: String) {
        let activityVC = UIActivityViewController(
            activityItems: [text],
            applicationActivities: nil
        )
        
        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
           let window = windowScene.windows.first,
           let rootVC = window.rootViewController {
            rootVC.present(activityVC, animated: true)
        }
    }
}

#Preview {

    ZStack {
        Color.black.ignoresSafeArea()

        SocialMediaComponent()
    }
}
