import SwiftUI

struct PrimaryButton: View {
    var buttonLabel: String = ""
    var width: CGFloat?
    var action: () -> Void = { }
    
    var body: some View {
        Button(action:
            action) {
            Text(buttonLabel)   .padding(.vertical, 8)
                .frame(maxWidth: width ?? .infinity,)
                .font(.appBody)
        }
        .buttonStyle(.borderedProminent)
    }
}

#Preview {
    PrimaryButton()
}
