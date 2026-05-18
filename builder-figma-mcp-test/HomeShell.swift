import SwiftUI

struct HomeShell: View {
    @Binding var path: [AppRoute]
    @State private var selectedTab: Int = 0

    var body: some View {
        ZStack(alignment: .bottom) {
            Group {
                switch selectedTab {
                case 0: HomeView(path: $path)
                case 1: PlaceholderTab(title: "Favorites", icon: "heart")
                case 2: PlaceholderTab(title: "Cart", icon: "bag")
                default: PlaceholderTab(title: "Notifications", icon: "bell")
                }
            }
            .padding(.bottom, 99)

            tabBar
                .frame(maxWidth: .infinity)
                .background(.white)
                .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
                .shadow(color: .black.opacity(0.04), radius: 8, x: 0, y: -2)
        }
        .ignoresSafeArea(edges: .bottom)
        .background(AppColor.surfaceLight)
    }

    private var tabBar: some View {
        HStack(spacing: 56) {
            tabButton(index: 0, system: "house.fill")
            tabButton(index: 1, system: "heart")
            tabButton(index: 2, system: "bag")
            tabButton(index: 3, system: "bell")
        }
        .padding(.horizontal, 24)
        .padding(.top, 24)
        .padding(.bottom, 32)
    }

    private func tabButton(index: Int, system: String) -> some View {
        let isSelected = selectedTab == index
        return Button {
            selectedTab = index
        } label: {
            VStack(spacing: 6) {
                Image(systemName: system)
                    .font(.system(size: 22, weight: isSelected ? .semibold : .regular))
                    .foregroundStyle(isSelected ? AppColor.brown : AppColor.greyLighter)
                Capsule()
                    .fill(isSelected ? AppColor.brown : .clear)
                    .frame(width: 10, height: 5)
            }
        }
    }
}

private struct PlaceholderTab: View {
    let title: String
    let icon: String

    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: icon)
                .font(.system(size: 56, weight: .light))
                .foregroundStyle(AppColor.greyLighter)
            Text(title)
                .font(AppFont.semibold(20))
                .foregroundStyle(AppColor.greyActive)
            Text("Coming soon")
                .font(AppFont.regular(14))
                .foregroundStyle(AppColor.greyLighter)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(AppColor.surfaceLight)
    }
}
