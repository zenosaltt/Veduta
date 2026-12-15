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
    
    @Test func contrastMatchesHandMath() {
        let gray = 0.75
        let original = CIImage(color: CIColor(red: gray, green: gray, blue: gray))
            .cropped(to: CGRect(x: 0, y: 0, width: 1, height: 1))
        var parameters = EditParameters()
        parameters.contrast = 0.5            // 0.5, not 1: avoids clipping at 1.0
        let edited = applyEdits(to: original, with: parameters)
        
        // feed the hand math the LINEAR value Core Image actually sees (CIColor input is sRGB)
        let byHand = contrastValue(Double(firstPixel(of: original)[0]), amount: parameters.contrast)
        let byCoreImage = firstPixel(of: edited)[0]   // red channel
        print("by hand: \(byHand), Core Image: \(byCoreImage)")
        #expect(abs(byHand - Double(byCoreImage)) <= 0.001)
    }
}
