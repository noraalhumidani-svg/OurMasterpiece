//
//  SpotDetailsVM.swift
//  Macro
//

import Foundation
import Combine
@MainActor
class SpotDetailsVM: ObservableObject {
    
    @Published var spot: Spot?
    @Published var visitCount: Int = 0
    @Published var visitedByMe: Bool = false
    @Published var isLoading: Bool = false
    @Published var error: String?
    
    private let service = SpotService.shared
    
    // ── Fetch spot details ───────────────────────────────────────────────────
    func fetchSpotDetails(spotId: String) async {
        isLoading = true
        error = nil
        defer { isLoading = false }
        
        do {
            let response = try await service.getSpot(spotId: spotId)
            spot = response.spot
            visitCount = response.visitCount
            visitedByMe = response.visitedByMe
        } catch {
            self.error = error.localizedDescription
        }
    }
    
    // ── Visit spot ────────────────────────────────────────────────────────────
    func visitSpot(spotId: String) async {
        error = nil
        
        do {
            _ = try await service.visitSpot(spotId: spotId)
            // Refresh the spot details to get updated visit count
            await fetchSpotDetails(spotId: spotId)
        } catch {
            self.error = error.localizedDescription
        }
    }
}
