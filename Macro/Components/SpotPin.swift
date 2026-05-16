/*
 component : spot pin
 
 هنا طريقة المناداه بتكون :
 
 ل بين اليوزر
 SpotPin(isMyPin: true , imageName : "الافاتار")
 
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
    var imageName: String? = nil
    var isMyPin: Bool = false

    var body: some View {
        ZStack(alignment: .top) {

            PinShape()
                .fill(isMyPin ? Color("PrimaryColor") : Color.gray)
                .frame(width: 39, height: 48)

            
            //inner circle that will contain avatar later
            Circle()
                .fill(Color.yellow)
                .frame(width: 30, height: 30)
                .overlay {
                    if let imageName {
                        Image(imageName)
                            .resizable()
                            .scaledToFill()
                            .clipShape(Circle())
                    } else {
                        Image(systemName: "person.fill")
                            .foregroundStyle(isMyPin ? Color("PrimaryColor") : Color.gray)
                            .font(.title)
                    }
                }
                .padding(.top, 5)
        }
    }
}
#Preview {
    HStack(spacing: 20) {
           SpotPin(isMyPin: true)
           SpotPin(isMyPin: false)
       }
}
