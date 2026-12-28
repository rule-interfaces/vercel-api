import Testing
import Vercel
import Vercel_Test_Support

@Suite struct `Vercel.API.Laws Tests` {}

extension `Vercel.API.Laws Tests` {
    @Test
    func `a user names a call type and makes the call through the public import`() async throws {
        let call: Vercel.API.Call = .v2(.aliases(.delete(.init(aliasId: "2WjyKQmM8ZnGcJsPWMrHRHrE", .init(teamId: "team_abc")))))
        let address = "/v2/aliases/2WjyKQmM8ZnGcJsPWMrHRHrE?teamId=team_abc"
        let api = Vercel.API(sending: { request in
            guard request.target.reference == address else { return HTTP.Router.Response(status: .notFound) }
            return HTTP.Router.Response(status: .ok, headers: [], content: #"{"status":"SUCCESS"}"#.utf8.map { .init(bitPattern: $0) })
        })

        #expect(try Vercel.API.router.request(for: call).target.reference == address)
        #expect(try Vercel.API.Laws.reads(call))
        let reply = try await Vercel.Path(api).v2.alias("2WjyKQmM8ZnGcJsPWMrHRHrE").delete(teamId: "team_abc")
        #expect(reply.status == .success)
    }
}
