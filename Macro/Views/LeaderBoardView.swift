import SwiftUI

struct LeaderBoardView: View {
    @State private var selectedTab = 0
    let tabs = ["Weekly", "Monthly", "Yearly"]

  
    let weeklyUsers: [RankedUser] = [
        RankedUser(name: "Alice", spotsPosted: 120, imageUrl: ""),
        RankedUser(name: "Bob", spotsPosted: 95, imageUrl: ""),
        RankedUser(name: "Carol", spotsPosted: 80, imageUrl: ""),
    ]
    let monthlyUsers: [RankedUser] = []
    let yearlyUsers: [RankedUser] = []

    private var currentUsers: [RankedUser] {
        switch selectedTab {
        case 0: return weeklyUsers
        case 1: return monthlyUsers
        case 2: return yearlyUsers
        default: return []
        }
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                TimelineBar(tabbarItems: tabs, selectedIndex: $selectedTab)

                TopThreeUsers(users: currentUsers)

                RankedUserList(users: currentUsers)
            } .padding()
           
            .animation(.easeInOut, value: selectedTab)  
        }
    }
}

#Preview {
    LeaderBoardView()
}
