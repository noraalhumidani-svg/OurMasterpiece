
import SwiftUI

struct SpotDetailsView: View {
    let spotId: String
    @StateObject private var vm = SpotDetailsVM()
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        VStack(spacing: 16) {
            if vm.isLoading {
                ProgressView("spot_loading")
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else if let spot = vm.spot {

                ImageView(imageUrl: spot.imageUrl)

                HStack {
                    if let avatarUrl = spot.owner?.avatarUrl {
                        Avatar(imageUrl: avatarUrl, size: 50)
                    } else {
                        Circle()
                            .fill(Color("AccentColor"))
                            .frame(width: 50, height: 50)
                            .overlay {
                                Image(systemName: "person.fill")
                                    .foregroundColor(.white.opacity(0.7))
                                    .font(.title3)
                            }
                    }
                    VStack(alignment: .leading) {
                        Text(spot.title)
                            .font(.appTitle2)
                        Text(spot.owner?.username ?? NSLocalizedString("spot_unknown", comment: ""))
                            .font(.appBody)
                            .foregroundColor(.secondary)
                    }
                    Spacer()
                    ZStack {
                        CircularGlassButtonComponent()
                        Image(systemName: "mappin.and.ellipse")
                            .foregroundColor(.black)
                            .font(.appTitle2)
                    }
                }

                if let message = spot.message, !message.isEmpty {
                    Text(message)
                        .font(.appBody)
                        .multilineTextAlignment(.leading)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding()
                        .background(.ultraThinMaterial)
                        .cornerRadius(12)
                }

            } else if let error = vm.error {
                VStack {
                    Text("spot_error_title")
                        .font(.appTitle2)
                    Text(error)
                        .font(.appBody)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            }
        }
        .padding()
        .presentationDetents([.medium, .large])
        .task {
            await vm.fetchSpotDetails(spotId: spotId)
        }
    }
}

#Preview {
    SpotDetailsView(spotId: "sample-spot-id")
}
