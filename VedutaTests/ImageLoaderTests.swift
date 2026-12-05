// LEARNER-OWNED
import Foundation
import Testing
@testable import Veduta

@MainActor
struct ImageLoaderTests {
    @Test func missingFileThrows() async {
        let url = URL(filePath: "/does/not/exist.jpg")
        await #expect(throws: ImageLoaderError.self) {
            try await loadImage(from: url)
        }
    }
}
