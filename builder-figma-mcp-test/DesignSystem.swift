import SwiftUI

enum AppColor {
    static let brown = Color(red: 0xC6/255, green: 0x7C/255, blue: 0x4E/255)
    static let brownLight = Color(red: 0xF9/255, green: 0xF2/255, blue: 0xED/255)
    static let surfaceLight = Color(red: 0xF9/255, green: 0xF9/255, blue: 0xF9/255)
    static let surfaceLightActive = Color(red: 0xE3/255, green: 0xE3/255, blue: 0xE3/255)
    static let surfaceWhiteActive = Color(red: 0xED/255, green: 0xED/255, blue: 0xED/255)
    static let greyDark = Color(red: 0x05/255, green: 0x05/255, blue: 0x05/255)
    static let greyActive = Color(red: 0x24/255, green: 0x24/255, blue: 0x24/255)
    static let greyHover = Color(red: 0x2A/255, green: 0x2A/255, blue: 0x2A/255)
    static let greyNormal = Color(red: 0x31/255, green: 0x31/255, blue: 0x31/255)
    static let greyLight = Color(red: 0x90/255, green: 0x90/255, blue: 0x90/255)
    static let greyLighter = Color(red: 0xA2/255, green: 0xA2/255, blue: 0xA2/255)
    static let surfaceNormal = Color(red: 0xD8/255, green: 0xD8/255, blue: 0xD8/255)
    static let promoRed = Color(red: 0xED/255, green: 0x51/255, blue: 0x51/255)
    static let progressGreen = Color(red: 0x36/255, green: 0xC0/255, blue: 0x7E/255)
    static let topGradientStart = Color(red: 0x11/255, green: 0x11/255, blue: 0x11/255)
    static let topGradientEnd = Color(red: 0x31/255, green: 0x31/255, blue: 0x31/255)
    static let searchField = Color(red: 0x2A/255, green: 0x2A/255, blue: 0x2A/255)
}

enum AppFont {
    static func semibold(_ size: CGFloat) -> Font { .system(size: size, weight: .semibold) }
    static func regular(_ size: CGFloat) -> Font { .system(size: size, weight: .regular) }
    static func light(_ size: CGFloat) -> Font { .system(size: size, weight: .light) }
}
