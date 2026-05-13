//component : glass button orange 
import SwiftUI
struct GlassButton : View{
    var body : some View {
        VStack{
            HStack{
                Button (action: {}){
                    
                    Circle()
                        .fill(.ultraThinMaterial)
                        .overlay{
                            Circle()
                                .fill(Color("PrimaryColor"))
                                .frame(width: 48 , height: 48)
                                .glassEffect()
                        }
                        .frame(width: 48 , height: 48)
                        .glassEffect()
                }
            }
        }
    }
}
#Preview {
   
            GlassButton()
    
}
