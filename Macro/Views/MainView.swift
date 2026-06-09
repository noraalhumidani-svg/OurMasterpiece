import SwiftUI
import MapKit

struct MainView: View {
    
    @StateObject private var friendshipVM = FriendshipViewModel()

    @State private var showFriends = false
    @State private var showLeaderboard = false
    @State private var showAddPost = false
    @State private var usersprofile = false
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
                    ProfileButton(){
                        
                        usersprofile = true
                        
                    }
                    Spacer()
                    
                    FriendsDisplayButton(friendsCount: 5, action: {
                        showFriends = true
                    })
                    
                    Spacer()
                    
                    ZStack {
                        CircularGlassButtonComponent()
                        Image(systemName: "star.fill")
                            .foregroundColor(.black)
                            .font(.system(size: 22, weight: .semibold))
                            .onTapGesture {
                                showLeaderboard = true
                            }
                    }
                   
                }                          // ← HStack closes here
                .padding(.horizontal)
                .padding(.top)
           

                Spacer()


                HStack {
                    ZStack {
                        GlassButton()
                        Image(systemName: "plus")
                            .foregroundColor(.black)
                            .onTapGesture {
                                showAddPost = true
                            }
                            // i increased the size more than it is in figma , its 19 in figma
                            .font(.system(size: 22, weight: .semibold))
                            
                           
                    }
                   
                }
                .frame(maxWidth: .infinity, alignment: .trailing)
                .padding(.trailing, 27)
                .padding(.bottom, 35)
        
            } .sheet(isPresented: $showFriends) {
                FriendsSheetView() .environmentObject(friendshipVM)
            }
            .navigationDestination(isPresented: $showLeaderboard) {
                LeaderBoardView()
            }
            .navigationDestination(isPresented: $showAddPost) {
                AddSpotView()
            }
            .navigationDestination(isPresented: $usersprofile) {
                userProfile()
            }
        }
        
    }
}

#Preview {
    MainView()
}
