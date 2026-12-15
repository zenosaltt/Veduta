// LEARNER-OWNED
import Foundation
import ImageIO
import CoreImage
import UniformTypeIdentifiers


enum ImageLoaderError: Error {
    case cannotOpen
    case invalidImage
}


@concurrent nonisolated func loadImage(from url: URL) async throws -> CIImage {
    let contentType = try? url.resourceValues(forKeys: [.contentTypeKey]).contentType
    if let contentType, contentType.conforms(to: .rawImage) {
        return try loadRAW(from: url, type: contentType)
    }
    return try loadWithImageIO(from: url)
}


private nonisolated func loadRAW(from url: URL, type: UTType) throws -> CIImage {
    // Read the bytes ourselves, while we still have access to the file
    let data = try Data(contentsOf: url)
    guard let rawFilter = CIRAWFilter(imageData: data, identifierHint: type.identifier),
          let ciImage = rawFilter.outputImage else {
        throw ImageLoaderError.invalidImage
    }
    return ciImage
}


private nonisolated func loadWithImageIO(from url: URL) throws -> CIImage {
    // 1. open the file
    guard let source = CGImageSourceCreateWithURL(url as CFURL, nil) else {
        throw ImageLoaderError.cannotOpen
    }
    // 2. read the picture from it
    // options contains a setting that forces ImageIO to load the actual
    // image data (pixels on disk, basically) immediately, instead of doing
    // it lazily when they are actually needed. This solves an access problem:
    // this app is sandboxed and the only portion of code where the app is
    // allowed to access data on disk is when the user selects the file.
    let options = [kCGImageSourceShouldCacheImmediately: true] as CFDictionary
    guard let picture = CGImageSourceCreateImageAtIndex(source, 0, options) else {
        throw ImageLoaderError.invalidImage
    }
    // 3. return the picture
    return CIImage(cgImage: picture)
}
