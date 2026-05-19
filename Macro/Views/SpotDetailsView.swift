
import SwiftUI

struct SpotDetailsView: View {
    @State var text: String = "rfedws"
      
    var body: some View {
        VStack(spacing: 16){
            ImageView()
            HStack{
                Avatar(imageUrl: "", size: 50)
                VStack{   Text("Spot Name")
                    Text("UserName").font(.body).foregroundColor(.secondary)}
                Spacer()
                ZStack {
                    CircularGlassButtonComponent()
                    Image(systemName: "mappin.and.ellipse")
                        .foregroundColor(.black)
                        .font(.system(size: 22, weight: .semibold))
                }
        
               
            }
            ContentField(text: $text)
            //primary button
            PrimaryButton(buttonLabel: "Visit")
        }.padding() .presentationDetents([.medium, .large])
        
    }
}


#Preview {
    SpotDetailsView()
}
