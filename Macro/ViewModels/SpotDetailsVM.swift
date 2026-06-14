// SpotDetailsVM.swift


import Foundation
import Combine

@MainActor
class SpotDetailsVM: ObservableObject {

    @Published var spot        : Spot?   // ← Spot, not NearbySpot
    @Published var visitCount  : Int     = 0
    @Published var visitedByMe : Bool    = false
    @Published var isLoading   : Bool    = false
    @Published var error       : String? = nil

    private let service = SpotService.shared

    func fetchSpotDetails(spotId: String) async {
        isLoading = true
        error     = nil
        defer { isLoading = false }

        do {
            print("getting the spots")
            let response = try await service.getSpot(spotId: spotId)
            spot         = response.spot
            visitCount   = response.visitCount
            visitedByMe  = response.visitedByMe
            
            print(response)
        } catch {
            self.error = error.localizedDescription
        }
    }

    func visitSpot(spotId: String) async {
        error = nil
        do {
            _ = try await service.visitSpot(spotId: spotId)
            await fetchSpotDetails(spotId: spotId)
        } catch {
            self.error = error.localizedDescription
        }
    }
}
