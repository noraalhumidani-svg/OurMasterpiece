//component : ImageView
/*
 the call
 
 ImageView()
 or
 ImageView(image: selectedImage) >>to display the user's added image
 
 */

import SwiftUI
struct ImageView: View {
    var image : UIImage? = nil
    var body: some View {
       RoundedRectangle(cornerRadius: 56)
            .fill(Color.gray.opacity(0.3))
        
            .overlay {
                            if let image {
                                Image(uiImage: image)
                                    .resizable()
                                    .scaledToFill()
                                    .clipShape(RoundedRectangle(cornerRadius: 56))
                            }
                        }
            .frame(height: 540)
        
            .frame(maxWidth: .infinity , maxHeight: 540)
        
        
    }
}
#Preview {
    ImageView()
}
