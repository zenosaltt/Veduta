// LEARNER-OWNED
import Foundation
import Observation
import CoreGraphics

@Observable
final class ViewerModel {
    var image: CGImage?
    var errorMessage: String?

    func open(url: URL) async {
        // 1. try to load the image and store it in `image`
        do {
            errorMessage = nil
            image = try await loadImage(from: url)
        } catch {
            // 2. if it fails, store a message in `errorMessage`
            image = nil
            errorMessage = "Error: could not open image. \(error)"
        }
    }
}
