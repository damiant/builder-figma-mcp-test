import SwiftUI

struct ContentView: View {
    @State private var hasStarted: Bool = false
    @State private var path: [AppRoute] = []

    var body: some View {
        if hasStarted {
            NavigationStack(path: $path) {
                HomeShell(path: $path)
                    .navigationDestination(for: AppRoute.self) { route in
                        switch route {
                        case .detail(let product):
                            DetailView(path: $path, product: product)
                        case .order(let product):
                            OrderView(path: $path, product: product)
                        case .delivery:
                            DeliveryView(path: $path)
                        }
                    }
            }
        } else {
            OnboardingView(hasStarted: $hasStarted)
        }
    }
}

#Preview {
    ContentView()
}
