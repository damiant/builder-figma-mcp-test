import SwiftUI

struct OrderView: View {
    let item: CoffeeItem

    @State private var deliveryMode: DeliveryMode = .deliver
    @State private var quantity = 1

    private let brand = Color(red: 198/255, green: 124/255, blue: 78/255)
    private let brandLight = Color(red: 249/255, green: 242/255, blue: 237/255)
    private let surfaceLight = Color(red: 249/255, green: 249/255, blue: 249/255)
    private let textDark = Color(red: 36/255, green: 36/255, blue: 36/255)
    private let textGrey = Color(red: 162/255, green: 162/255, blue: 162/255)
    private let borderGrey = Color(red: 227/255, green: 227/255, blue: 227/255)

    enum DeliveryMode { case deliver, pickup }

    private var totalPrice: Double { item.price * Double(quantity) }
    private let deliveryFee: Double = 1.0
    private let originalDeliveryFee: Double = 2.0

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 0) {
                deliveryToggle
                    .padding(.horizontal, 24)
                    .padding(.top, 16)

                addressSection
                    .padding(.top, 24)

                Divider()
                    .padding(.horizontal, 24)
                    .padding(.top, 16)

                productRow
                    .padding(.horizontal, 24)
                    .padding(.top, 16)

                Rectangle()
                    .fill(brandLight)
                    .frame(height: 4)
                    .padding(.top, 16)

                discountRow
                    .padding(.horizontal, 24)
                    .padding(.top, 16)

                paymentSummary
                    .padding(.horizontal, 24)
                    .padding(.top, 24)

                Spacer(minLength: 160)
            }
        }
        .background(surfaceLight)
        .navigationTitle("Order")
        .navigationBarTitleDisplayMode(.inline)
        .overlay(alignment: .bottom) {
            bottomBar
        }
    }

    private var deliveryToggle: some View {
        HStack(spacing: 0) {
            Button(action: { deliveryMode = .deliver }) {
                Text("Deliver")
                    .font(.custom("Sora", size: 16).weight(deliveryMode == .deliver ? .semibold : .regular))
                    .foregroundColor(deliveryMode == .deliver ? .white : Color(red: 36/255, green: 36/255, blue: 36/255))
                    .frame(maxWidth: .infinity)
                    .frame(height: 35)
                    .background(deliveryMode == .deliver ? brand : Color.clear)
                    .cornerRadius(8)
            }
            Button(action: { deliveryMode = .pickup }) {
                Text("Pick Up")
                    .font(.custom("Sora", size: 16).weight(deliveryMode == .pickup ? .semibold : .regular))
                    .foregroundColor(deliveryMode == .pickup ? .white : Color(red: 36/255, green: 36/255, blue: 36/255))
                    .frame(maxWidth: .infinity)
                    .frame(height: 35)
                    .background(deliveryMode == .pickup ? brand : Color.clear)
                    .cornerRadius(8)
            }
        }
        .padding(4)
        .background(Color(red: 237/255, green: 237/255, blue: 237/255))
        .cornerRadius(12)
    }

    private var addressSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Delivery Address")
                .font(.custom("Sora", size: 16).weight(.semibold))
                .foregroundColor(textDark)

            VStack(alignment: .leading, spacing: 4) {
                Text("Jl. Kpg Sutoyo")
                    .font(.custom("Sora", size: 14).weight(.semibold))
                    .foregroundColor(Color(red: 49/255, green: 49/255, blue: 49/255))
                Text("Kpg. Sutoyo No. 620, Bilzen, Tanjungbalai.")
                    .font(.custom("Sora", size: 12))
                    .foregroundColor(textGrey)
            }

            HStack(spacing: 8) {
                addressActionButton(label: "Edit Address", icon: "pencil")
                addressActionButton(label: "Add Note", icon: "note.text")
            }
        }
        .padding(.horizontal, 24)
    }

    private func addressActionButton(label: String, icon: String) -> some View {
        Button(action: {}) {
            HStack(spacing: 4) {
                Image(systemName: icon)
                    .font(.system(size: 12))
                Text(label)
                    .font(.custom("Sora", size: 12))
            }
            .foregroundColor(Color(red: 49/255, green: 49/255, blue: 49/255))
            .padding(.horizontal, 12)
            .padding(.vertical, 6)
            .background(.white)
            .overlay(RoundedRectangle(cornerRadius: 16).stroke(Color(red: 162/255, green: 162/255, blue: 162/255), lineWidth: 1))
            .cornerRadius(16)
        }
    }

    private var productRow: some View {
        HStack(spacing: 16) {
            AsyncImage(url: URL(string: item.imageURL)) { phase in
                if let img = phase.image {
                    img.resizable().scaledToFill()
                } else {
                    Color(red: 220/255, green: 200/255, blue: 180/255)
                }
            }
            .frame(width: 54, height: 54)
            .clipShape(RoundedRectangle(cornerRadius: 8))

            VStack(alignment: .leading, spacing: 4) {
                Text(item.name)
                    .font(.custom("Sora", size: 16).weight(.semibold))
                    .foregroundColor(textDark)
                Text(item.subtitle)
                    .font(.custom("Sora", size: 12))
                    .foregroundColor(textGrey)
            }

            Spacer()

            HStack(spacing: 18) {
                Button(action: { if quantity > 1 { quantity -= 1 } }) {
                    Image(systemName: "minus")
                        .font(.system(size: 12, weight: .medium))
                        .foregroundColor(Color(red: 162/255, green: 162/255, blue: 162/255))
                        .frame(width: 24, height: 24)
                        .overlay(RoundedRectangle(cornerRadius: 20).stroke(brandLight, lineWidth: 1))
                }
                Text("\(quantity)")
                    .font(.custom("Sora", size: 14).weight(.semibold))
                    .foregroundColor(Color(red: 42/255, green: 42/255, blue: 42/255))
                Button(action: { quantity += 1 }) {
                    Image(systemName: "plus")
                        .font(.system(size: 12, weight: .medium))
                        .foregroundColor(Color(red: 42/255, green: 42/255, blue: 42/255))
                        .frame(width: 24, height: 24)
                        .overlay(RoundedRectangle(cornerRadius: 20).stroke(brandLight, lineWidth: 1))
                }
            }
        }
    }

    private var discountRow: some View {
        HStack {
            HStack(spacing: 16) {
                Image(systemName: "tag")
                    .foregroundColor(brand)
                Text("1 Discount is Applies")
                    .font(.custom("Sora", size: 14).weight(.semibold))
                    .foregroundColor(Color(red: 49/255, green: 49/255, blue: 49/255))
            }
            Spacer()
            Image(systemName: "chevron.right")
                .font(.system(size: 13, weight: .medium))
                .foregroundColor(Color(red: 42/255, green: 42/255, blue: 42/255))
        }
        .padding(16)
        .background(.white)
        .overlay(RoundedRectangle(cornerRadius: 16).stroke(Color(red: 237/255, green: 237/255, blue: 237/255), lineWidth: 1))
        .cornerRadius(16)
    }

    private var paymentSummary: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Payment Summary")
                .font(.custom("Sora", size: 16).weight(.semibold))
                .foregroundColor(textDark)

            VStack(spacing: 8) {
                HStack {
                    Text("Price")
                        .font(.custom("Sora", size: 14))
                        .foregroundColor(Color(red: 49/255, green: 49/255, blue: 49/255))
                    Spacer()
                    Text(String(format: "$ %.2f", totalPrice))
                        .font(.custom("Sora", size: 14).weight(.semibold))
                        .foregroundColor(textDark)
                }
                HStack {
                    Text("Delivery Fee")
                        .font(.custom("Sora", size: 14))
                        .foregroundColor(Color(red: 49/255, green: 49/255, blue: 49/255))
                    Spacer()
                    HStack(spacing: 8) {
                        Text(String(format: "$ %.1f", originalDeliveryFee))
                            .font(.custom("Sora", size: 14))
                            .foregroundColor(Color(red: 42/255, green: 42/255, blue: 42/255))
                            .strikethrough()
                        Text(String(format: "$ %.1f", deliveryFee))
                            .font(.custom("Sora", size: 14).weight(.semibold))
                            .foregroundColor(textDark)
                    }
                }
            }
        }
    }

    private var bottomBar: some View {
        VStack(spacing: 8) {
            HStack {
                Image(systemName: "wallet.pass")
                    .foregroundColor(brand)
                VStack(alignment: .leading, spacing: 4) {
                    Text("Cash/Wallet")
                        .font(.custom("Sora", size: 14).weight(.semibold))
                        .foregroundColor(textDark)
                    Text(String(format: "$ %.2f", totalPrice + deliveryFee))
                        .font(.custom("Sora", size: 12).weight(.semibold))
                        .foregroundColor(brand)
                }
                Spacer()
                Image(systemName: "chevron.down")
                    .foregroundColor(Color(red: 42/255, green: 42/255, blue: 42/255))
            }
            .padding(.horizontal, 24)
            .padding(.top, 16)

            NavigationLink(destination: DeliveryView()) {
                Text("Order")
                    .font(.custom("Sora", size: 16).weight(.semibold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .frame(height: 56)
                    .background(brand)
                    .cornerRadius(16)
            }
            .padding(.horizontal, 24)
            .padding(.bottom, 30)
        }
        .background(.white)
        .cornerRadius(16, corners: [.topLeft, .topRight])
    }
}

#Preview {
    NavigationStack {
        OrderView(item: CoffeeItem(
            name: "Caffe Mocha", subtitle: "Deep Foam", price: 4.53,
            imageURL: "https://api.builder.io/api/v1/image/assets/TEMP/ed805f29a26c1bceacba4f2cf6857d0ba2f10ba2?width=280"
        ))
    }
}
