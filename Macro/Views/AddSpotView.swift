import SwiftUI


struct AddSpotView: View {
    @State private var placeName: String = ""
    @State private var placeDesc: String = ""
    var body: some View {
      ScrollView  {VStack(spacing: 16){
          ImageView()
            GlassTextField(text: $placeName, hint: "Place name")
            GlassTextField(text: $placeDesc, hint: "Type what you think...", type: .multiline)
            Text("Share with")
                .foregroundColor(.white.opacity(0.30))
                .font(.system(size: 14, weight: .medium))
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.vertical, 8)
            ShareWith(users: [])
        }.padding()}
    
    }
}

#Preview {
    AddSpotView()
}
