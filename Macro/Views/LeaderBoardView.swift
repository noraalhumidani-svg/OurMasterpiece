
import SwiftUI


struct LeaderBoardView: View {
    @State private var selectedTab = 0
    let tabs = ["Weekly", "Monthly", "Yearly"]

      var currentData: [String] { //will change it into views
          switch selectedTab {
          case 0: return ["1"]
          case 1: return ["2"]
          case 2: return ["3"]
          default: return []
          }
      }

      var body: some View {
          VStack {
              TimelineBar(tabbarItems: tabs, selectedIndex: $selectedTab)

              ForEach(currentData, id: \.self) { item in
                  Text(item)
              }

              Spacer()
          }
      }
}


#Preview {
    LeaderBoardView()
}
