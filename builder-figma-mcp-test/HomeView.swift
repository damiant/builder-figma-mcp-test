import SwiftUI

struct CoffeeItem: Identifiable {
    let id = UUID()
    let name: String
    let subtitle: String
    let price: Double
    let imageURL: String
}

private let allCoffeeItems: [CoffeeItem] = [
    CoffeeItem(name: "Caffe Mocha", subtitle: "Deep Foam", price: 4.53,
               imageURL: "https://api.builder.io/api/v1/image/assets/TEMP/ed805f29a26c1bceacba4f2cf6857d0ba2f10ba2?width=280"),
    CoffeeItem(name: "Flat White", subtitle: "Espresso", price: 3.53,
               imageURL: "https://api.builder.io/api/v1/image/assets/TEMP/ef5afd85ef1854be5614dc6749226fb1a402d992?width=280"),
    CoffeeItem(name: "Caffe Panna", subtitle: "Ice/Hot", price: 5.53,
               imageURL: "https://api.builder.io/api/v1/image/assets/TEMP/da2f2f90d0812e58037a7ca862f241a04f2e51fb?width=280"),
    CoffeeItem(name: "Mocha Fusi", subtitle: "Ice/Hot", price: 7.53,
               imageURL: "https://api.builder.io/api/v1/image/assets/TEMP/9aca56d2e807b4ec0806c77cd43c1324404f39d2?width=280"),
]

struct HomeView: View {
    @State private var selectedCategory = "All Coffee"
    @State private var searchText = ""

    private let categories = ["All Coffee", "Machiato", "Latte", "Americano"]
    private let brand = Color(red: 198/255, green: 124/255, blue: 78/255)
    private let darkSurface = Color(red: 42/255, green: 42/255, blue: 42/255)

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 0) {
                headerSection
                contentSection
            }
        }
        .ignoresSafeArea(edges: .top)
        .navigationBarHidden(true)
        .background(Color(red: 249/255, green: 249/255, blue: 249/255))
    }

    private var headerSection: some View {
        ZStack(alignment: .top) {
            LinearGradient(
                colors: [Color(red: 17/255, green: 17/255, blue: 17/255),
                         Color(red: 49/255, green: 49/255, blue: 49/255)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .frame(height: 300)

            VStack(spacing: 16) {
                Spacer().frame(height: 60)

                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Location")
                            .font(.custom("Sora", size: 12))
                            .foregroundColor(Color(red: 162/255, green: 162/255, blue: 162/255))
                            .tracking(0.12)
                        HStack(spacing: 4) {
                            Text("Bilzen, Tanjungbalai")
                                .font(.custom("Sora", size: 14).weight(.semibold))
                                .foregroundColor(Color(red: 216/255, green: 216/255, blue: 216/255))
                            Image(systemName: "chevron.down")
                                .font(.system(size: 10, weight: .semibold))
                                .foregroundColor(Color(red: 216/255, green: 216/255, blue: 216/255))
                        }
                    }
                    Spacer()
                }
                .padding(.horizontal, 24)

                HStack(spacing: 16) {
                    HStack(spacing: 8) {
                        Image(systemName: "magnifyingglass")
                            .foregroundColor(Color(red: 162/255, green: 162/255, blue: 162/255))
                        Text("Search coffee")
                            .font(.custom("Sora", size: 14))
                            .foregroundColor(Color(red: 162/255, green: 162/255, blue: 162/255))
                        Spacer()
                    }
                    .padding(16)
                    .background(darkSurface)
                    .cornerRadius(12)

                    Button(action: {}) {
                        Image(systemName: "slider.horizontal.3")
                            .foregroundColor(.white)
                            .frame(width: 52, height: 52)
                            .background(brand)
                            .cornerRadius(12)
                    }
                }
                .padding(.horizontal, 24)

                promoBanner
                    .padding(.horizontal, 24)
            }
        }
    }

    private var promoBanner: some View {
        ZStack(alignment: .bottomLeading) {
            AsyncImage(url: URL(string: "https://api.builder.io/api/v1/image/assets/TEMP/5e62b9a9ceb3eeebf1788dac4393b10691cffdbe?width=654")) { phase in
                if let img = phase.image {
                    img.resizable().scaledToFill()
                } else {
                    Color(red: 198/255, green: 124/255, blue: 78/255)
                }
            }
            .frame(height: 140)
            .clipShape(RoundedRectangle(cornerRadius: 16))

            VStack(alignment: .leading, spacing: 8) {
                Text("Promo")
                    .font(.custom("Sora", size: 14).weight(.semibold))
                    .foregroundColor(.white)
                    .padding(.horizontal, 6)
                    .padding(.vertical, 4)
                    .background(Color.red)
                    .cornerRadius(8)

                Text("Buy one get\none FREE")
                    .font(.custom("Sora", size: 32).weight(.semibold))
                    .foregroundColor(.white)
                    .lineLimit(2)
            }
            .padding(24)
            .padding(.bottom, 13)
        }
    }

    private var contentSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 16) {
                    ForEach(categories, id: \.self) { cat in
                        Button(action: { selectedCategory = cat }) {
                            Text(cat)
                                .font(.custom("Sora", size: 14).weight(selectedCategory == cat ? .semibold : .regular))
                                .foregroundColor(selectedCategory == cat ? .white : Color(red: 49/255, green: 49/255, blue: 49/255))
                                .padding(.horizontal, 8)
                                .padding(.vertical, 4)
                                .background(selectedCategory == cat ? brand : Color(red: 237/255, green: 237/255, blue: 237/255).opacity(0.35))
                                .cornerRadius(6)
                        }
                    }
                }
                .padding(.horizontal, 24)
            }
            .padding(.top, 24)

            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 15) {
                ForEach(allCoffeeItems) { item in
                    NavigationLink(destination: DetailItemView(item: item)) {
                        CoffeeProductCard(item: item)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.horizontal, 24)
            .padding(.bottom, 24)
        }
        .background(Color(red: 249/255, green: 249/255, blue: 249/255))
    }
}

struct CoffeeProductCard: View {
    let item: CoffeeItem
    private let brand = Color(red: 198/255, green: 124/255, blue: 78/255)

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            ZStack(alignment: .topTrailing) {
                AsyncImage(url: URL(string: item.imageURL)) { phase in
                    if let img = phase.image {
                        img.resizable().scaledToFill()
                    } else {
                        Color(red: 220/255, green: 200/255, blue: 180/255)
                    }
                }
                .frame(height: 128)
                .clipShape(RoundedRectangle(cornerRadius: 12))

                HStack(spacing: 4) {
                    Image(systemName: "star.fill")
                        .font(.system(size: 8))
                        .foregroundColor(Color(red: 251/255, green: 190/255, blue: 33/255))
                    Text("4.8")
                        .font(.custom("Sora", size: 8).weight(.semibold))
                        .foregroundColor(.white)
                }
                .padding(.horizontal, 8)
                .padding(.vertical, 8)
                .background(
                    LinearGradient(
                        colors: [Color(red: 17/255, green: 17/255, blue: 17/255).opacity(0.3),
                                 Color(red: 49/255, green: 49/255, blue: 49/255).opacity(0.3)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .clipShape(UnevenRoundedRectangle(topLeadingRadius: 0, bottomLeadingRadius: 24, bottomTrailingRadius: 0, topTrailingRadius: 12))
            }

            VStack(alignment: .leading, spacing: 4) {
                Text(item.name)
                    .font(.custom("Sora", size: 16).weight(.semibold))
                    .foregroundColor(Color(red: 36/255, green: 36/255, blue: 36/255))
                    .lineLimit(1)
                Text(item.subtitle)
                    .font(.custom("Sora", size: 12))
                    .foregroundColor(Color(red: 162/255, green: 162/255, blue: 162/255))
            }

            HStack {
                Text(String(format: "$ %.2f", item.price))
                    .font(.custom("Sora", size: 18).weight(.semibold))
                    .foregroundColor(Color(red: 5/255, green: 5/255, blue: 5/255))
                Spacer()
                Button(action: {}) {
                    Image(systemName: "plus")
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(.white)
                        .frame(width: 32, height: 32)
                        .background(brand)
                        .cornerRadius(8)
                }
            }
        }
        .padding(8)
        .padding(.bottom, 4)
        .background(.white)
        .cornerRadius(16)
    }
}

#Preview {
    NavigationStack {
        HomeView()
    }
}
