//component : ImageView
/*
 the call
 
 ImageView()
 or
 ImageView(image: selectedImage) >>to display the user's added image
 or 
 ImageView(imageUrl: spot.imageUrl) >>to display image from URL
 
 */

import SwiftUI
struct ImageView: View {
    var image: UIImage? = nil
    var imageUrl: String? = nil
    
    var body: some View {
        RoundedRectangle(cornerRadius: 56)
            .fill(Color.gray.opacity(0.3))
            .overlay {
                if let image {
                    // Display UIImage (for local images)
                    Image(uiImage: image)
                        .resizable()
                        .scaledToFill()
                        .clipShape(RoundedRectangle(cornerRadius: 56))
                } else if let imageUrl, !imageUrl.isEmpty {
                    // Display image from URL
                    AsyncImage(url: URL(string: imageUrl)) { image in
                        image
                            .resizable()
                            .scaledToFill()
                            .clipShape(RoundedRectangle(cornerRadius: 56))
                    } placeholder: {
                        ProgressView()
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                    }
                }
            }
            .frame(height: 540)
            .frame(maxWidth: .infinity, maxHeight: 540)
    }
}
#Preview {
    ImageView()
}
