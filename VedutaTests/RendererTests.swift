// LEARNER-OWNED

import Testing
import CoreImage
@testable import Veduta

// Renders the pixel at (0,0) as 4 Floats: red, green, blue, alpha
func firstPixel(of image: CIImage) -> [Float] {
    var pixel = [Float](repeating: 0, count: 4)   // RGBA
    sharedContext.render(image, toBitmap: &pixel,
                         rowBytes: 16,            // 4 channels × 4 bytes per Float
                         bounds: CGRect(x: 0, y: 0, width: 1, height: 1),
                         format: .RGBAf,          // Float per channel, not rounded at 8 bits
                         colorSpace: nil)         // raw values, no color-space conversion
    return pixel
}

struct RendererTests {
    @Test func zeroExposureKeepsPixels() {
        let original = CIImage(color: CIColor(red: 0.5, green: 0.25, blue: 0.75))
            .cropped(to: CGRect(x: 0, y: 0, width: 1, height: 1))
        let edited = applyEdits(to: original, with: EditParameters())
        #expect(firstPixel(of: original) == firstPixel(of: edited))
    }
}
