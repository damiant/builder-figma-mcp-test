import SwiftUI

struct OnboardingView: View {
    let onGetStarted: () -> Void

    var body: some View {
        GeometryReader { geo in
            ZStack(alignment: .bottom) {
                AsyncImage(url: URL(string: "https://api.builder.io/api/v1/image/assets/TEMP/2d245bdb1fdd4d0ec89df23cf81f018b4efbe7d4?width=750")) { phase in
                    if let img = phase.image {
                        img.resizable().scaledToFill()
                    } else {
                        Color.black
                    }
                }
                .frame(width: geo.size.width, height: geo.size.height)
                .clipped()

                LinearGradient(
                    stops: [
                        .init(color: .clear, location: 0),
                        .init(color: Color(red: 5/255, green: 5/255, blue: 5/255), location: 0.24)
                    ],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .frame(height: geo.size.height * 0.6)

                VStack(spacing: 0) {
                    VStack(spacing: 8) {
                        Text("Fall in Love with\nCoffee in Blissful\nDelight!")
                            .font(.custom("Sora", size: 32).weight(.semibold))
                            .foregroundColor(.white)
                            .multilineTextAlignment(.center)
                            .lineSpacing(4)

                        Text("Welcome to our cozy coffee corner, where every cup is a delightful for you.")
                            .font(.custom("Sora", size: 14))
                            .foregroundColor(Color(red: 162/255, green: 162/255, blue: 162/255))
                            .multilineTextAlignment(.center)
                    }
                    .padding(.bottom, 40)

                    Button(action: onGetStarted) {
                        Text("Get Started")
                            .font(.custom("Sora", size: 16).weight(.semibold))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .frame(height: 56)
                            .background(Color(red: 198/255, green: 124/255, blue: 78/255))
                            .cornerRadius(16)
                    }
                }
                .padding(.horizontal, 24)
                .padding(.bottom, 50)
            }
        }
        .ignoresSafeArea()
    }
}

#Preview {
    OnboardingView(onGetStarted: {})
}
