#if HTTPClient
    import Byte
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import IETF_RFC_9110
    import Synchronization
    import Testing
    import Vercel
    import Vercel_HTTP_Client

    @Suite struct `Vercel.client Tests` {}

    extension `Vercel.client Tests` {
        @Test
        func `the client sends a whole request to the API, with the token as the bearer`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: .notFound, headers: [], content: nil)
            }
            let client = try Vercel.client(token: "0123456789abcdef", over: network)
            let session = Vercel.Path(Vercel.API(over: client)).v2.sandboxes.session("sbx_abc123")

            await #expect(throws: Vercel.Failure.self) {
                _ = try await session.cmd.create(.init(teamId: "team_abc"), .init(command: "npm", args: ["install", "--save", "lodash"]))
            }
            let request = try #require(asked.withLock { $0.first })

            #expect(request.method == .post)
            #expect(request.target.reference == "https://api.vercel.com/v2/sandboxes/sessions/sbx_abc123/cmd?teamId=team_abc")
            #expect(request.headers[.authorization].map(\.text) == ["Bearer 0123456789abcdef"])
            #expect(request.headers[.contentType].map(\.text) == ["application/json"])
            #expect(Swift::String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self) == #"{"command":"npm","args":["install","--save","lodash"],"wait":false}"#)
        }
    }
#endif
