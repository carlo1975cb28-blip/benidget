import Foundation

/// Manages image loading and storage for the Benidget app and widget.
/// Images are stored in the shared app group container so both targets can access them.
public struct ImageManager: Sendable {

    /// Names of bundled default background images.
    public static let bundledImageNames: [String] = [
        "default_bg_1",
        "default_bg_2",
        "default_bg_3",
        "default_bg_4",
        "default_bg_5"
    ]

    /// Returns the URL of the shared container directory for storing user images.
    public static func sharedContainerURL() -> URL? {
        #if os(macOS) || os(iOS)
        return FileManager.default.containerURL(
            forSecurityApplicationGroupIdentifier: appGroupIdentifier
        )
        #else
        // Fallback for Linux (used for syntax checking only)
        return FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask).first?
            .appendingPathComponent("Benidget")
        #endif
    }

    /// Returns the URL of the images directory within the shared container.
    public static func imagesDirectoryURL() -> URL? {
        guard let containerURL = sharedContainerURL() else { return nil }
        let imagesURL = containerURL.appendingPathComponent("Images", isDirectory: true)

        // Create directory if it doesn't exist
        if !FileManager.default.fileExists(atPath: imagesURL.path) {
            try? FileManager.default.createDirectory(
                at: imagesURL,
                withIntermediateDirectories: true,
                attributes: nil
            )
        }

        return imagesURL
    }

    /// Returns the file URL for a user-saved image by name.
    public static func imageURL(forName name: String) -> URL? {
        guard let imagesDir = imagesDirectoryURL() else { return nil }
        return imagesDir.appendingPathComponent(name)
    }

    /// Lists all user-saved image file names in the shared container.
    public static func userImageNames() -> [String] {
        guard let imagesDir = imagesDirectoryURL() else { return [] }
        let contents = (try? FileManager.default.contentsOfDirectory(atPath: imagesDir.path)) ?? []
        return contents.filter { name in
            let ext = (name as NSString).pathExtension.lowercased()
            return ["png", "jpg", "jpeg", "heic", "tiff"].contains(ext)
        }
    }

    /// Saves image data to the shared container with the given file name.
    /// - Returns: true if the save was successful.
    @discardableResult
    public static func saveImage(data: Data, name: String) -> Bool {
        guard let url = imageURL(forName: name) else { return false }
        do {
            try data.write(to: url)
            return true
        } catch {
            return false
        }
    }

    /// Loads image data from the shared container by name.
    public static func loadImageData(name: String) -> Data? {
        guard let url = imageURL(forName: name) else { return nil }
        return try? Data(contentsOf: url)
    }

    /// Deletes a user-saved image from the shared container.
    /// - Returns: true if deletion was successful.
    @discardableResult
    public static func deleteImage(name: String) -> Bool {
        guard let url = imageURL(forName: name) else { return false }
        do {
            try FileManager.default.removeItem(at: url)
            return true
        } catch {
            return false
        }
    }

    /// Returns whether an image name refers to a bundled asset (vs a user-added image).
    public static func isBundledImage(name: String) -> Bool {
        bundledImageNames.contains(name)
    }
}
