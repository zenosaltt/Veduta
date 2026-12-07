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
    var parameters = EditParameters() {
        // Call render() whenever parameters is assigned
        didSet { render() }
    }

    func open(url: URL) async {
        // try to load the image and store it in `image`
        do {
            errorMessage = nil
            original = try await loadImage(from: url)
            parameters = EditParameters()
        } catch {
            // if it fails, store a message in `errorMessage`
            image = nil
            original = nil
            errorMessage = "Error: could not open image. \(error)"
        }
    }
    
    func render() {
        // render only when the original image is there
        guard let original else { return }
        let edited = applyEdits(to: original, with: parameters)
        image = makeCGImage(from: edited)
    }
}
