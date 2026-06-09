import SwiftUI

struct AddNameView: View {
    @StateObject var viewModel = AddNameVM()
    
    var body: some View {
        VStack(spacing: 16) {
            Spacer()
            Avatar(imageUrl: "")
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
        
        .fullScreenCover(isPresented: $viewModel.isSuccess) {
            NavigationStack {
                MainView()
            }
        }
    }
}

#Preview {
    AddNameView()
}
