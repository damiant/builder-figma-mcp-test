import SwiftUI

struct OnboardingView: View {
    @Binding var hasStarted: Bool

    var body: some View {
        ZStack(alignment: .bottom) {
            Image("OnboardingCoffee")
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .ignoresSafeArea()

            LinearGradient(
                colors: [Color.black.opacity(0), AppColor.greyDark],
                startPoint: .top,
                endPoint: .bottom
            )
            .frame(height: 460)
            .frame(maxWidth: .infinity)
            .allowsHitTesting(false)

            VStack(spacing: 24) {
                VStack(spacing: 8) {
                    Text("Fall in Love with Coffee in Blissful Delight!")
                        .font(AppFont.semibold(32))
                        .foregroundStyle(.white)
                        .multilineTextAlignment(.center)
                        .lineSpacing(4)
                        .fixedSize(horizontal: false, vertical: true)

                    Text("Welcome to our cozy coffee corner, where every cup is a delightful for you.")
                        .font(AppFont.regular(14))
                        .foregroundStyle(AppColor.greyLighter)
                        .multilineTextAlignment(.center)
                        .lineLimit(nil)
                        .fixedSize(horizontal: false, vertical: true)
                }
                .frame(width: 327)

                Button {
                    withAnimation { hasStarted = true }
                } label: {
                    Text("Get Started")
                        .font(AppFont.semibold(16))
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .background(AppColor.brown)
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                }
                .padding(.horizontal, 24)
            }
            .padding(.bottom, 40)
        }
        .background(AppColor.greyDark)
    }
}

#Preview {
    OnboardingView(hasStarted: .constant(false))
}
