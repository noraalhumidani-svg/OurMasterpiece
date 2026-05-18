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
                        .overlay{
                            Circle()
                                .stroke(Color.white.opacity(0.6))
                            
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
