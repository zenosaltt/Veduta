// LEARNER-OWNED
import Foundation
import Testing
@testable import Veduta

@MainActor
struct ImageLoaderTests {
    @Test func missingFileThrows() {
        let url = URL(filePath: "/does/not/exist.jpg")
        #expect(throws: ImageLoaderError.self) {
            try loadImage(from: url)
        }
    }
}
