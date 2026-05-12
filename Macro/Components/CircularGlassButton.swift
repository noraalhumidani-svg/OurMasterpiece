
//
//  CircularGlassButtonComponent.swift
//  Macro
//
//  Created by Nora Abdullah Alhumaydani on 25/11/1447 AH.
//


//component : circuler glass button
import SwiftUI
struct CircularGlassButtonComponent : View{
    var body : some View {
        VStack{
            HStack{
                Button (action: {}){
                    Circle()
                        .fill(.ultraThinMaterial)
                        .overlay{
                            Circle()
                                .fill(Color.white.opacity(0.5))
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
   
            CircularGlassButtonComponent()
    
}
