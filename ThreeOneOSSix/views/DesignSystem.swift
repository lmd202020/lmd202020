import SwiftUI

/// HAMD MEDIA — shared premium visual language.
/// Presentation-only tokens; app services and feature logic remain untouched.
enum AppTheme {
    static let obsidian = Color(hex: 0x080B12)
    static let deepNavy = Color(hex: 0x0D1626)
    static let graphite = Color(hex: 0x171F2D)
    static let electricBlue = Color(hex: 0x287DFF)
    static let iceCyan = Color(hex: 0x55DDF5)
    static let titanium = Color(hex: 0xC7D0DC)
    static let softWhite = Color(hex: 0xF4F7FB)

    static let accent = electricBlue
    static let pageBackground = obsidian
    static let consoleBackground = deepNavy

    static let pageInset: CGFloat = 18
    static let rowIconSize: CGFloat = 17
    static let rowIconFrame: CGFloat = 34
    static let fileRowIconSize: CGFloat = 17
    static let fileRowIconFrame: CGFloat = 32
    static let fileRowHeight: CGFloat = 60
    static let appIconSize: CGFloat = 36
    static let emptyIconSize: CGFloat = 30
    static let selectionIconSize: CGFloat = 18
    static let contentCardCornerRadius: CGFloat = 22
    static let contentCardInset: CGFloat = 16
    static let contentCardPadding: CGFloat = 17
}

private extension Color {
    init(hex: UInt32) {
        self.init(
            .sRGB,
            red: Double((hex >> 16) & 0xFF) / 255,
            green: Double((hex >> 8) & 0xFF) / 255,
            blue: Double(hex & 0xFF) / 255,
            opacity: 1
        )
    }
}

struct AppCardBorder: View {
    var body: some View {
        RoundedRectangle(
            cornerRadius: AppTheme.contentCardCornerRadius,
            style: .continuous
        )
        .strokeBorder(
            LinearGradient(
                colors: [
                    AppTheme.iceCyan.opacity(0.22),
                    AppTheme.titanium.opacity(0.10),
                    AppTheme.electricBlue.opacity(0.18)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            ),
            lineWidth: 0.8
        )
        .accessibilityHidden(true)
    }
}

struct AppRowIcon: View {
    let systemName: String
    var tint: Color = AppTheme.iceCyan
    var symbolSize: CGFloat = AppTheme.rowIconSize
    var frameSize: CGFloat = AppTheme.rowIconFrame

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 11, style: .continuous)
                .fill(
                    LinearGradient(
                        colors: [tint.opacity(0.20), AppTheme.deepNavy.opacity(0.92)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
            RoundedRectangle(cornerRadius: 11, style: .continuous)
                .strokeBorder(tint.opacity(0.24), lineWidth: 0.7)
            Image(systemName: systemName)
                .font(.system(size: symbolSize, weight: .semibold))
                .foregroundStyle(tint)
        }
        .frame(width: frameSize, height: frameSize)
        .accessibilityHidden(true)
    }
}

struct AppSearchField: View {
    @Binding var text: String
    let prompt: String
    let clearLabel: String

    var body: some View {
        HStack(spacing: 9) {
            Image(systemName: "magnifyingglass")
                .font(.system(size: 14, weight: .semibold))
                .foregroundStyle(AppTheme.iceCyan.opacity(0.8))
                .accessibilityHidden(true)

            TextField(prompt, text: $text)
                .font(.body)
                .foregroundStyle(AppTheme.softWhite)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
                .submitLabel(.search)

            if !text.isEmpty {
                Button {
                    text = ""
                } label: {
                    Image(systemName: "xmark.circle.fill")
                        .font(.system(size: 14, weight: .medium))
                        .foregroundStyle(AppTheme.titanium.opacity(0.65))
                }
                .buttonStyle(.plain)
                .accessibilityLabel(clearLabel)
            }
        }
        .padding(.horizontal, 13)
        .frame(minHeight: 42)
        .background(AppTheme.graphite.opacity(0.78),
                    in: RoundedRectangle(cornerRadius: 13, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: 13, style: .continuous)
                .strokeBorder(AppTheme.titanium.opacity(0.14), lineWidth: 0.8)
        }
        .padding(.horizontal, AppTheme.pageInset)
        .padding(.vertical, 8)
        .background(.bar)
    }
}

struct AppLogo: View {
    var size: CGFloat = 44

    var body: some View {
        Group {
            if let icon = UIImage(named: "AppIcon60x60")
                ?? Bundle.main.path(forResource: "AppIcon60x60@2x", ofType: "png").flatMap(UIImage.init(contentsOfFile:))
                ?? UIImage(named: "AppIcon") {
                Image(uiImage: icon)
                    .resizable()
                    .scaledToFill()
            } else {
                ZStack {
                    RoundedRectangle(cornerRadius: size * 0.22, style: .continuous)
                        .fill(AppTheme.deepNavy)
                    Image(systemName: "hexagon.fill")
                        .font(.system(size: size * 0.58, weight: .medium))
                        .foregroundStyle(AppTheme.electricBlue)
                    Text("H")
                        .font(.system(size: size * 0.42, weight: .black, design: .rounded))
                        .foregroundStyle(AppTheme.softWhite)
                }
            }
        }
        .frame(width: size, height: size)
        .clipShape(RoundedRectangle(cornerRadius: size * 0.22, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: size * 0.22, style: .continuous)
                .strokeBorder(AppTheme.iceCyan.opacity(0.25), lineWidth: 0.8)
        }
        .accessibilityHidden(true)
    }
}


/// Premium HAMD MEDIA switch visual. The parent control owns the original action/state.
struct HAMDFeatureSwitchVisual: View {
    let isOn: Bool
    var width: CGFloat = 58
    var height: CGFloat = 34
    var body: some View {
        ZStack(alignment: isOn ? .trailing : .leading) {
            Capsule()
                .fill(isOn
                      ? LinearGradient(colors: [AppTheme.electricBlue, AppTheme.iceCyan], startPoint: .leading, endPoint: .trailing)
                      : LinearGradient(colors: [AppTheme.graphite, AppTheme.deepNavy], startPoint: .leading, endPoint: .trailing))
                .overlay(Capsule().strokeBorder(isOn ? AppTheme.iceCyan.opacity(0.65) : AppTheme.titanium.opacity(0.22), lineWidth: 0.9))
                .shadow(color: isOn ? AppTheme.electricBlue.opacity(0.38) : .clear, radius: 9, y: 2)
            Circle()
                .fill(LinearGradient(colors: [Color.white, AppTheme.titanium], startPoint: .topLeading, endPoint: .bottomTrailing))
                .frame(width: height - 7, height: height - 7)
                .overlay(Circle().strokeBorder(Color.white.opacity(0.75), lineWidth: 0.6))
                .shadow(color: .black.opacity(0.38), radius: 3, y: 2)
                .padding(3.5)
        }
        .frame(width: width, height: height)
        .animation(.spring(response: 0.28, dampingFraction: 0.78), value: isOn)
        .accessibilityHidden(true)
    }
}

struct HAMDFeatureToggleStyle: ToggleStyle {
    func makeBody(configuration: Configuration) -> some View {
        HStack(spacing: 12) {
            configuration.label
            Spacer(minLength: 8)
            Button { configuration.isOn.toggle() } label: {
                HAMDFeatureSwitchVisual(isOn: configuration.isOn, width: 54, height: 32)
            }
            .buttonStyle(.plain)
            .accessibilityLabel(configuration.isOn ? "Đang bật" : "Đang tắt")
            .accessibilityAddTraits(configuration.isOn ? .isSelected : [])
        }
    }
}
