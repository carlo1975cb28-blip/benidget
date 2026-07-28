#if canImport(SwiftUI) && os(macOS)
import SwiftUI
import AppKit

/// View for selecting and managing background images for the widget.
struct ImagePickerView: View {
    @Binding var settings: WidgetSettings
    @State private var userImages: [String] = []
    @State private var showingFilePicker = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                // Background mode selector
                Section {
                    Picker("Background Mode", selection: $settings.backgroundMode) {
                        Text("Image").tag(BackgroundMode.image)
                        Text("Solid Color").tag(BackgroundMode.solidColor)
                    }
                    .pickerStyle(.segmented)
                    .frame(maxWidth: 300)
                } header: {
                    Text("Background Mode")
                        .font(.headline)
                }

                if settings.backgroundMode == .image {
                    // Bundled images section
                    Section {
                        LazyVGrid(columns: [
                            GridItem(.adaptive(minimum: 120, maximum: 160))
                        ], spacing: 12) {
                            ForEach(ImageManager.bundledImageNames, id: \.self) { imageName in
                                imageCard(name: imageName, isBundled: true)
                            }
                        }
                    } header: {
                        Text("Default Backgrounds")
                            .font(.headline)
                    }

                    // User images section
                    Section {
                        LazyVGrid(columns: [
                            GridItem(.adaptive(minimum: 120, maximum: 160))
                        ], spacing: 12) {
                            // Add button
                            Button(action: { showingFilePicker = true }) {
                                VStack {
                                    Image(systemName: "plus.circle")
                                        .font(.system(size: 32))
                                    Text("Add Image")
                                        .font(.caption)
                                }
                                .frame(width: 120, height: 80)
                                .background(Color.gray.opacity(0.2))
                                .cornerRadius(8)
                            }
                            .buttonStyle(.plain)

                            ForEach(userImages, id: \.self) { imageName in
                                imageCard(name: imageName, isBundled: false)
                            }
                        }
                    } header: {
                        Text("Your Images")
                            .font(.headline)
                    }
                }

                // Opacity slider
                Section {
                    HStack {
                        Text("Opacity: \(Int(settings.backgroundOpacity * 100))%")
                        Slider(value: $settings.backgroundOpacity, in: 0.1...1.0, step: 0.05)
                    }
                    .frame(maxWidth: 400)
                } header: {
                    Text("Background Opacity")
                        .font(.headline)
                }
            }
            .padding(20)
        }
        .navigationTitle("Background")
        .onAppear {
            userImages = ImageManager.userImageNames()
        }
        .fileImporter(
            isPresented: $showingFilePicker,
            allowedContentTypes: [.image],
            allowsMultipleSelection: false
        ) { result in
            handleFileImport(result)
        }
    }

    private func imageCard(name: String, isBundled: Bool) -> some View {
        let isSelected = settings.selectedImageName == name
        return VStack(spacing: 4) {
            RoundedRectangle(cornerRadius: 8)
                .fill(Color.gray.opacity(0.3))
                .frame(width: 120, height: 80)
                .overlay(
                    Text(name.replacingOccurrences(of: "_", with: " "))
                        .font(.caption2)
                        .foregroundColor(.secondary)
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(isSelected ? Color.accentColor : Color.clear, lineWidth: 3)
                )
        }
        .onTapGesture {
            settings.selectedImageName = name
        }
        .contextMenu {
            if !isBundled {
                Button("Delete", role: .destructive) {
                    ImageManager.deleteImage(name: name)
                    userImages = ImageManager.userImageNames()
                    if settings.selectedImageName == name {
                        settings.selectedImageName = ImageManager.bundledImageNames.first
                    }
                }
            }
        }
    }

    private func handleFileImport(_ result: Result<[URL], Error>) {
        guard case .success(let urls) = result,
              let url = urls.first else { return }

        guard url.startAccessingSecurityScopedResource() else { return }
        defer { url.stopAccessingSecurityScopedResource() }

        if let data = try? Data(contentsOf: url) {
            let fileName = url.lastPathComponent
            ImageManager.saveImage(data: data, name: fileName)
            userImages = ImageManager.userImageNames()
            settings.selectedImageName = fileName
        }
    }
}
#endif
