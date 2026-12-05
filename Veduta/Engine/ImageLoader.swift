// LEARNER-OWNED
import Foundation
import ImageIO

enum ImageLoaderError: Error {
    case cannotOpen
    case invalidImage
}

@concurrent nonisolated func loadImage(from url: URL) async throws -> CGImage {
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
