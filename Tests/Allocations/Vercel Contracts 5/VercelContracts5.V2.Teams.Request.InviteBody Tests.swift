#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Coder
    import Email
    import Testing
    import Vercel_Contracts_5

    extension Allocations {
        @Test
        func `Body of an invitation`() throws {
            let address = try Email.Address("jane@example.com")
            let email = Coder.Text(address) { _ in "jane@example.com" }
            Self.record("VercelContracts5.V2.Teams.Request.InviteBody.init(email:role:projects:)", expected: 0) {
                Benchmark.consume(VercelContracts5.V2.Teams.Request.InviteBody(email: email))
            }
        }
    }
#endif
