import SwiftUI

struct ShareUser: Identifiable {
    let id        : UUID
    let name      : String
    let imageUrl  : String
    let profileId : String
}

struct ShareWith: View {
    let users        : [ShareUser]
    @Binding var selectedIDs : Set<UUID>
    @Binding var visibility  : VisibilityMode

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(alignment: .top, spacing: 16) {

                // ── All ───────────────────────────────────────────────────────
                VisibilityOption(
                    icon     : "person.2.fill",
                    label    : "All",
                    selected : visibility == .friends
                ) {
                    visibility = .friends
                    selectedIDs.removeAll()
                }

                // ── Only Me ───────────────────────────────────────────────────
                VisibilityOption(
                    icon     : "lock.fill",
                    label    : "Only Me",
                    selected : visibility == .private
                ) {
                    visibility = .private
                    selectedIDs.removeAll()
                }

                // ── Divider ───────────────────────────────────────────────────
                if !users.isEmpty {
                    Rectangle()
                        .fill(.secondary.opacity(0.3))
                        .frame(width: 1, height: 56)
                        .padding(.horizontal, 4)
                }

                // ── Individual friends ────────────────────────────────────────
                ForEach(users) { user in
                    let isSelected = selectedIDs.contains(user.id)

                    VStack(spacing: 4) {
                        Avatar(imageUrl: user.imageUrl, size: 50)
                            .padding(3)
                            .overlay {
                                Circle()
                                    .strokeBorder(
                                        isSelected ? Color.accentColor : Color.clear,
                                        lineWidth: 3
                                    )
                            }
                            .onTapGesture {
                                // Tapping a friend switches to custom mode
                                visibility = .custom
                                if isSelected {
                                    selectedIDs.remove(user.id)
                                    // If no friends selected, go back to friends mode
                                    if selectedIDs.isEmpty { visibility = .friends }
                                } else {
                                    selectedIDs.insert(user.id)
                                }
                            }

                        Text(user.name)
                            .font(.appCaption2)
                            .lineLimit(1)
                            .foregroundStyle(isSelected ? .primary : .secondary)
                    }
                    .frame(width: 50)
                }
            }
            .padding(.horizontal)
        }
    }
}

// ── Reusable visibility option button ─────────────────────────────────────────

private struct VisibilityOption: View {
    let icon    : String
    let label   : String
    let selected: Bool
    let onTap   : () -> Void

    var body: some View {
        VStack(spacing: 4) {
            Circle()
                .fill(selected ? Color.accentColor.opacity(0.2) : Color.secondary.opacity(0.2))
                .frame(width: 50, height: 50)
                .overlay {
                    Image(systemName: icon)
                        .foregroundStyle(selected ? Color.accentColor : Color.secondary)
                }
                .padding(3)
                .overlay {
                    Circle()
                        .strokeBorder(
                            selected ? Color.accentColor : Color.clear,
                            lineWidth: 3
                        )
                }
                .onTapGesture { onTap() }

            Text(label)
                .font(.appCaption2)
                .foregroundStyle(selected ? .primary : .secondary)
        }
        .frame(width: 50)
    }
}
