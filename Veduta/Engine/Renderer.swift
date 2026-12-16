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
    let exposure = CIFilter.exposureAdjust()
    exposure.inputImage = image
    exposure.ev = Float(parameters.exposure)
    let exposed = exposure.outputImage ?? image

    let contrast = CIFilter.colorControls()
    contrast.inputImage = exposed
    contrast.contrast = Float(1 + parameters.contrast)
    let contrasted = contrast.outputImage ?? exposed
    
    let tones = CIFilter.highlightShadowAdjust()
    tones.inputImage = contrasted
    tones.shadowAmount = Float(parameters.shadows)
    tones.highlightAmount = Float(1 + parameters.highlights)

    return tones.outputImage ?? contrasted
}
