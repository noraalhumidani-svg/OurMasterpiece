import SwiftUI

struct Avatar: View {
    var imageUrl : String
   var size : CGFloat = 176
    var body: some View {
        AsyncImage(url: URL(string: imageUrl)) { image in
            image
                .resizable()
                .scaledToFill()
        } placeholder: {
            ProgressView()
        }
        .frame(width: size, height: size).background(Color("PrimaryColor"))
        .clipShape(Circle())
        
    }
}


#Preview {
    Avatar(imageUrl: "https://upload.wikimedia.org/wikipedia/commons/4/47/PNG_transparency_demonstration_1.png")
}
