import SwiftUI

struct DetailItemView: View {
    let item: CoffeeItem

    @State private var selectedSize: String = "M"
    @State private var isFavorite = false

    private let brand = Color(red: 198/255, green: 124/255, blue: 78/255)
    private let brandLight = Color(red: 249/255, green: 242/255, blue: 237/255)
    private let sizes = ["S", "M", "L"]

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: 0) {
                AsyncImage(url: URL(string: "https://api.builder.io/api/v1/image/assets/TEMP/3e477c61a340b0c242ad2d256372a006d0703471?width=654")) { phase in
                    if let img = phase.image {
                        img.resizable().scaledToFill()
                    } else {
                        Color(red: 220/255, green: 200/255, blue: 180/255)
                    }
                }
                .frame(maxWidth: .infinity)
                .frame(height: 202)
                .clipShape(RoundedRectangle(cornerRadius: 16))
                .padding(.horizontal, 24)
                .padding(.top, 16)

                VStack(alignment: .leading, spacing: 0) {
                    HStack(alignment: .top) {
                        VStack(alignment: .leading, spacing: 4) {
                            Text(item.name)
                                .font(.custom("Sora", size: 20).weight(.semibold))
                                .foregroundColor(Color(red: 36/255, green: 36/255, blue: 36/255))
                            Text("Ice/Hot")
                                .font(.custom("Sora", size: 12))
                                .foregroundColor(Color(red: 162/255, green: 162/255, blue: 162/255))
                        }
                        Spacer()
                        HStack(spacing: 12) {
                            featureIcon(systemName: "bicycle")
                            featureIcon(systemName: "leaf.fill")
                            featureIcon(systemName: "cup.and.saucer.fill")
                        }
                    }
                    .padding(.horizontal, 24)
                    .padding(.top, 24)

                    Divider()
                        .padding(.horizontal, 24)
                        .padding(.top, 20)

                    HStack(spacing: 4) {
                        Image(systemName: "star.fill")
                            .foregroundColor(Color(red: 251/255, green: 190/255, blue: 33/255))
                            .font(.system(size: 16))
                        Text("4.8")
                            .font(.custom("Sora", size: 16).weight(.semibold))
                            .foregroundColor(Color(red: 42/255, green: 42/255, blue: 42/255))
                        Text("(230)")
                            .font(.custom("Sora", size: 12))
                            .foregroundColor(Color(red: 162/255, green: 162/255, blue: 162/255))
                    }
                    .padding(.horizontal, 24)
                    .padding(.top, 20)

                    Divider()
                        .padding(.horizontal, 24)
                        .padding(.top, 16)

                    VStack(alignment: .leading, spacing: 8) {
                        Text("Description")
                            .font(.custom("Sora", size: 16).weight(.semibold))
                            .foregroundColor(Color(red: 36/255, green: 36/255, blue: 36/255))

                        HStack(spacing: 0) {
                            Text("A cappuccino is an approximately 150 ml (5 oz) beverage, with 25 ml of espresso coffee and 85ml of fresh milk the fo.. ")
                                .font(.custom("Sora", size: 14).weight(.light))
                                .foregroundColor(Color(red: 162/255, green: 162/255, blue: 162/255))
                            + Text("Read More")
                                .font(.custom("Sora", size: 14).weight(.semibold))
                                .foregroundColor(brand)
                        }
                    }
                    .padding(.horizontal, 24)
                    .padding(.top, 24)

                    VStack(alignment: .leading, spacing: 16) {
                        Text("Size")
                            .font(.custom("Sora", size: 16).weight(.semibold))
                            .foregroundColor(Color(red: 36/255, green: 36/255, blue: 36/255))

                        HStack(spacing: 16) {
                            ForEach(sizes, id: \.self) { size in
                                Button(action: { selectedSize = size }) {
                                    Text(size)
                                        .font(.custom("Sora", size: 14))
                                        .foregroundColor(selectedSize == size ? brand : Color(red: 36/255, green: 36/255, blue: 36/255))
                                        .frame(width: 96, height: 41)
                                        .background(selectedSize == size ? brandLight : .white)
                                        .overlay(
                                            RoundedRectangle(cornerRadius: 12)
                                                .stroke(selectedSize == size ? brand : Color(red: 227/255, green: 227/255, blue: 227/255), lineWidth: 1)
                                        )
                                        .cornerRadius(12)
                                }
                            }
                        }
                    }
                    .padding(.horizontal, 24)
                    .padding(.top, 24)
                    .padding(.bottom, 120)
                }
            }
        }
        .background(Color(red: 249/255, green: 249/255, blue: 249/255))
        .navigationTitle("Detail")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button(action: { isFavorite.toggle() }) {
                    Image(systemName: isFavorite ? "heart.fill" : "heart")
                        .foregroundColor(isFavorite ? brand : Color(red: 36/255, green: 36/255, blue: 36/255))
                }
            }
        }
        .overlay(alignment: .bottom) {
            bottomBar
        }
    }

    private func featureIcon(systemName: String) -> some View {
        Image(systemName: systemName)
            .font(.system(size: 14))
            .foregroundColor(brand)
            .frame(width: 44, height: 44)
            .background(Color(red: 237/255, green: 237/255, blue: 237/255).opacity(0.35))
            .cornerRadius(12)
    }

    private var bottomBar: some View {
        HStack(spacing: 34) {
            VStack(alignment: .leading, spacing: 4) {
                Text("Price")
                    .font(.custom("Sora", size: 14))
                    .foregroundColor(Color(red: 144/255, green: 144/255, blue: 144/255))
                Text(String(format: "$ %.2f", item.price))
                    .font(.custom("Sora", size: 18).weight(.semibold))
                    .foregroundColor(brand)
            }

            NavigationLink(destination: OrderView(item: item)) {
                Text("Buy Now")
                    .font(.custom("Sora", size: 16).weight(.semibold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .frame(height: 56)
                    .background(brand)
                    .cornerRadius(16)
            }
        }
        .padding(.horizontal, 24)
        .padding(.vertical, 16)
        .padding(.bottom, 20)
        .background(.white)
        .cornerRadius(16, corners: [.topLeft, .topRight])
    }
}

extension View {
    func cornerRadius(_ radius: CGFloat, corners: UIRectCorner) -> some View {
        clipShape(RoundedCorner(radius: radius, corners: corners))
    }
}

struct RoundedCorner: Shape {
    var radius: CGFloat
    var corners: UIRectCorner

    func path(in rect: CGRect) -> Path {
        let path = UIBezierPath(roundedRect: rect, byRoundingCorners: corners,
                                cornerRadii: CGSize(width: radius, height: radius))
        return Path(path.cgPath)
    }
}

#Preview {
    NavigationStack {
        DetailItemView(item: CoffeeItem(
            name: "Caffe Mocha", subtitle: "Deep Foam", price: 4.53,
            imageURL: "https://api.builder.io/api/v1/image/assets/TEMP/ed805f29a26c1bceacba4f2cf6857d0ba2f10ba2?width=280"
        ))
    }
}
