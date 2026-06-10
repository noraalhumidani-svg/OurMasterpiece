//
//  AddSpotVM.swift
//  Macro
//
//  Created by Nora Abdullah Alhumaydani on 22/12/1447 AH.
//
import Foundation
import UIKit
import CoreLocation
import Combine
//import Supabase
@MainActor
class AddSpotVM: ObservableObject {
        @Published var title          = ""
        @Published var message        = ""
        @Published var selectedImage  : UIImage? = nil
        @Published var visibility: VisibilityMode = .friends
        @Published var selectedFriends: [String] = []
        @Published var isLoading = false
        @Published var isSuccess = false
        @Published var error     : String? = nil
    private let locationManager = CLLocationManager()
    
    
    func postSpot() async {
            guard !title.trimmingCharacters(in: .whitespaces).isEmpty else {
                error = "Please add a place name"
                return
            }

            isLoading = true

            do {
               //will look into later
                let location = locationManager.location
                let lat = location?.coordinate.latitude  ?? 0.0
                let lng = location?.coordinate.longitude ?? 0.0

               
                var imageUrl: String? = nil
                if let image = selectedImage {
                    imageUrl = try await SpotService.shared.uploadImage(image)
                }

               
                _ = try await SpotService.shared.addSpot(
                    title          : title,
                    latitude       : lat,
                    longitude      : lng,
                    visibilityMode : visibility,
                    message        : message.isEmpty ? nil : message,
                    imageUrl       : imageUrl,
                    visibleTo: visibility == .custom ? selectedFriends : nil
                )

                isSuccess = true

            } catch {
                self.error = error.localizedDescription
            }

            isLoading = false
        }
    }


