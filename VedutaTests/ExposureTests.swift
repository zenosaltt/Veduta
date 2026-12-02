// LEARNER-OWNED
import Testing
@testable import Veduta

struct ExposureTests {
    @Test func zeroStopsKeepsLight() {
        #expect(exposureMultiplier(stops: 0) == 1)
    }
    
    @Test func oneStopDoublesLight() {
        #expect(exposureMultiplier(stops: 1) == 2)
    }
    
    @Test func minusOneStopHalvesLight() {
        #expect(exposureMultiplier(stops: -1) == 0.5)
    }
}
