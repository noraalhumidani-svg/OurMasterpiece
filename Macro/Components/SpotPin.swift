/*
 component : spot pin
 
 هنا طريقة المناداه بتكون :
 
  Pin اليوزر
 
 SpotPin(isMyPin: true , imageName : "الافاتار"){
    showPost = true
 }
 
 الفريند نغير من ترو الى فولس
 
 
 */


import SwiftUI

//custom pin shape here created by claude since there are not any in SF Symbols

struct PinShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        let w = rect.width
        let radius = w / 2
        let center = CGPoint(x: rect.midX, y: radius)

        path.addArc(
            center: center,
            radius: radius,
            startAngle: .degrees(150),
            endAngle: .degrees(30),
            clockwise: false
            
        )

        path.addLine(to: CGPoint(x: rect.midX, y: rect.height))
        path.closeSubpath()
        

        return path
    }
}

struct SpotPin: View {
    var avatarURL: String?      // ← URL string, optional
    var isMyPin: Bool = false
    var action: () -> Void = {}

    var body: some View {
        Button(action: action) {
            ZStack(alignment: .top) {

                if isMyPin {
                    PinShape()
                        .fill(Color("PrimaryColor"))
                        .frame(width: 39, height: 48)
                } else {
                    PinShape()
                        .fill(.ultraThinMaterial)
                        .frame(width: 39, height: 48)
                    PinShape()
                        .fill(Color(.systemGray3).opacity(0.4))
                        .frame(width: 39, height: 48)
                    PinShape()
                        .stroke(Color.white.opacity(0.2), lineWidth: 1)
                        .frame(width: 39, height: 48)
                }

                Circle()
                    .fill(Color.yellow)
                    .frame(width: 30, height: 30)
                    .overlay {
                        if let urlString = avatarURL,
                           let url = URL(string: urlString) {
                            AsyncImage(url: url) { phase in
                                switch phase {
                                case .success(let image):
                                    image
                                        .resizable()
                                        .scaledToFill()
                                        .clipShape(Circle())
                                default:
                                    // Show fallback while loading or on error
                                    Image(systemName: "person.fill")
                                        .foregroundStyle(.white)
                                        .font(.appTitle)
                                }
                            }
                        } else {
                            Image(systemName: "person.fill")
                                .foregroundStyle(.white)
                                .font(.appTitle)
                        }
                    }
                    .padding(.top, 5)
            }
        }
    }
}
