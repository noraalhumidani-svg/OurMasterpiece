import SwiftUI

struct PrimaryButton: View {
    var buttonLabel: String = ""
    var width: CGFloat?
    var action: () -> Void = { }
    
    var body: some View {
        Button(action:
            action) {
            Text(buttonLabel)
                .frame(maxWidth: width ?? .infinity, maxHeight: 44).font(.appBody)
        }
        .buttonStyle(.borderedProminent)
    }
}

#Preview {
    PrimaryButton()
}
