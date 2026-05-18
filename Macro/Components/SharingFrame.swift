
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

    @Environment(\.openURL) private var openURL

    var body: some View {

        VStack(alignment: .leading, spacing: 15) {

            Text("Find friends from other apps")
                .foregroundColor(.white.opacity(0.30))
                .font(.system(size: 14, weight: .medium))

            HStack() {

                SocialButtonComponent(
                    imageName: "snapchat",
                    color: .yellow,
                    action: {
                        openApp("")
                    }
                )
Spacer()
                SocialButtonComponent(
                    imageName: "whatsApp",
                    color: .green,
                    action: {
                        openApp("")
                    }
                )
                Spacer()
                SocialButtonComponent(
                    imageName: "insta",
                    color: .pink,
                    action: {
                        openApp("")
                    }
                )
                Spacer()
                SocialButtonComponent(
                    imageName: "link",
                    color: .gray,
                    action: {
                        openApp("")
                    }
                )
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
}

#Preview {

    ZStack {
        Color.black.ignoresSafeArea()

        SocialMediaComponent()
    }
}
