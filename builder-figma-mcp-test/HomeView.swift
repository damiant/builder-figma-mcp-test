import SwiftUI

struct HomeView: View {
    @Binding var path: [AppRoute]
    @State private var selectedCategory: String = "All Coffee"
    @State private var searchText: String = ""

    private let categories = ["All Coffee", "Machiato", "Latte", "Americano"]
    private let products = Product.catalog

    private let columns = [
        GridItem(.flexible(), spacing: 15),
        GridItem(.flexible(), spacing: 15)
    ]

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 0) {
                topHeader
                    .padding(.bottom, 16)

                categoryChips
                    .padding(.horizontal, 24)
                    .padding(.top, 16)
                    .padding(.bottom, 16)

                LazyVGrid(columns: columns, spacing: 15) {
                    ForEach(products, id: \.self) { product in
                        Button {
                            path.append(.detail(product: product))
                        } label: {
                            ProductCard(product: product) {
                                path.append(.order(product: product))
                            }
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.horizontal, 24)
                .padding(.bottom, 24)
            }
        }
        .background(AppColor.surfaceLight)
        .ignoresSafeArea(edges: .top)
    }

    private var topHeader: some View {
        ZStack(alignment: .top) {
            LinearGradient(
                colors: [AppColor.topGradientStart, AppColor.topGradientEnd],
                startPoint: .topTrailing,
                endPoint: .bottomLeading
            )
            .frame(height: 280)
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)

            VStack(spacing: 0) {
                VStack(alignment: .leading, spacing: 24) {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Location")
                            .font(AppFont.regular(12))
                            .foregroundStyle(AppColor.greyLighter)
                            .tracking(0.12)

                        HStack(spacing: 4) {
                            Text("Bilzen, Tanjungbalai")
                                .font(AppFont.semibold(14))
                                .foregroundStyle(AppColor.surfaceNormal)
                            Image(systemName: "chevron.down")
                                .font(.system(size: 10, weight: .bold))
                                .foregroundStyle(AppColor.surfaceNormal)
                        }
                    }

                    HStack(spacing: 16) {
                        HStack(spacing: 8) {
                            Image(systemName: "magnifyingglass")
                                .font(.system(size: 18, weight: .medium))
                                .foregroundStyle(.white)
                            TextField("", text: $searchText, prompt: Text("Search coffee").foregroundStyle(AppColor.greyLighter))
                                .font(AppFont.regular(14))
                                .foregroundStyle(.white)
                        }
                        .padding(16)
                        .background(AppColor.searchField)
                        .clipShape(RoundedRectangle(cornerRadius: 12))

                        Button {} label: {
                            Image(systemName: "slider.horizontal.3")
                                .font(.system(size: 18, weight: .semibold))
                                .foregroundStyle(.white)
                                .frame(width: 20, height: 20)
                                .padding(16)
                                .background(AppColor.brown)
                                .clipShape(RoundedRectangle(cornerRadius: 12))
                        }
                    }
                }
                .padding(.horizontal, 24)
                .padding(.top, 60)
                .frame(maxWidth: .infinity, alignment: .leading)

                Spacer().frame(height: 27)

                promoBanner
                    .padding(.horizontal, 24)
            }
        }
        .frame(height: 351)
    }

    private var promoBanner: some View {
        ZStack(alignment: .topLeading) {
            Image("PromoBanner")
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(height: 140)
                .clipShape(RoundedRectangle(cornerRadius: 16))

            VStack(alignment: .leading, spacing: 8) {
                Text("Promo")
                    .font(AppFont.semibold(14))
                    .foregroundStyle(.white)
                    .padding(.horizontal, 6)
                    .padding(.vertical, 4)
                    .background(AppColor.promoRed)
                    .clipShape(RoundedRectangle(cornerRadius: 8))

                Text("Buy one get\none FREE")
                    .font(AppFont.semibold(32))
                    .foregroundStyle(.white)
                    .shadow(color: .black.opacity(0.5), radius: 4, x: 0, y: 2)
            }
            .padding(13)
        }
        .frame(height: 140)
    }

    private var categoryChips: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 16) {
                ForEach(categories, id: \.self) { category in
                    let isSelected = selectedCategory == category
                    Button {
                        selectedCategory = category
                    } label: {
                        Text(category)
                            .font(isSelected ? AppFont.semibold(14) : AppFont.regular(14))
                            .foregroundStyle(isSelected ? .white : AppColor.greyNormal)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 4)
                            .background(isSelected ? AppColor.brown : AppColor.surfaceWhiteActive.opacity(0.35))
                            .clipShape(RoundedRectangle(cornerRadius: 6))
                    }
                }
            }
        }
    }
}

private struct ProductCard: View {
    let product: Product
    let onAdd: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            ZStack(alignment: .topTrailing) {
                Image(product.imageName)
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(height: 128)
                    .frame(maxWidth: .infinity)
                    .clipShape(RoundedRectangle(cornerRadius: 12))

                HStack(spacing: 4) {
                    Image(systemName: "star.fill")
                        .font(.system(size: 9))
                        .foregroundStyle(.yellow)
                    Text(String(format: "%.1f", product.rating))
                        .font(AppFont.semibold(8))
                        .foregroundStyle(.white)
                }
                .padding(8)
                .background(
                    LinearGradient(
                        colors: [Color.black.opacity(0.3), AppColor.greyNormal.opacity(0.3)],
                        startPoint: .topTrailing,
                        endPoint: .bottomLeading
                    )
                )
                .clipShape(RatingCornerShape())
            }

            VStack(alignment: .leading, spacing: 4) {
                Text(product.name)
                    .font(AppFont.semibold(16))
                    .foregroundStyle(AppColor.greyActive)
                Text(product.subtitle)
                    .font(AppFont.regular(12))
                    .foregroundStyle(AppColor.greyLighter)
            }

            HStack {
                Text(String(format: "$ %.2f", product.price))
                    .font(AppFont.semibold(18))
                    .foregroundStyle(AppColor.greyDark)
                Spacer()
                Button {
                    onAdd()
                } label: {
                    Image(systemName: "plus")
                        .font(.system(size: 14, weight: .bold))
                        .foregroundStyle(.white)
                        .frame(width: 16, height: 16)
                        .padding(8)
                        .background(AppColor.brown)
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                }
            }
        }
        .padding(8)
        .padding(.bottom, 4)
        .background(.white)
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
}

private struct RatingCornerShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        let r: CGFloat = 12
        path.move(to: CGPoint(x: 0, y: 0))
        path.addLine(to: CGPoint(x: rect.maxX - r, y: 0))
        path.addQuadCurve(to: CGPoint(x: rect.maxX, y: r), control: CGPoint(x: rect.maxX, y: 0))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))
        path.addLine(to: CGPoint(x: 0, y: rect.maxY))
        path.addQuadCurve(to: CGPoint(x: 0, y: 0), control: CGPoint(x: 0, y: rect.maxY))
        return path
    }
}

#Preview {
    HomeView(path: .constant([]))
}
