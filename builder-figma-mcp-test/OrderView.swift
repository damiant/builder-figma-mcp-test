import SwiftUI

struct OrderView: View {
    @Binding var path: [AppRoute]
    let product: Product

    @State private var deliveryMode: DeliveryMode = .deliver
    @State private var quantity: Int = 1

    enum DeliveryMode { case deliver, pickup }

    private var subtotal: Double { product.price * Double(quantity) }
    private var deliveryFee: Double { 1.0 }
    private var total: Double { subtotal + deliveryFee }

    var body: some View {
        VStack(spacing: 0) {
            ScrollView(showsIndicators: false) {
                VStack(spacing: 0) {
                    header
                        .padding(.horizontal, 24)
                        .padding(.top, 8)
                        .padding(.bottom, 24)

                    deliveryToggle
                        .padding(.horizontal, 24)
                        .padding(.bottom, 24)

                    addressSection
                        .padding(.horizontal, 24)
                        .padding(.bottom, 16)

                    Divider()
                        .padding(.horizontal, 24)
                        .padding(.bottom, 16)

                    cartItem
                        .padding(.horizontal, 24)
                        .padding(.bottom, 16)

                    Rectangle()
                        .fill(AppColor.brownLight)
                        .frame(height: 4)
                        .padding(.bottom, 24)

                    discountRow
                        .padding(.horizontal, 24)
                        .padding(.bottom, 24)

                    paymentSummary
                        .padding(.horizontal, 24)
                        .padding(.bottom, 24)
                }
            }
            .background(AppColor.surfaceLight)

            bottomBar
        }
        .navigationBarBackButtonHidden(true)
        .background(AppColor.surfaceLight)
        .ignoresSafeArea(edges: .bottom)
    }

    private var header: some View {
        HStack {
            Button {
                path.removeLast()
            } label: {
                Image(systemName: "chevron.left")
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundStyle(AppColor.greyActive)
                    .frame(width: 24, height: 24)
                    .padding(10)
            }
            Spacer()
            Text("Order")
                .font(AppFont.semibold(16))
                .foregroundStyle(AppColor.greyActive)
            Spacer()
            Color.clear.frame(width: 44, height: 44)
        }
    }

    private var deliveryToggle: some View {
        HStack(spacing: 0) {
            ForEach([DeliveryMode.deliver, DeliveryMode.pickup], id: \.self) { mode in
                let isSelected = deliveryMode == mode
                Button {
                    deliveryMode = mode
                } label: {
                    Text(mode == .deliver ? "Deliver" : "Pick Up")
                        .font(isSelected ? AppFont.semibold(16) : AppFont.regular(16))
                        .foregroundStyle(isSelected ? .white : AppColor.greyActive)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 8)
                        .background(isSelected ? AppColor.brown : Color.clear)
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                }
            }
        }
        .padding(4)
        .background(AppColor.surfaceWhiteActive)
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }

    private var addressSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Delivery Address")
                .font(AppFont.semibold(16))
                .foregroundStyle(AppColor.greyActive)

            VStack(alignment: .leading, spacing: 4) {
                Text("Jl. Kpg Sutoyo")
                    .font(AppFont.semibold(14))
                    .foregroundStyle(AppColor.greyNormal)
                Text("Kpg. Sutoyo No. 620, Bilzen, Tanjungbalai.")
                    .font(AppFont.regular(12))
                    .foregroundStyle(AppColor.greyLighter)
            }

            HStack(spacing: 8) {
                pill(systemImage: "square.and.pencil", label: "Edit Address")
                pill(systemImage: "doc.text", label: "Add Note")
                Spacer()
            }
        }
    }

    private func pill(systemImage: String, label: String) -> some View {
        HStack(spacing: 4) {
            Image(systemName: systemImage)
                .font(.system(size: 10, weight: .regular))
                .foregroundStyle(AppColor.greyNormal)
            Text(label)
                .font(AppFont.regular(12))
                .foregroundStyle(AppColor.greyNormal)
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 6)
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(AppColor.greyLighter, lineWidth: 1)
        )
        .background(.white)
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }

    private var cartItem: some View {
        HStack(spacing: 16) {
            Image(product.imageName)
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(width: 54, height: 54)
                .clipShape(RoundedRectangle(cornerRadius: 8))

            VStack(alignment: .leading, spacing: 4) {
                Text(product.name)
                    .font(AppFont.semibold(16))
                    .foregroundStyle(AppColor.greyActive)
                Text(product.subtitle)
                    .font(AppFont.regular(12))
                    .foregroundStyle(AppColor.greyLighter)
            }

            Spacer()

            HStack(spacing: 18) {
                Button {
                    if quantity > 1 { quantity -= 1 }
                } label: {
                    Image(systemName: "minus.circle")
                        .font(.system(size: 22, weight: .regular))
                        .foregroundStyle(AppColor.greyHover)
                        .padding(4)
                        .background(.white)
                        .overlay(Circle().stroke(AppColor.brownLight, lineWidth: 1))
                        .clipShape(Circle())
                }
                Text("\(quantity)")
                    .font(AppFont.semibold(14))
                    .foregroundStyle(AppColor.greyHover)
                Button {
                    quantity += 1
                } label: {
                    Image(systemName: "plus.circle")
                        .font(.system(size: 22, weight: .regular))
                        .foregroundStyle(AppColor.greyHover)
                        .padding(4)
                        .background(.white)
                        .overlay(Circle().stroke(AppColor.brownLight, lineWidth: 1))
                        .clipShape(Circle())
                }
            }
        }
    }

    private var discountRow: some View {
        HStack(spacing: 16) {
            Image(systemName: "ticket")
                .font(.system(size: 18))
                .foregroundStyle(AppColor.brown)
            Text("1 Discount is Applies")
                .font(AppFont.semibold(14))
                .foregroundStyle(AppColor.greyNormal)
            Spacer()
            Image(systemName: "chevron.right")
                .font(.system(size: 14, weight: .semibold))
                .foregroundStyle(AppColor.greyNormal)
        }
        .padding(16)
        .background(.white)
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(AppColor.surfaceWhiteActive, lineWidth: 1)
        )
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }

    private var paymentSummary: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Payment Summary")
                .font(AppFont.semibold(16))
                .foregroundStyle(AppColor.greyActive)

            VStack(spacing: 8) {
                HStack {
                    Text("Price")
                        .font(AppFont.regular(14))
                        .foregroundStyle(AppColor.greyNormal)
                    Spacer()
                    Text(String(format: "$ %.2f", subtotal))
                        .font(AppFont.semibold(14))
                        .foregroundStyle(AppColor.greyActive)
                }
                HStack {
                    Text("Delivery Fee")
                        .font(AppFont.regular(14))
                        .foregroundStyle(AppColor.greyNormal)
                    Spacer()
                    HStack(spacing: 8) {
                        Text("$ 2.0")
                            .font(AppFont.regular(14))
                            .foregroundStyle(AppColor.greyHover)
                            .strikethrough()
                        Text(String(format: "$ %.1f", deliveryFee))
                            .font(AppFont.semibold(14))
                            .foregroundStyle(AppColor.greyActive)
                    }
                }
            }
        }
    }

    private var bottomBar: some View {
        VStack(spacing: 16) {
            HStack {
                HStack(spacing: 16) {
                    Image(systemName: "wallet.pass")
                        .font(.system(size: 18))
                        .foregroundStyle(AppColor.brown)
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Cash/Wallet")
                            .font(AppFont.semibold(14))
                            .foregroundStyle(AppColor.greyActive)
                        Text(String(format: "$ %.2f", total))
                            .font(AppFont.semibold(12))
                            .foregroundStyle(AppColor.brown)
                    }
                }
                Spacer()
                Image(systemName: "chevron.down")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundStyle(AppColor.greyActive)
            }

            Button {
                path.append(.delivery)
            } label: {
                Text("Order")
                    .font(AppFont.semibold(16))
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .background(AppColor.brown)
                    .clipShape(RoundedRectangle(cornerRadius: 16))
            }
        }
        .padding(.horizontal, 24)
        .padding(.top, 16)
        .padding(.bottom, 46)
        .background(
            UnevenRoundedRectangle(
                topLeadingRadius: 16,
                bottomLeadingRadius: 0,
                bottomTrailingRadius: 0,
                topTrailingRadius: 16
            )
            .fill(.white)
            .shadow(color: .black.opacity(0.05), radius: 8, x: 0, y: -4)
        )
    }
}

#Preview {
    OrderView(path: .constant([]), product: .sample)
}
