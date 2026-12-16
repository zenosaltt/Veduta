// LEARNER-OWNED

nonisolated struct EditParameters {
    // exposure in EV (stops), 0 = no change
    var exposure: Double = 0.0
    // contrast amount, 0 = no change, -1...1
    var contrast: Double = 0.0
    // shadows amount, 0 = no change, -1...1 (+ = brighter shadows)
    var shadows: Double = 0.0
    // highlights amount, 0 = no change, -1...0 (Core Image can only darken them)
    var highlights: Double = 0.0
}
