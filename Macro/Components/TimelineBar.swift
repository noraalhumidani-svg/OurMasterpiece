import SwiftUI

struct TimelineBar: View {
    var tabbarItems: [String] = ["Weekly", "Monthly", "Yearly"]
    @Binding var selectedIndex: Int
    @Namespace private var tabAnimation

    var body: some View {
        HStack(spacing: 0) {
            ForEach(tabbarItems.indices, id: \.self) { index in
                Text(tabbarItems[index])
                    .font(.appSubheadline)
                    .frame(maxWidth: .infinity)        // ← even spacing
                    .padding(.vertical, 8)
                    .background {
                        if selectedIndex == index {
                            Capsule()
                                .fill(Color("PrimaryColor"))
                                .matchedGeometryEffect(id: "tab", in: tabAnimation) // ← sliding bg
                        }
                    }
                    .onTapGesture {
                        withAnimation(.spring(duration: 0.3)) {
                            selectedIndex = index
                        }
                    }
            }
        }
        .padding(4)
        .background(Color(.systemGray6))
        .clipShape(Capsule())
    }
}

//#Preview {
//    TimelineBar()
//        .padding()
//}
