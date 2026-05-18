import SwiftUI

struct DeliveryView: View {
    @Binding var path: [AppRoute]

    var body: some View {
        VStack(spacing: 0) {
            topControls
                .padding(.horizontal, 24)
                .padding(.top, 8)

            Spacer(minLength: 0)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background {
            Image("MapBackground")
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .clipped()
                .ignoresSafeArea()
        }
        .safeAreaInset(edge: .bottom, spacing: 0) {
            deliveryCard
                .frame(maxWidth: .infinity)
        }
        .navigationBarBackButtonHidden(true)
    }

    private var topControls: some View {
        HStack {
            Button {
                path = []
            } label: {
                Image(systemName: "chevron.left")
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundColor(AppColor.greyActive)
                    .frame(width: 44, height: 44)
                    .background(AppColor.surfaceWhiteActive)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
            }
            Spacer()
            Button {} label: {
                Image(systemName: "location.fill")
                    .font(.system(size: 18, weight: .regular))
                    .foregroundColor(AppColor.greyActive)
                    .frame(width: 44, height: 44)
                    .background(AppColor.surfaceWhiteActive)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
            }
        }
        .frame(maxWidth: .infinity)
    }

    private var deliveryCard: some View {
        VStack(spacing: 0) {
            Capsule()
                .fill(AppColor.surfaceLightActive)
                .frame(width: 45, height: 5)
                .padding(.top, 16)
                .padding(.bottom, 20)

            VStack(spacing: 2) {
                Text("10 minutes left")
                    .font(AppFont.semibold(16))
                    .foregroundStyle(AppColor.greyActive)
                (Text("Delivery to ")
                    .font(AppFont.regular(12))
                    .foregroundStyle(AppColor.greyLighter)
                + Text("Jl. Kpg Sutoyo")
                    .font(AppFont.semibold(12))
                    .foregroundStyle(AppColor.greyHover))
            }
            .padding(.bottom, 16)

            progressBar
                .padding(.horizontal, 30)
                .padding(.bottom, 20)

            statusCard
                .padding(.horizontal, 24)
                .padding(.bottom, 20)

            driverRow
                .padding(.horizontal, 24)
                .padding(.bottom, 20)
        }
        .frame(maxWidth: .infinity)
        .background(
            UnevenRoundedRectangle(
                topLeadingRadius: 24,
                bottomLeadingRadius: 0,
                bottomTrailingRadius: 0,
                topTrailingRadius: 24
            )
            .fill(.white)
            .shadow(color: .black.opacity(0.08), radius: 12, x: 0, y: -4)
        )
    }

    private var progressBar: some View {
        HStack(spacing: 10) {
            ForEach(0..<4) { index in
                Capsule()
                    .fill(index < 3 ? AppColor.progressGreen : AppColor.surfaceLightActive)
                    .frame(height: 4)
            }
        }
    }

    private var statusCard: some View {
        HStack(spacing: 12) {
            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(.white)
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(AppColor.surfaceLightActive, lineWidth: 1)
                    )
                Image(systemName: "bicycle")
                    .font(.system(size: 22, weight: .regular))
                    .foregroundStyle(AppColor.brown)
            }
            .frame(width: 56, height: 56)

            VStack(alignment: .leading, spacing: 4) {
                Text("Delivered your order")
                    .font(AppFont.semibold(14))
                    .foregroundStyle(AppColor.greyActive)
                Text("We will deliver your goods to you in the shortes possible time.")
                    .font(AppFont.light(12))
                    .foregroundStyle(AppColor.greyLighter)
                    .lineLimit(2)
            }

            Spacer(minLength: 0)
        }
        .padding(8)
        .frame(maxWidth: .infinity)
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(AppColor.surfaceLightActive, lineWidth: 1)
        )
    }

    private var driverRow: some View {
        HStack(spacing: 16) {
            Image("DriverProfile")
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(width: 56, height: 56)
                .clipShape(RoundedRectangle(cornerRadius: 14))

            VStack(alignment: .leading, spacing: 4) {
                Text("Brooklyn Simmons")
                    .font(AppFont.semibold(14))
                    .foregroundStyle(AppColor.greyActive)
                Text("Personal Courier")
                    .font(AppFont.regular(12))
                    .foregroundStyle(AppColor.greyLighter)
            }

            Spacer(minLength: 0)

            Button {} label: {
                Image(systemName: "phone.fill")
                    .font(.system(size: 18, weight: .regular))
                    .foregroundStyle(AppColor.brown)
                    .frame(width: 24, height: 24)
                    .padding(10)
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(AppColor.surfaceLightActive, lineWidth: 1)
                    )
            }
        }
        .frame(maxWidth: .infinity)
    }
}

#Preview {
    DeliveryView(path: .constant([]))
}
