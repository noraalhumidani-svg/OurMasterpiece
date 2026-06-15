import SwiftUI
import MapKit

struct MainView: View {
    @StateObject  private var vm             = MainVM()
    @StateObject private var friendshipVM = FriendshipViewModel()
    @ObservedObject private var profileManager = ProfileManager.shared  // ← ObservedObject not StateObject
    @State private var showFriends     = false
    @State private var showLeaderboard = false
    @State private var showAddPost     = false
    @State private var usersprofile    = false
    @State private var showSpotDetails = false
    @State private var position: MapCameraPosition = .region(
        MKCoordinateRegion(
            center: CLLocationCoordinate2D(latitude: 24.7136, longitude: 46.6753),
            span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05)
        )
    )

    var body: some View {
        ZStack {
            mapLayer
            overlayLayer
        }
        // ── Sheets at ZStack level — avoids multiple sheet conflict ───────────
        .sheet(isPresented: $showFriends)     { FriendsSheetView(friendshipVM: friendshipVM) }
        .sheet(isPresented: $showSpotDetails) {
            if let spot = vm.selectedSpot {
                SpotDetailsView(spotId: spot.id)
            }
        }
        .navigationDestination(isPresented: $showLeaderboard) { LeaderBoardView() }
        .navigationDestination(isPresented: $showAddPost)     { AddSpotView() }
        .navigationDestination(isPresented: $usersprofile)    { UserProfile() }
        .task {
            // ── Run both in parallel — cuts load time in half ─────────────────
            async let spots: () = vm.onAppear()
            async let profile: () = profileManager.loadProfileIfNeeded()
            _ = await (spots, profile)
        }
        .onChange(of: showAddPost) { _, isShowing in
            if !isShowing { Task { await vm.refresh() } }
        }
        .onChange(of: vm.currentLocation) { _, location in
            guard let location else { return }
            position = .region(MKCoordinateRegion(
                center: location.coordinate,
                span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05)
            ))
        }
    }

    // ── Map ───────────────────────────────────────────────────────────────────

    private var mapLayer: some View {
        Map(position: $position) {
            
            ForEach(vm.spots) { spot in
//                let _ = print(
//                       "Spot:",
//                       spot.id,
//                       "owner:",
//                       spot.owner as Any,
//                       "avatar:",
//                       spot.owner?.avatarUrl as Any
//                   )

                Annotation("", coordinate: CLLocationCoordinate2D(
                    latitude : spot.latitude,
                    longitude: spot.longitude
                    
                    
                )
                ) {
                    
                    
//                    SpotPin(
//                        imageName: spot.owner?.avatarUrl ?? "",
//                        isMyPin: spot.ownerId == profileManager.currentProfile?.profile.id)
                    SpotPin(
                        avatarURL: spot.ownerAvatarUrl,  // ← not spot.owner?.avatarUrl
                        isMyPin  : spot.ownerId == profileManager.currentProfile?.profile.id
                    ) {
                        vm.selectedSpot = spot
                        showSpotDetails = true
                    }
                }
            }
        }
        .ignoresSafeArea()
    }

    // ── Overlay ───────────────────────────────────────────────────────────────

    private var overlayLayer: some View {
        VStack {
            topBar
            Spacer()
            bottomBar
        }
    }

    // ── Top bar ───────────────────────────────────────────────────────────────

    private var topBar: some View {
        HStack {
            ProfileButton(avatarURL: profileManager.avatarURL) {
                usersprofile = true;
                
            }
            Spacer()
            FriendsDisplayButton(action: { showFriends = true })
            Spacer()
            Spacer().frame(width: 48)
        }
        .padding(.horizontal)
        .padding(.top, -40)
    }

    // ── Bottom bar ────────────────────────────────────────────────────────────

    private var bottomBar: some View {
        
        Button {
            showAddPost = true
        } label: {
            ZStack {
                GlassButton()
                    .allowsHitTesting(false)

                Image(systemName: "plus")
                    .foregroundColor(.white)
//                    .font(.appTitle2)
            }
        }
        .frame(maxWidth: .infinity, alignment: .trailing)
        .padding(.trailing, 27)
        .padding(.bottom, 35)

    }
}

#Preview {
    MainView()
}
