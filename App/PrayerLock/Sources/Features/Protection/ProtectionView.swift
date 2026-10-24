import SwiftUI

// Version 1.0 has no app blocking, so these screens are empty and never shown (the app never
// sets `screenTimeEnabled`). The full screens are on `main` (tag `full-with-screentime`).

struct ProtectionView: View {
    /// Pushed inside another navigation stack rather than standing alone.
    var embedded = false

    var body: some View { EmptyView() }
}

struct ProtectionSetupPanel: View {
    var body: some View { EmptyView() }
}
