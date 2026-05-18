import SwiftUI

struct RankedUserList: View {
    var users: [RankedUser]
    var currentUserId: String = ""  // pass current user's id to check

    var body: some View {
        VStack(spacing: 0) {
            ForEach(users.indices, id: \.self) { index in
                let user = users[index]
                let isCurrentUser = user.name == currentUserId  // swap for actual id check

                HStack {
                    Text("\(index + 1)")
                        .font(.headline)
                        .frame(width: 24)

                    Avatar(imageUrl: user.imageUrl, size: 50)

                    Text(user.name)

                    Spacer()

                    Text("\(user.spotsPosted) Spots")
                        .foregroundStyle(.secondary)
                }
                .padding()
                .background {
                    if isCurrentUser {
                        RoundedRectangle(cornerRadius: 16)
                            .fill(Color.accentColor.opacity(0.15))
                            .glassEffect(in: .rect(cornerRadius: 16))
                    }
                }
                 
             

                if index < users.count - 1 {
                    Divider().padding(.horizontal)
                }
            }
        }
    }
}

#Preview {
    let user = RankedUser(
        name: "Alice",
        spotsPosted: 120,
        imageUrl: "https://upload.wikimedia.org/wikipedia/commons/4/47/PNG_transparency_demonstration_1.png"
    )
    let user2 = RankedUser(
        name: "bob",
        spotsPosted: 120,
        imageUrl: "https://upload.wikimedia.org/wikipedia/commons/4/47/PNG_transparency_demonstration_1.png"
    )
    RankedUserList(users: [user, user2, user2], currentUserId: "Alice")
}
