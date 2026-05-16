//component : visited by section
//the code will be edited later pass actual images rather than colors

import SwiftUI

struct VisitedBySection: View {
    var visitors: [Color] = []  // just colors for now ,images later

    var body: some View {
        
        VStack(alignment: .leading, spacing: 8) {
            Text("   Visited by...")
                .foregroundStyle(.white)
                .font(.system(size: 20))
                .fontWeight(.semibold)

            
            
            HStack(spacing: -12) {

                // show only first 3
                ForEach(0..<min(3, visitors.count), id: \.self) { i in
                    Circle()
                        .fill(visitors[i])
                        .frame(width: 52, height: 51)
                        .overlay {
                            Circle().stroke(Color.black, lineWidth: 2)
                        }
                }

                // show 3+ only if more than 3
                if visitors.count > 3 {
                    Text("  \(visitors.count -  3)+")
                        .foregroundStyle(.white)
                        .fontWeight(.medium)
                        .padding(.leading, 8)
                }
            }
            
            .padding()
            .background(Color.gray.opacity(0.2).glassEffect())
            .cornerRadius(35)
            
        }
      
    }
}
#Preview {
    ZStack {
       
        VisitedBySection(visitors: [.green, .pink, .yellow, .orange, .blue])
    }
}
