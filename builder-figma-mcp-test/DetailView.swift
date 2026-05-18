import SwiftUI

struct DetailView: View {
    @Binding var path: [AppRoute]
    let product: Product

    @State private var selectedSize: Size = .medium
    @State private var isFavorited: Bool = false

    enum Size: String, CaseIterable {
        case small = "S"
        case medium = "M"
        case large = "L"
    }

    var body: some View {
        VStack(spacing: 0) {
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 0) {
                    header
                        .padding(.horizontal, 24)
                        .padding(.top, 8)
                        .padding(.bottom, 24)

                    Image(product.imageName)
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                        .frame(height: 202)
                        .frame(maxWidth: .infinity)
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                        .padding(.horizontal, 24)

                    productInfo
                        .padding(.horizontal, 24)
                        .padding(.top, 16)

                    Divider()
                        .padding(.horizontal, 24)
                        .padding(.top, 16)

                    descriptionSection
                        .padding(.horizontal, 24)
                        .padding(.top, 16)

                    sizeSection
                        .padding(.horizontal, 24)
                        .padding(.top, 24)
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
            Text("Detail")
                .font(AppFont.semibold(16))
                .foregroundStyle(AppColor.greyActive)
            Spacer()
            Button {
                isFavorited.toggle()
            } label: {
                Image(systemName: isFavorited ? "heart.fill" : "heart")
                    .font(.system(size: 20, weight: .regular))
                    .foregroundStyle(isFavorited ? AppColor.brown : AppColor.greyActive)
                    .frame(width: 24, height: 24)
                    .padding(10)
            }
        }
    }

    private var productInfo: some View {
        HStack(alignment: .center) {
            VStack(alignment: .leading, spacing: 16) {
                VStack(alignment: .leading, spacing: 4) {
                    Text(product.name)
                        .font(AppFont.semibold(20))
                        .foregroundStyle(AppColor.greyActive)
                    Text("Ice/Hot")
                        .font(AppFont.regular(12))
                        .foregroundStyle(AppColor.greyLighter)
                }

                HStack(spacing: 4) {
                    Image(systemName: "star.fill")
                        .font(.system(size: 16))
                        .foregroundStyle(.yellow)
                    Text(String(format: "%.1f", product.rating))
                        .font(AppFont.semibold(16))
                        .foregroundStyle(AppColor.greyHover)
                    Text("(230)")
                        .font(AppFont.regular(12))
                        .foregroundStyle(AppColor.greyLighter)
                }
            }

            Spacer()

            HStack(spacing: 12) {
                superiorityBadge(system: "bicycle")
                superiorityBadge(system: "leaf.fill")
                superiorityBadge(system: "drop.fill")
            }
        }
    }

    private func superiorityBadge(system: String) -> some View {
        Image(systemName: system)
            .font(.system(size: 16, weight: .regular))
            .foregroundStyle(AppColor.brown)
            .frame(width: 24, height: 24)
            .padding(10)
            .background(AppColor.surfaceWhiteActive.opacity(0.35))
            .clipShape(RoundedRectangle(cornerRadius: 12))
    }

    private var descriptionSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Description")
                .font(AppFont.semibold(16))
                .foregroundStyle(AppColor.greyActive)

            (Text("A cappuccino is an approximately 150 ml (5 oz) beverage, with 25 ml of espresso coffee and 85ml of fresh milk the fo.. ")
                .font(AppFont.light(14))
                .foregroundStyle(AppColor.greyLighter)
            + Text("Read More")
                .font(AppFont.semibold(14))
                .foregroundStyle(AppColor.brown))
            .lineSpacing(6)
        }
    }

    private var sizeSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Size")
                .font(AppFont.semibold(16))
                .foregroundStyle(AppColor.greyActive)

            HStack(spacing: 16) {
                ForEach(Size.allCases, id: \.self) { size in
                    let isSelected = selectedSize == size
                    Button {
                        selectedSize = size
                    } label: {
                        Text(size.rawValue)
                            .font(AppFont.regular(14))
                            .foregroundStyle(isSelected ? AppColor.brown : AppColor.greyActive)
                            .frame(maxWidth: .infinity, minHeight: 41)
                            .background(isSelected ? AppColor.brownLight : .white)
                            .overlay(
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(isSelected ? AppColor.brown : AppColor.surfaceLightActive, lineWidth: 1)
                            )
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                    }
                }
            }
        }
    }

    private var bottomBar: some View {
        HStack(spacing: 34) {
            VStack(alignment: .leading, spacing: 4) {
                Text("Price")
                    .font(AppFont.regular(14))
                    .foregroundStyle(AppColor.greyLight)
                Text(String(format: "$ %.2f", product.price))
                    .font(AppFont.semibold(18))
                    .foregroundStyle(AppColor.brown)
            }

            Button {
                path.append(.order(product: product))
            } label: {
                Text("Buy Now")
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
    DetailView(path: .constant([]), product: .sample)
}
