// LEARNER-OWNED
import Foundation
import Testing
import CoreGraphics
import CoreImage
@testable import Veduta

private final class BundleToken {}

@MainActor
struct ImageLoaderTests {
    @Test func missingFileThrows() async {
        let url = URL(filePath: "/does/not/exist.jpg")
        await #expect(throws: ImageLoaderError.self) {
            try await loadImage(from: url)
        }
    }

    @Test func sampleJPEGLoads() async throws {
        // 1. find sample.jpg inside the test bundle
        let bundle = Bundle(for: BundleToken.self)
        let url = try #require(bundle.url(forResource: "sample", withExtension: "jpg"))

        // 2. load it with your function
        let image = try await loadImage(from: url)

        // 3. check its size
        #expect(image.extent.width == 96)
        #expect(image.extent.height == 64)
    }
}
