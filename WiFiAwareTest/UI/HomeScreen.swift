import SwiftUI

struct HomeScreen: View {
    var body: some View {
        NavigationStack {
            List {
                Section {
                    NavigationLink("Receiver") {
                        ReceiverScreen()
                    }

                    NavigationLink("Sender") {
                        SenderScreen()
                    }
                }

                Section {
                    HStack {
                        Text("WiFi Aware Available")

                        Spacer()

                        Text(WiFiAwareUtil.isAvailable ? "Yes" : "No")
                    }
                }
            }
        }
    }
}
