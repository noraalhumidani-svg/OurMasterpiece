import SwiftUI
import MapKit

struct MainView: View {
    @StateObject private var vm = MainVM()
    @StateObject private var profileManager = ProfileManager.shared
    @State private var showFriends = false
    @State private var showLeaderboard = false
    @State private var showAddPost = false
    @State private var usersprofile = false
    @State private var showSpotDetails = false
    @State private var position: MapCameraPosition = .region(
        MKCoordinateRegion(
            center: CLLocationCoordinate2D(latitude: 24.7136, longitude: 46.6753),
            span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05)
        )
    )

    var body: some View {
        ZStack {
            Map(position: $position) {
                ForEach(vm.spots) { spot in
                    Annotation("", coordinate: CLLocationCoordinate2D(
                        latitude: spot.latitude,
                        longitude: spot.longitude
                    )) {
                        SpotPin(isMyPin: true) {
                            vm.selectedSpot = spot
                            showSpotDetails = true
                        }
                    }
                }
            }
            .ignoresSafeArea()

            VStack {
                HStack {
                    ProfileButton(avatarURL: profileManager.avatarURL) { usersprofile = true }
                    Spacer()
                    //not set yet
                    FriendsDisplayButton( action: { showFriends = true })
                    Spacer()
                    Spacer()
                        .frame(width: 48)    //for now, instead of Leaderboard button
//                    ZStack {
//                        CircularGlassButtonComponent()
//                        Image(systemName: "star.fill")
//                            .foregroundColor(.black)
//                            .font(.appTitle2)
//                            .onTapGesture { showLeaderboard = true }
//                    }
                }
                .padding(.horizontal)
                .padding(.top, -40)

                Spacer()

                HStack {
                    ZStack {
                        GlassButton()
                        Image(systemName: "plus")
                            .foregroundColor(.black)
                            .font(.appTitle2)
                            .onTapGesture { showAddPost = true }
                    }
                }
                .frame(maxWidth: .infinity, alignment: .trailing)
                .padding(.trailing, 27)
                .padding(.bottom, 35)
            }
            .sheet(isPresented: $showFriends) { FriendsSheetView() }
            .sheet(isPresented: $showSpotDetails) {
                if let spot = vm.selectedSpot {
                    SpotDetailsView(spotId: spot.id)
                }
            }
            .navigationDestination(isPresented: $showLeaderboard) { LeaderBoardView() }
            .navigationDestination(isPresented: $showAddPost) { AddSpotView() }
            .navigationDestination(isPresented: $usersprofile) { UserProfile() }
        }
        .task { 
            await vm.onAppear() 
            await profileManager.loadProfileIfNeeded()
        }
        .onChange(of: showAddPost) { _, isShowing in
            if !isShowing { Task { await vm.refresh() } }
        }
        .onChange(of: vm.currentLocation) { _, location in
            if let location = location {
                position = .region(MKCoordinateRegion(
                    center: location.coordinate,
                    span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05)
                ))
            }
        }
    }
}

#Preview {
    MainView()
}
