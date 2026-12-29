#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Vercel_Types
    import Vercel_Types_2

    extension Allocations {
        @Test
        func `Reply of a team's flags`() {
            let pagination = Vercel.Pagination5(next: "a")
            Self.record("Vercel.ListTeamFlagsReply.init(data:pagination:)", expected: 0) {
                Benchmark.consume(Vercel.ListTeamFlagsReply(data: [], pagination: pagination))
            }
        }
    }
#endif
