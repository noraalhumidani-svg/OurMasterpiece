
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

        VStack(alignment: .center, spacing: 15) {

            Text("Find friends from other apps")
                .foregroundColor(.white.opacity(0.30))
                .font(.system(size: 14, weight: .medium))

            HStack(spacing: 25) {

                SocialButtonComponent(
                    imageName: "snapchat",
                    color: .yellow,
                    action: {
                        openApp("")
                    }
                )

                SocialButtonComponent(
                    imageName: "whatsApp",
                    color: .green,
                    action: {
                        openApp("")
                    }
                )

                SocialButtonComponent(
                    imageName: "insta",
                    color: .pink,
                    action: {
                        openApp("")
                    }
                )

                SocialButtonComponent(
                    imageName: "link",
                    color: .gray,
                    action: {
                        openApp("")
                    }
                )
            }
        }
        .padding(.leading, 21)
        .padding(.trailing, 23)
        .padding(.top, 9)
        .padding(.bottom, 15)
        .frame(width: 360, height: 110, alignment: .center)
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
