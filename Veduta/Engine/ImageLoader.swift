// LEARNER-OWNED
import Foundation
import ImageIO
import CoreImage
import UniformTypeIdentifiers


enum ImageLoaderError: Error {
    case cannotOpen
    case invalidImage
}


@concurrent nonisolated func loadImage(from url: URL) async throws -> CGImage {
    let contentType = try? url.resourceValues(forKeys: [.contentTypeKey]).contentType
    if let contentType, contentType.conforms(to: .rawImage) {
        return try loadRAW(from: url, type: contentType)
    }
    return try loadWithImageIO(from: url)
}


private nonisolated func loadRAW(from url: URL, type: UTType) throws -> CGImage {
    // Read the bytes ourselves, while we still have access to the file
    let data = try Data(contentsOf: url)
    guard let rawFilter = CIRAWFilter(imageData: data, identifierHint: type.identifier),
          let ciImage = rawFilter.outputImage else {
        throw ImageLoaderError.invalidImage
    }
    // Render the recipe into real pixels
    let context = CIContext()
    guard let picture = context.createCGImage(ciImage, from: ciImage.extent) else {
        throw ImageLoaderError.invalidImage
    }
    return picture
}


private nonisolated func loadWithImageIO(from url: URL) throws -> CGImage {
    // 1. open the file
    guard let source = CGImageSourceCreateWithURL(url as CFURL, nil) else {
        throw ImageLoaderError.cannotOpen
    }
    // 2. read the picture from it
    let options = [kCGImageSourceShouldCacheImmediately: true] as CFDictionary
    guard let picture = CGImageSourceCreateImageAtIndex(source, 0, options) else {
        throw ImageLoaderError.invalidImage
    }
    // 3. return the picture
    return picture
}
