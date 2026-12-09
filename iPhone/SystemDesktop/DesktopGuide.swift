import SwiftUI

/// Both display modes share the same visual vocabulary. The phone crop shows
/// whether the remote workspace keeps the Mac's aspect ratio or fits the phone.
struct DesktopIllustration: View {
    let mirror: Bool
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        ZStack {
            Canvas { context, size in
                var grid = Path()
                for x in stride(from: 0, to: size.width, by: 16) {
                    grid.move(to: CGPoint(x: x, y: 0))
                    grid.addLine(to: CGPoint(x: x, y: size.height))
                }
                for y in stride(from: 0, to: size.height, by: 16) {
                    grid.move(to: CGPoint(x: 0, y: y))
                    grid.addLine(to: CGPoint(x: size.width, y: y))
                }
                context.stroke(grid, with: .color(.white.opacity(0.09)), lineWidth: 0.6)
            }
            ZStack(alignment: .bottomTrailing) {
                window(phone: false)
                    .frame(width: 119, height: 68)
                    .overlay(alignment: .bottom) {
                        Capsule().fill(.white.opacity(0.65)).frame(width: 41, height: 3).offset(y: 6)
                    }
                    .padding(.trailing, 30).padding(.bottom, 9)
                window(phone: true).frame(width: 35, height: 63)
                    .rotationEffect(.degrees(mirror ? 0 : 5))
            }
        }
        .frame(height: 97)
        .animation(reduceMotion ? nil : .easeInOut(duration: 0.24), value: mirror)
        .accessibilityHidden(true)
    }

    private func window(phone: Bool) -> some View {
        RoundedRectangle(cornerRadius: phone ? 9 : 7)
            .fill(Color(red: 0.07, green: 0.17, blue: 0.22))
            .overlay {
                if phone || mirror {
                    VStack(alignment: .leading, spacing: 4) {
                        Capsule().fill(.mint).frame(height: 3)
                        HStack(spacing: 3) {
                            RoundedRectangle(cornerRadius: 2).fill(.teal)
                            RoundedRectangle(cornerRadius: 2).fill(.mint.opacity(0.55))
                        }
                    }
                    .frame(height: phone ? (mirror ? 13 : 42) : 46)
                    .padding(.horizontal, phone ? 5 : 8)
                } else {
                    Image(systemName: "moon.fill").foregroundStyle(.white.opacity(0.55))
                }
            }
            .overlay { RoundedRectangle(cornerRadius: phone ? 9 : 7).strokeBorder(.white.opacity(0.82), lineWidth: 1.5) }
    }
}

struct DesktopModeCard: View {
    @Binding var mirror: Bool
    @Environment(\.verticalSizeClass) private var verticalSize
    @Environment(\.dynamicTypeSize) private var typeSize

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            if verticalSize != .compact { DesktopIllustration(mirror: mirror) }
            Text("Connect to a Mac").font(.largeTitle.bold()).accessibilityAddTraits(.isHeader)
            Text(mirror ? "Mirroring shows the same desktop on your Mac and iPhone." : "A private desktop fits your iPhone. The Mac display goes dark until you disconnect.")
                .font(.subheadline).foregroundStyle(.white.opacity(0.88))
            let layout = typeSize.isAccessibilitySize ? AnyLayout(VStackLayout(spacing: 5)) : AnyLayout(HStackLayout(spacing: 5))
            layout {
                option(true, "Mirror Mac Screen", "rectangle.on.rectangle")
                option(false, "iPhone Desktop", "iphone")
            }
        }
        .padding(18).foregroundStyle(.white)
        .background(LinearGradient(colors: [Color(red: 0.06, green: 0.16, blue: 0.22),
                                            Color(red: 0.08, green: 0.28, blue: 0.32)],
                                   startPoint: .topLeading, endPoint: .bottomTrailing),
                    in: RoundedRectangle(cornerRadius: 24))
    }

    private func option(_ value: Bool, _ name: LocalizedStringKey, _ icon: String) -> some View {
        Button { mirror = value } label: {
            Label(name, systemImage: mirror == value ? "checkmark.circle.fill" : icon)
                .font(.subheadline.weight(.semibold))
                .frame(maxWidth: .infinity, minHeight: 44)
                .padding(.horizontal, 3)
                .foregroundStyle(mirror == value ? Color.black : .white)
                .background(mirror == value ? Color.mint : .white.opacity(0.12), in: RoundedRectangle(cornerRadius: 12))
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(mirror == value ? .isSelected : [])
    }
}

struct DiscoveryGuide: View {
    let finish: () -> Void
    @State private var step = 0
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    Image(systemName: step == 0 ? "macbook" : "wifi")
                        .font(.system(size: 46, weight: .medium))
                        .foregroundStyle(.teal).accessibilityHidden(true)
                    Text(step == 0 ? "Prepare your Mac" : "Find your Mac on Wi-Fi")
                        .font(.largeTitle.bold()).accessibilityAddTraits(.isHeader)
                    Text(step == 0 ? "On your Mac, open System Settings → General → Sharing. Turn on Screen Sharing and allow your Mac account." : "Connect both devices to the same Wi-Fi. Allow Local Network access on iPhone so nearby Macs can appear.")
                    if step == 0 {
                        DisclosureGroup("Using a VNC password?") {
                            Text("Enable password control in the Mac’s Screen Sharing settings, then choose VNC Password when signing in to a mirrored desktop.")
                                .font(.subheadline).foregroundStyle(.secondary).padding(.top, 4)
                        }
                    }
                    Text(step == 0 ? "1 / 2" : "2 / 2").font(.caption.monospacedDigit()).foregroundStyle(.secondary)
                }.frame(maxWidth: .infinity, alignment: .leading).padding(24)
            }
            .safeAreaInset(edge: .bottom) {
                Button { if step == 0 { withAnimation(reduceMotion ? nil : .easeOut(duration: 0.2)) { step = 1 } } else { finish() } } label: {
                    Text(step == 0 ? "Continue" : "Find Nearby Macs").font(.headline).frame(maxWidth: .infinity, minHeight: 40)
                }.buttonStyle(.borderedProminent).padding(.horizontal, 24).padding(.bottom, 8)
            }
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    if step == 1 { Button("Back") { step = 0 } }
                }
                ToolbarItem(placement: .topBarTrailing) { Button("Skip Guide", action: finish) }
            }
        }.presentationDragIndicator(.visible)
    }
}

struct SessionQuickGuide: View {
    let mirror: Bool
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Environment(\.dismiss) private var dismiss
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    if mirror {
                        HStack(spacing: 26) {
                            Image(systemName: "hand.draw.fill")
                            Image(systemName: "arrow.right").font(.footnote)
                            Image(systemName: "cursorarrow")
                        }
                        .font(.largeTitle).foregroundStyle(.mint)
                        .phaseAnimator(reduceMotion ? [false] : [false, true]) { content, moved in
                            content.offset(x: moved ? 12 : -12)
                        } animation: { _ in .easeInOut(duration: 1.1) }
                        .frame(maxWidth: .infinity, minHeight: 97)
                        .background(Color(red: 0.06, green: 0.16, blue: 0.22), in: RoundedRectangle(cornerRadius: 16))
                        .accessibilityHidden(true)
                    } else {
                        DesktopIllustration(mirror: false)
                        .background(Color(red: 0.06, green: 0.16, blue: 0.22), in: RoundedRectangle(cornerRadius: 16))
                    }
                    Text(mirror ? "Use the trackpad" : "Control your fitted desktop").font(.title.bold())
                    Label(mirror ? "Slide one finger on the pad to move the Mac pointer." : "Open the desktop toolbar to reach the keyboard and pointer options.", systemImage: mirror ? "hand.draw" : "cursorarrow")
                    Label(mirror ? "Scroll with two fingers. Use the keyboard tool to send text." : "Open Picture in Picture to keep the desktop in view when supported.", systemImage: mirror ? "keyboard" : "pip.enter")
                }.frame(maxWidth: .infinity, alignment: .leading).padding(20)
            }
            .navigationTitle("Control Guide").navigationBarTitleDisplayMode(.inline)
            .toolbar { Button("Done") { dismiss() } }
        }.presentationDetents([.medium, .large]).presentationDragIndicator(.visible)
    }
}
