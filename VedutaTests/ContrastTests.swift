// LEARNER-OWNED
import Testing
@testable import Veduta

struct ContrastTests {
    @Test func zeroAmountKeepsValue() {
        #expect(contrastValue(0.75, amount: 0) == 0.75)
    }

    @Test func oneAmountDoublesDistance() {
        #expect(contrastValue(0.75, amount: 1) == 1.0)
    }

    @Test func minusOneFlattensValue() {
        #expect(contrastValue(0.75, amount: -1) == 0.5)
    }
}
