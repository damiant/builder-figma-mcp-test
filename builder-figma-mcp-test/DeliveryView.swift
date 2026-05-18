import SwiftUI

struct DeliveryView: View {
    @Environment(\.dismiss) private var dismiss

    private let brand = Color(red: 198/255, green: 124/255, blue: 78/255)
    private let textDark = Color(red: 36/255, green: 36/255, blue: 36/255)
    private let textGrey = Color(red: 162/255, green: 162/255, blue: 162/255)
    private let borderGrey = Color(red: 227/255, green: 227/255, blue: 227/255)

    var body: some View {
        GeometryReader { geo in
            ZStack(alignment: .bottom) {
                mapBackground(geo: geo)
                overlays(geo: geo, topInset: geo.safeAreaInsets.top)
                bottomSheet
            }
        }
        .ignoresSafeArea()
        .navigationBarHidden(true)
    }

    private func mapBackground(geo: GeometryProxy) -> some View {
        AsyncImage(url: URL(string: "https://api.builder.io/api/v1/image/assets/TEMP/b7910b9fa7c35d8a702f9404f800ecfead299b4f?width=2162")) { phase in
            if let img = phase.image {
                img.resizable().scaledToFill()
            } else {
                Color(red: 240/255, green: 238/255, blue: 235/255)
            }
        }
        .frame(width: geo.size.width, height: geo.size.height)
        .clipped()
    }

    private func overlays(geo: GeometryProxy, topInset: CGFloat) -> some View {
        let scaleX = geo.size.width / 375
        let scaleY = geo.size.height / 812

        return ZStack {
            RoutePath()
                .stroke(brand, style: StrokeStyle(lineWidth: 4, lineCap: .round, lineJoin: .round))
                .frame(width: 171 * scaleX, height: 143 * scaleY)
                .position(x: (82 + 85.5) * scaleX, y: (169 + 71.5) * scaleY)

            Image(systemName: "mappin.circle.fill")
                .resizable()
                .foregroundColor(brand)
                .frame(width: 24, height: 24)
                .position(x: 78 * scaleX, y: 223 * scaleY)

            driverIcon
                .position(x: 253 * scaleX, y: 331 * scaleY)

            HStack {
                backButton
                Spacer()
                gpsButton
            }
            .padding(.horizontal, 24)
            .padding(.top, topInset + 24)
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
        }
    }

    private var backButton: some View {
        Button(action: { dismiss() }) {
            Image(systemName: "chevron.left")
                .foregroundColor(Color(red: 42/255, green: 42/255, blue: 42/255))
                .frame(width: 44, height: 44)
                .background(Color(red: 237/255, green: 237/255, blue: 237/255))
                .cornerRadius(12)
        }
    }

    private var gpsButton: some View {
        Button(action: {}) {
            Image(systemName: "location.circle")
                .foregroundColor(Color(red: 42/255, green: 42/255, blue: 42/255))
                .frame(width: 44, height: 44)
                .background(Color(red: 237/255, green: 237/255, blue: 237/255))
                .cornerRadius(12)
        }
    }

    private var driverIcon: some View {
        Image(systemName: "bicycle")
            .font(.system(size: 14))
            .foregroundColor(brand)
            .frame(width: 24, height: 24)
            .padding(8)
            .background(.white)
            .clipShape(Circle())
            .shadow(color: Color(red: 184/255, green: 184/255, blue: 184/255).opacity(0.25), radius: 4)
    }

    private var bottomSheet: some View {
        VStack(spacing: 0) {
            RoundedRectangle(cornerRadius: 16)
                .fill(Color(red: 227/255, green: 227/255, blue: 227/255))
                .frame(width: 45, height: 5)
                .padding(.top, 16)
                .padding(.bottom, 20)

            VStack(alignment: .leading, spacing: 0) {
                VStack(spacing: 4) {
                    Text("10 minutes left")
                        .font(.custom("Sora", size: 16).weight(.semibold))
                        .foregroundColor(textDark)
                    HStack(spacing: 0) {
                        Text("Delivery to ")
                            .font(.custom("Sora", size: 12))
                            .foregroundColor(textGrey)
                        + Text("Jl. Kpg Sutoyo")
                            .font(.custom("Sora", size: 12).weight(.semibold))
                            .foregroundColor(Color(red: 42/255, green: 42/255, blue: 42/255))
                    }
                }
                .frame(maxWidth: .infinity)
                .padding(.bottom, 20)

                progressBar
                    .padding(.horizontal, 6)
                    .padding(.bottom, 16)

                deliveryStatusCard
                    .padding(.horizontal, 0)
                    .padding(.bottom, 16)

                driverCard
            }
            .padding(.horizontal, 24)
            .padding(.bottom, 24)
        }
        .background(.white)
        .cornerRadius(24, corners: [.topLeft, .topRight])
    }

    private var progressBar: some View {
        HStack(spacing: 10) {
            ForEach(0..<4) { i in
                Rectangle()
                    .fill(i < 3 ? Color(red: 54/255, green: 192/255, blue: 126/255) : borderGrey)
                    .frame(height: 4)
                    .cornerRadius(20)
            }
        }
    }

    private var deliveryStatusCard: some View {
        HStack(spacing: 16) {
            Image(systemName: "bicycle")
                .font(.system(size: 22))
                .foregroundColor(brand)
                .frame(width: 56, height: 56)
                .overlay(RoundedRectangle(cornerRadius: 12).stroke(borderGrey, lineWidth: 1))
                .cornerRadius(12)

            VStack(alignment: .leading, spacing: 4) {
                Text("Delivered your order")
                    .font(.custom("Sora", size: 14).weight(.semibold))
                    .foregroundColor(textDark)
                Text("We will deliver your goods to you in the shortest possible time.")
                    .font(.custom("Sora", size: 12).weight(.light))
                    .foregroundColor(textGrey)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 8)
        .overlay(RoundedRectangle(cornerRadius: 12).stroke(borderGrey, lineWidth: 1))
        .cornerRadius(12)
    }

    private var driverCard: some View {
        HStack {
            AsyncImage(url: URL(string: "https://api.builder.io/api/v1/image/assets/TEMP/71ccffa8997879b002975720150e2faa6972ee4a?width=112")) { phase in
                if let img = phase.image {
                    img.resizable().scaledToFill()
                } else {
                    Color(red: 162/255, green: 162/255, blue: 162/255)
                }
            }
            .frame(width: 56, height: 56)
            .clipShape(RoundedRectangle(cornerRadius: 14))

            VStack(alignment: .leading, spacing: 4) {
                Text("Brooklyn Simmons")
                    .font(.custom("Sora", size: 14).weight(.semibold))
                    .foregroundColor(textDark)
                Text("Personal Courier")
                    .font(.custom("Sora", size: 12))
                    .foregroundColor(textGrey)
            }

            Spacer()

            Button(action: {}) {
                Image(systemName: "phone")
                    .foregroundColor(Color(red: 42/255, green: 42/255, blue: 42/255))
                    .frame(width: 44, height: 44)
                    .overlay(RoundedRectangle(cornerRadius: 12).stroke(borderGrey, lineWidth: 1))
                    .cornerRadius(12)
            }
        }
    }
}

struct RoutePath: Shape {
    func path(in rect: CGRect) -> Path {
        var p = Path()
        let sx = rect.width / 171
        let sy = rect.height / 143
        p.move(to: CGPoint(x: 170.5 * sx, y: 142.5 * sy))
        p.addLine(to: CGPoint(x: 170.5 * sx, y: 0))
        p.addLine(to: CGPoint(x: 158.5 * sx, y: 5.5 * sy))
        p.addLine(to: CGPoint(x: 38.5 * sx, y: 12 * sy))
        p.addLine(to: CGPoint(x: 38.5 * sx, y: 36 * sy))
        p.addLine(to: CGPoint(x: 13.5 * sx, y: 37.5 * sy))
        p.addLine(to: CGPoint(x: 15.5 * sx, y: 67.5 * sy))
        p.addLine(to: CGPoint(x: 0, y: 68.5 * sy))
        return p
    }
}

#Preview {
    NavigationStack {
        DeliveryView()
    }
}
