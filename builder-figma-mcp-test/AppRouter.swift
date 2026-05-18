import SwiftUI

enum AppRoute: Hashable {
    case detail(product: Product)
    case order(product: Product)
    case delivery
}

struct Product: Hashable {
    let name: String
    let subtitle: String
    let price: Double
    let imageName: String
    let rating: Double
}

extension Product {
    static let sample = Product(
        name: "Caffe Mocha",
        subtitle: "Deep Foam",
        price: 4.53,
        imageName: "CoffeeMocha",
        rating: 4.8
    )

    static let catalog: [Product] = [
        Product(name: "Caffe Mocha", subtitle: "Deep Foam", price: 4.53, imageName: "CoffeeMocha", rating: 4.8),
        Product(name: "Flat White", subtitle: "Espresso", price: 3.53, imageName: "FlatWhite", rating: 4.8),
        Product(name: "Caffe Panna", subtitle: "Ice/Hot", price: 5.53, imageName: "CaffePanna", rating: 4.8),
        Product(name: "Mocha Fusi", subtitle: "Ice/Hot", price: 7.53, imageName: "MochaFusi", rating: 4.8)
    ]
}
