import Foundation
import Combine

@MainActor
class AddNameVM: ObservableObject {
    @Published var name: String = ""
    @Published var isLoading: Bool = false
    @Published var isSuccess: Bool = false
    @Published var errorMessage: String? = nil
    
    private let avatarURL: String
    private let flowManager: AppFlowManager
    
    init(avatarURL: String, flowManager: AppFlowManager) {
        self.avatarURL = avatarURL
        self.flowManager = flowManager
    }

    func saveName() async {
        guard !name.trimmingCharacters(in: .whitespaces).isEmpty else {
            errorMessage = "Please enter your name"
            return
        }

        isLoading = true

        do {
            // Update the profile using ProfileService
            try await ProfileService.shared.updateProfileInfo(
                displayName: name.trimmingCharacters(in: .whitespaces),
                avatarUrl: avatarURL
            )

            flowManager.userName = name
            flowManager.completeNameEntry()
        } catch {
            errorMessage = error.localizedDescription
        }

        isLoading = false
    }
}
