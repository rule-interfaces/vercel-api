import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Stream
import IETF_RFC_9110
import Testing
import Vercel

@Suite struct `Vercel.API Tests` {}

extension `Vercel.API Tests` {
    private static func api(_ status: IETF.RFC.`9110`.Status, _ reply: Swift::String, as type: Swift::String = "application/json") -> Vercel.API {
        Vercel.API(sending: { _ in
            HTTP.Router.Response(
                status: status,
                headers: [HTTP.Field(name: .contentType, value: .init(unchecked: type))],
                content: reply.utf8.map(Byte.init(bitPattern:))
            )
        })
    }

    @Test
    func `a refusal gives the code and the message of the error`() async {
        let api = Self.api(.forbidden, #"{"error":{"code":"forbidden","message":"Not authorized"}}"#)

        await #expect(throws: Vercel.Failure.refused(.forbidden, code: "forbidden", message: "Not authorized")) {
            _ = try await Vercel.Path(api).v2.alias("ali_123").delete()
        }
    }

    @Test
    func `a command's output arrives a line at a time`() async throws {
        let lines = #"{"data":"added 1 package","stream":"stdout"}"# + "\n" + #"{"data":"npm warn","stream":"stderr"}"# + "\n"
        let logs = Vercel.Path(Self.api(.ok, lines, as: "application/x-ndjson")).v2.sandboxes.session("sbx_abc123").cmd("cmd_abc123").logs

        var texts: [Swift::String] = []
        for try await line in try await logs.getStream() {
            guard case .object(let output) = line else { continue }
            texts.append(output.data)
        }

        #expect(texts == ["added 1 package", "npm warn"])
    }
}
