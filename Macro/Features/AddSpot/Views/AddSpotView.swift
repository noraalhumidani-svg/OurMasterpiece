import SwiftUI

struct AddSpotView: View {
    @Environment(\.dismiss) var dismiss
    @StateObject private var vm = AddSpotVM()

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {

                ImageView()
                    .overlay {
                        CameraView(capturedImage: $vm.selectedImage)
                            .clipShape(RoundedRectangle(cornerRadius: 20))
                    }

                GlassTextField(text: $vm.title, hint: "Place name")
                GlassTextField(text: $vm.message, hint: "Type what you think...", type: .multiline)

                Text("Share with")
                    .foregroundColor(.white.opacity(0.30))
                    .font(.system(size: 14, weight: .medium))
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.vertical, 8)

                // ── ShareWith handles all visibility logic internally ──────────
                if vm.isLoadingFriends {
                    ProgressView().padding(.top, 8)
                } else {
                    ShareWith(
                        users        : vm.friendsAsShareUsers,
                        selectedIDs  : $vm.selectedFriendIDs,
                        visibility   : $vm.visibility
                    )
                }

                if vm.isLoading {
                    ProgressView()
                } else {
                    PrimaryButton(buttonLabel: "Post") {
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
        .onChange(of: vm.isSuccess) { _, success in
            if success { dismiss() }
        }
        .navigationTitle("Add A Spot")
    }
}

#Preview { AddSpotView() }
