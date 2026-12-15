// LEARNER-OWNED
import Foundation

// Moves one channel value (0...1) away from the pivot, or toward it.
// amount: 0 = no change, > 0 = more contrast, < 0 = less
nonisolated func contrastValue(_ value: Double, amount: Double, pivot: Double = 0.5) -> Double {
    let distance = value - pivot   // how far the value is from the centre
    // stretch the distance and put it back around the pivot
    return value + distance * amount
    // x + (x - p) * a = x + ax -ap = x(a + 1) - p
}
