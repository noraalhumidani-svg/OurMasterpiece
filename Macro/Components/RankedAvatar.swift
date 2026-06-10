import SwiftUI


struct RankedAvatar: View {
    let user: RankedUser
    let rank: Int

    private var isFirst: Bool { rank == 1 }
    private var size: CGFloat { isFirst ? 120 : 90 }
  

    var body: some View {
        VStack {
            if isFirst {
                Image(systemName: "crown.fill")
                    .foregroundStyle(Color(.systemYellow))
                    .font(.appLargeTitle.bold())
            }

            Avatar(imageUrl: user.imageUrl, size: size)
                .padding(6)
                .overlay {
                    Circle().strokeBorder( lineWidth: 6)
                }
                .overlay(alignment: .bottom) {
                    ZStack {
                        Circle()
                            
                            .frame(width: 30)
                        Text("\(rank)")
                            .font(.appCaption).bold()
                            .foregroundStyle(Color(.systemBackground))
                    }
                    .offset(y: 15)
                }
                .padding(.bottom, 12)

            Text(user.name).font(.appHeadline)
            Text("\(user.spotsPosted) Spots Posted").font(.appCaption)
        }
    }
}


struct TopThreeUsers: View {
    let users: [RankedUser]  // pass top 3 already sorted by score

    // re-orders to podium layout: 2nd, 1st, 3rd //tuple array
    private var podiumOrder: [(rank: Int, user: RankedUser)] {
        let ranked = users.prefix(3)//Takes only the first 3 items
            .enumerated()//Wraps each element with its index
            .map { (rank: $0.offset + 1, user: $0.element) }
        guard ranked.count == 3 else { return ranked }
        return [ranked[1], ranked[0], ranked[2]]
    }

    var body: some View {
        HStack(alignment: .bottom) {
            ForEach(podiumOrder, id: \.rank) { item in
                RankedAvatar(user: item.user, rank: item.rank)
            }
        }
    }
}


//will change the model
struct RankedUser {
    let name: String
    let spotsPosted: Int
    let imageUrl: String
}
#Preview {
    TopThreeUsers(users: [
        RankedUser(name: "Alice", spotsPosted: 120, imageUrl: "https://upload.wikimedia.org/wikipedia/commons/4/47/PNG_transparency_demonstration_1.png"),
        RankedUser(name: "Bob", spotsPosted: 95, imageUrl: "https://upload.wikimedia.org/wikipedia/commons/4/47/PNG_transparency_demonstration_1.png"),
        RankedUser(name: "Carol", spotsPosted: 80, imageUrl: "https://upload.wikimedia.org/wikipedia/commons/4/47/PNG_transparency_demonstration_1.png"),
    ])
}
