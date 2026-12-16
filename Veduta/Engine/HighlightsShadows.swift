// LEARNER-OWNED
import Foundation

// Middle gray in linear light: a surface that reflects 18% of the light
nonisolated let middleGray = 0.18

// How many stops a value sits above (+) or below (-) middle gray
nonisolated func stopsFromMiddleGray(_ value: Double) -> Double {
    return log2(value / middleGray)
}

// The way back: from stops to a linear value
nonisolated func valueFromStops(_ stops: Double) -> Double {
    return middleGray * pow(2.0, stops)
}

// How strongly the sliders act: at ±1 the distance changes by 50%
nonisolated let toneStrength = 0.5

// Moves shadows and highlights toward or away from middle gray.
// highlights, shadows: 0 = no change, -1...1 (+ = brighter)
nonisolated func highlightsShadowsValue(_ value: Double, highlights: Double, shadows: Double) -> Double {
    let stops = stopsFromMiddleGray(value)
    if stops < 0 {
        // below middle gray: shadows. +1 shortens the distance
        return valueFromStops(stops * (1 - shadows * toneStrength))
    } else {
        // above middle gray: highlights. +1 makes the distance longer
        return valueFromStops(stops * (1 + highlights * toneStrength))
    }
}
