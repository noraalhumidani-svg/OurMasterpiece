//component : content field
//the call has to have a parameter based on what the user will enter
import SwiftUI

struct ContentField: View {
    @Binding var text: String

    var body: some View {
        TextField(" Describe the spot...", text: $text, axis: .vertical)
            .lineLimit(1...)
            .padding()
//            .background(Color(.systemGray3).opacity(0.2))
//            .glassEffect(in: RoundedRectangle(cornerRadius: 12))
//            .padding(.horizontal)
            .disabled(true)
    }
}
#Preview {
    @Previewable @State var text: String = ""
       ZStack {
           Color.black.ignoresSafeArea()
           ContentField(text: $text)
       }
}
