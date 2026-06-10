import Foundation
import Combine
internal import Auth
import Supabase

@MainActor
class AddNameVM: ObservableObject {
    @Published var name: String = ""
    @Published var isLoading: Bool = false
    @Published var isSuccess: Bool = false
    @Published var errorMessage: String? = nil

    func saveName() async {
        guard !name.trimmingCharacters(in: .whitespaces).isEmpty else {
            errorMessage = "Please enter your name"
            return
        }

        isLoading = true

        do {
            let user = try await AuthService.shared.supabase.auth.currentUser
            guard let userId = user?.id else { return }

            try await AuthService.shared.supabase
                .from("profiles")
                .update(["display_name": name])
                .eq("id", value: userId.uuidString)
                .execute()

            isSuccess = true
        } catch {
            errorMessage = error.localizedDescription
        }

        isLoading = false
    }
}
