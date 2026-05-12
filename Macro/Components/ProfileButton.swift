//Component : profile iconbutton with avatar inside it

import SwiftUI
struct ProfileButton : View {
    var action:  () -> Void = {}
    var imageName: String? = nil
    
    var body: some View {
        Button(action: action){
            Circle()
                .fill(Color("PrimaryColor"))
                .frame(width: 53 , height: 53)
            
            //HERE IS THE AVATAR
               .overlay{
                   if let imageName = imageName {
                                          Image(imageName)
                                              .resizable()
                                              .scaledToFill()
                                              .clipShape(Circle())
                                      }
                    
                }
                .overlay{
                    Circle()
                        .stroke(Color.white.opacity(0.15), lineWidth: 1 )
                }
            
        }
    }
    
}
#Preview {
    ProfileButton()
}
