// LEARNER-OWNED
import Testing
@testable import Veduta

struct HighlightsShadowsTests {
    @Test func middleGrayIsZeroStops() {
        #expect(stopsFromMiddleGray(0.18) == 0)
    }

    @Test func doubleIsOneStopUp() {
        #expect(stopsFromMiddleGray(0.36) == 1)
    }

    @Test func roundTripGivesBackValue() {
        let value = 0.6
        let back = valueFromStops(stopsFromMiddleGray(value))
        // "close enough", not "exactly equal"
        #expect(abs(back - value) < 1e-9)
    }
    
    @Test func middleGrayNeverMoves() {
        // sliders at the extremes: middle gray must stay put
        let result = highlightsShadowsValue(0.18, highlights: 1, shadows: 1)
        #expect(result == 0.18)
    }

    @Test func shadowsPlusOneHalvesDistance() {
        // 0.045 is -2 stops: with shadows +1 it should land at -1 stop (0.09)
        let result = highlightsShadowsValue(0.045, highlights: 1, shadows: 1)
        #expect(abs(result - 0.09) < 1e-9)
    }
}
