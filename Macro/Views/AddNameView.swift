import SwiftUI

struct AddNameView: View {
    @State private var name: String = ""
    var body: some View {
        VStack(spacing: 16) {
            Spacer()
           Avatar(imageUrl: "")
           GlassTextField(text: $name , label: "Add your name", hint: "Your Name")
            Spacer()
            PrimaryButton(buttonLabel: "Done")
            Spacer()
        }.padding()
        
    }
}

#Preview {
    AddNameView()
}
