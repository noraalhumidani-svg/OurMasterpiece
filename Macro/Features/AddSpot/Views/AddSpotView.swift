import SwiftUI

struct AddSpotView: View {
    @Environment(\.dismiss) var dismiss
    @StateObject private var vm = AddSpotVM()
    @State private var showCamera = false

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {

    
                ImageView()
                    .overlay {
                        CameraView(capturedImage: $vm.selectedImage)
                            .clipShape(RoundedRectangle(cornerRadius: 20))
                    }

                // place name
                GlassTextField(text: $vm.title, hint: NSLocalizedString("spot_place_name", comment:""))
                               
                               // description
                GlassTextField(text: $vm.message, hint:NSLocalizedString( "spot_description",comment:""), type: .multiline)

                // WILL ADD IT LATER
//                Text("spot_share_with")
//                    .foregroundColor(.white.opacity(0.30))
//                    .font(.system(size: 14, weight: .medium))
//                    .frame(maxWidth: .infinity, alignment: .leading)
//                    .padding(.vertical, 8)

//                ShareWith(users: [])

                // post button
                if vm.isLoading {
                    ProgressView()
                } else {
                    PrimaryButton(buttonLabel:NSLocalizedString( "spot_post",comment:"")) {
                        Task { await vm.postSpot() }
                    }
                    .disabled(vm.title.trimmingCharacters(in: .whitespaces).isEmpty)
                    .opacity(vm.title.trimmingCharacters(in: .whitespaces).isEmpty ? 0.5 : 1)
                }

                if let error = vm.error {
                    Text(error).foregroundStyle(.red).font(.caption)
                }
            }
            .padding()
        }
        .sheet(isPresented: $showCamera) {
            CameraView(capturedImage: $vm.selectedImage)
        }
        .onChange(of: vm.isSuccess) { _, success in
            if success { dismiss() }
        } .navigationTitle(NSLocalizedString("add_spot_title", comment:""))
    }
}
#Preview {
    AddSpotView()
}
