import SwiftUI

struct Avatar: View {
    var imageUrl : String = "https://upload.wikimedia.org/wikipedia/commons/4/47/PNG_transparency_demonstration_1.png"
    var body: some View {
        AsyncImage(url: URL(string: imageUrl)) { image in
            image
                .resizable()
                .scaledToFill()
        } placeholder: {
            ProgressView()
        }
        .frame(width: 176, height: 176).background(Color("PrimaryColor"))
        .clipShape(Circle())
        
    }
}


#Preview {
    Avatar()
}
