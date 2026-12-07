// LEARNER-OWNED

import CoreImage
import CoreImage.CIFilterBuiltins


// One darkroom for the whole app: creating a CIContext is expensive
nonisolated let sharedContext = CIContext()


nonisolated func makeCGImage(from image: CIImage) -> CGImage? {
    let picture = sharedContext.createCGImage(image, from: image.extent)
    return picture
}


nonisolated func applyEdits(to image: CIImage, with parameters: EditParameters) -> CIImage {
    let filter = CIFilter.exposureAdjust()
    filter.inputImage = image
    filter.ev = Float(parameters.exposure)
    // Return the original image if something goes wrong (value is nil)
    return filter.outputImage ?? image
}
