import SwiftUI

struct ContentView: View {
    @State private var showMain = false

    var body: some View {
        if showMain {
            MainTabView()
        } else {
            OnboardingView {
                showMain = true
            }
        }
    }
}

struct MainTabView: View {
    private let brand = Color(red: 198/255, green: 124/255, blue: 78/255)

    var body: some View {
        TabView {
            NavigationStack {
                HomeView()
            }
            .tabItem {
                Image(systemName: "house.fill")
                Text("Home")
            }

            NavigationStack {
                Text("Favorites")
                    .font(.custom("Sora", size: 16))
                    .navigationTitle("Favorites")
            }
            .tabItem {
                Image(systemName: "heart")
                Text("Favorites")
            }

            NavigationStack {
                Text("Cart")
                    .font(.custom("Sora", size: 16))
                    .navigationTitle("Cart")
            }
            .tabItem {
                Image(systemName: "bag")
                Text("Cart")
            }

            NavigationStack {
                Text("Notifications")
                    .font(.custom("Sora", size: 16))
                    .navigationTitle("Notifications")
            }
            .tabItem {
                Image(systemName: "bell")
                Text("Notifications")
            }
        }
        .tint(brand)
    }
}

#Preview {
    ContentView()
}
