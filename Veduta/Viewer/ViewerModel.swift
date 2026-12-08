// LEARNER-OWNED
import Foundation
import Observation
import CoreGraphics
import CoreImage

@Observable
final class ViewerModel {
    var image: CGImage?
    var errorMessage: String?
    private var original: CIImage?
    private var preview: CIImage?
    var parameters = EditParameters() {
        // Call render() whenever parameters is assigned
        didSet { render() }
    }
    var viewSize: CGSize = .zero {
        didSet {
            updatePreview()
            render()
        }
    }

    func open(url: URL) async {
        // try to load the image and store it in `image`
        do {
            errorMessage = nil
            let loaded = try await loadImage(from: url)
            original = loaded
            updatePreview()
            parameters = EditParameters()
        } catch {
            // if it fails, store a message in `errorMessage`
            image = nil
            original = nil
            preview = nil
            errorMessage = "Error: could not open image. \(error)"
        }
    }

    func render() {
        // render only when the preview image is there
        guard let preview else { return }
        let clock = ContinuousClock()
        let elapsed = clock.measure {
            let edited = applyEdits(to: preview, with: parameters)
            image = makeCGImage(from: edited)
        }
        print("Rendering took \(elapsed)")
    }
    
    private func updatePreview() {
        guard let original, viewSize.width > 0, viewSize.height > 0 else { return }
        let widthRatio = viewSize.width / original.extent.width
        let heightRatio = viewSize.height / original.extent.height
        let minRatio = min(widthRatio, heightRatio)
        // Compare to 1 because small images should not be altered
        let scale = min(1, minRatio)
        preview = original.transformed(by: CGAffineTransform(scaleX: scale, y: scale))
    }
}
