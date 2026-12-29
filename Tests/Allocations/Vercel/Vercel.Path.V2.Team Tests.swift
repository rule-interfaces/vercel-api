#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import Coder
    import Email
    import HTTP
    import HTTP_Router
    import Testing
    import Vercel
    import Vercel_Contracts_5

    extension Allocations {
        @Test
        func `Invite to a team`() async throws {
            let api = VercelContracts.API(sending: { (_: HTTP.Router.Request) async throws(Never) -> HTTP.Router.Response in
                HTTP.Router.Response(status: .ok, headers: [], content: [Byte](utf8: "{}"))
            })
            let team = Vercel.Path(api).v2.team("a")
            let query = VercelContracts5.V2.Teams.Request.InviteQuery()
            let address = try Email.Address("jane@example.com")
            let request = [VercelContracts5.V2.Teams.Request.InviteBody(email: Coder.Text(address) { _ in "jane@example.com" })]
            Self.record(
                "Vercel.Path.V2.Team.invite(_:_:)",
                within: { do { Benchmark.consume(try await api.v2.teams.invite(teamId: "a", query, request)) } catch {} },
                { do { Benchmark.consume(try await team.invite(query, request)) } catch {} }
            )
        }
    }
#endif
