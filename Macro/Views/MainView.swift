import SwiftUI
import MapKit

struct MainView: View {
    @State private var position: MapCameraPosition =
        .region(
            MKCoordinateRegion(
                center: CLLocationCoordinate2D(latitude: 24.7136, longitude: 46.6753),
                span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05)
            )
        )

    var body: some View {
        ZStack {
            
            //mockup for the pin for now
            //will adjust lateer
            Map(position: $position) {
                Annotation(
                    "",
                    coordinate: CLLocationCoordinate2D(
                        latitude: 24.7136,
                        longitude: 46.6753
                    )
                ) {
                    SpotPin(isMyPin: true)
                    SpotPin(isMyPin: false)

                }
            }
            .ignoresSafeArea()

            VStack {
                HStack {
                    // ptofile icon HERE
                    ProfileButton()
                    Spacer()
                    // FRIENDS BAR
                    FriendsDisplayButton()
                    Spacer()
                    // RIGHT ICON FOR THE LEADERBOARED
                    ZStack {
                        CircularGlassButtonComponent()
                        Image(systemName: "star.fill")
                            .foregroundColor(.black)
                            // i increased the size more than it is in figma , its 19 in figma
                            .font(.system(size: 22, weight: .semibold))
                    }
                }
                .padding(.horizontal)
                .padding(.top, 2)

                Spacer()

                // Removed the VStack that previously tried to host Annotation
                // If you need more overlay content above the map, place it here.

                HStack {
                    ZStack {
                        GlassButton()
                        Image(systemName: "plus")
                            .foregroundColor(.black)
                            // i increased the size more than it is in figma , its 19 in figma
                            .font(.system(size: 22, weight: .semibold))
                    }
                }
                .frame(maxWidth: .infinity, alignment: .trailing)
                .padding(.trailing, 27)
                .padding(.bottom, 35)
            }
        }
    }
}

#Preview {
    MainView()
}
