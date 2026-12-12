#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Sector
    import Testing

    extension Allocations {
        // WHY: set once and never mutated; the optimizer cannot fold the counted call.
        nonisolated(unsafe) static let quadrant = Sector.Quadrant.II
        // WHY: set once and never mutated; the optimizer cannot fold the counted call.
        nonisolated(unsafe) static let octant = Sector.Octant.pnp

        @Test
        func `Sector.Quadrant.cyclic by hand`() {
            Self.record("Sector.Quadrant.cyclic", expected: 0) {
                Benchmark.consume(Self.quadrant.cyclic)
            }
        }

        @Test
        func `Sector.Quadrant.init(cyclic:) by hand`() {
            let cyclic = Self.quadrant.cyclic
            Self.record("Sector.Quadrant.init(cyclic:)", expected: 0) {
                Benchmark.consume(Sector.Quadrant(cyclic: cyclic))
            }
        }

        @Test
        func `Sector.Quadrant.orthant by hand`() {
            Self.record("Sector.Quadrant.orthant", expected: 0) {
                Benchmark.consume(Self.quadrant.orthant)
            }
        }

        @Test
        func `Sector.Quadrant.init(orthant:) by hand`() {
            let orthant = Self.quadrant.orthant
            Self.record("Sector.Quadrant.init(orthant:)", expected: 0) {
                Benchmark.consume(Sector.Quadrant(orthant: orthant))
            }
        }

        @Test
        func `Sector.Octant.orthant by hand`() {
            Self.record("Sector.Octant.orthant", expected: 0) {
                Benchmark.consume(Self.octant.orthant)
            }
        }

        @Test
        func `Sector.Octant.init(orthant:) by hand`() {
            let orthant = Self.octant.orthant
            Self.record("Sector.Octant.init(orthant:)", expected: 0) {
                Benchmark.consume(Sector.Octant(orthant: orthant))
            }
        }
    }
#endif
