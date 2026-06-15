// SpotService.swift

import Foundation
import UIKit

class SpotService {

    static let shared = SpotService()
    private init() {}

    private let client = APIClient.shared

    func addSpot(
        title          : String,
        latitude       : Double,
        longitude      : Double,
        visibilityMode : VisibilityMode,
        message        : String?  = nil,
        imageUrl       : String?  = nil,
        visibleTo      : [String]? = nil
    ) async throws -> Spot {
        let body = AddSpotRequest(
            title: title, message: message, imageUrl: imageUrl,
            latitude: latitude, longitude: longitude,
            visibilityMode: visibilityMode.rawValue,
            visibleTo: visibleTo
        )
        let response: AddSpotResponse = try await client.request(
            .addSpot, method: "POST", body: body
        )
        return response.spot
    }

    func getNearbySpots(
        lat    : Double,
        lng    : Double,
        radius : Double = 10000
    ) async throws -> [NearbySpot] {          // ← NearbySpot
        let response: NearbySpotsResponse = try await client.request(
            .nearbySpots(lat: lat, lng: lng, radius: radius)
        )
        return response.spots                 // now [NearbySpot] since NearbySpotsResponse.spots is [NearbySpot]
    }

    func getSpot(spotId: String) async throws -> SpotResponse {
        try await client.request(.getSpot(spotId: spotId))
    }

    func visitSpot(spotId: String) async throws -> VisitResponse {
        let body = VisitSpotRequest(spotId: spotId)
        return try await client.request(.visitSpot, method: "POST", body: body)
    }

    // ── Image upload ──────────────────────────────────────────────────────────
    // Call this before addSpot. Pass the returned url as imageUrl.

    func uploadImage(_ image: UIImage) async throws -> String {
        guard let data = image.jpegData(compressionQuality: 0.8) else {
            throw APIError.badRequest("Failed to convert image to JPEG")
        }
        let response: UploadResponse = try await client.upload(
            .uploadImage,
            imageData : data,
            filename  : "spot_\(Date().timeIntervalSince1970).jpg",
            mimeType  : "image/jpeg"
        )
        return response.url
    }
    
    
    
}
