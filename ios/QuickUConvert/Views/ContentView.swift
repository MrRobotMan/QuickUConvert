import SwiftUI

/// Root content: category picker + unit grid, plus the settings sheet and
/// first-launch intro. Ported from `Convert()`/`MainContent()` in MainActivity.kt.
struct ContentView: View {
    @ObservedObject var settings: SettingsStore
    @StateObject private var viewModel: ConverterViewModel
    @State private var settingsOpen = false
    @State private var showIntro: Bool
    @Environment(\.appColors) private var colors

    init(settings: SettingsStore) {
        self.settings = settings
        _viewModel = StateObject(wrappedValue: ConverterViewModel(settings: settings))
        _showIntro = State(initialValue: !settings.hasSeenIntro)
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 12) {
                CategoryPickerView(categories: Category.allCases, current: viewModel.category) { category in
                    viewModel.changeCategory(to: category)
                }
                .padding(.horizontal, 16)

                ConvertGridView(units: viewModel.visibleUnits, viewModel: viewModel)
                    .padding(.horizontal, 16)
            }
            .padding(.top, 8)
            .navigationTitle(appName)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        settingsOpen = true
                    } label: {
                        Image(systemName: "gearshape")
                    }
                }
            }
            .overlay(alignment: .bottom) { errorBanner }
            .animation(.default, value: viewModel.errorMessage)
        }
        .sheet(isPresented: $settingsOpen, onDismiss: { viewModel.reset() }) {
            SettingsView(
                settings: settings,
                onThemeChange: { _ in },
                primaryColor: settings.primaryColor,
                onPrimaryColorChange: { settings.primaryColorARGB = $0.argb },
                onBack: { settingsOpen = false }
            )
        }
        .sheet(isPresented: $showIntro, onDismiss: { settings.hasSeenIntro = true }) {
            IntroSheet(onDismiss: { showIntro = false })
                .presentationDetents([.medium, .large])
        }
    }

    @ViewBuilder
    private var errorBanner: some View {
        if let message = viewModel.errorMessage {
            Text(message)
                .font(.subheadline)
                .multilineTextAlignment(.center)
                .padding(12)
                .background(.black.opacity(0.85), in: RoundedRectangle(cornerRadius: 8))
                .foregroundStyle(.white)
                .padding(.horizontal, 16)
                .padding(.bottom, 24)
                .transition(.move(edge: .bottom).combined(with: .opacity))
                .task(id: message) {
                    try? await Task.sleep(for: .seconds(2.5))
                    if viewModel.errorMessage == message { viewModel.errorMessage = nil }
                }
        }
    }
}
