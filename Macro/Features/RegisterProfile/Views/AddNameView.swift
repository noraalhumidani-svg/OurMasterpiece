import SwiftUI

struct AddNameView: View {
    let avatarURL: String
    let flowManager: AppFlowManager
    @StateObject var viewModel: AddNameVM
    
    init(avatarURL: String, flowManager: AppFlowManager) {
        self.avatarURL = avatarURL
        self.flowManager = flowManager
        self._viewModel = StateObject(wrappedValue: AddNameVM(avatarURL: avatarURL, flowManager: flowManager))
    }
    
    var body: some View {
        VStack(spacing: 16) {
            Spacer()
            Avatar(imageUrl: avatarURL)
            // claude was here: connected to viewModel.name not local state
            GlassTextField(text: $viewModel.name, label: "Add your name", hint: "Your Name")
            Spacer()
            if viewModel.isLoading {
                ProgressView()
            } else {
                PrimaryButton(buttonLabel: "Done") {
                    Task {
                        await viewModel.saveName()
                    }
                }
               
                .disabled(viewModel.name.trimmingCharacters(in: .whitespaces).isEmpty)
                .opacity(viewModel.name.trimmingCharacters(in: .whitespaces).isEmpty ? 0.5 : 1)
            }
            Spacer()
        }
        .padding()
    }
}
//
//#Preview {
//    AddNameView(avatarURL: "https://example.com/avatar.png", flowManager: AppFlowManager())
//}
