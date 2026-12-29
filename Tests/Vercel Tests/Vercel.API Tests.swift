import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Stream
import IETF_RFC_9110
import JSON
import Testing
import Vercel
import Vercel_Test_Support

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

    private static func json(_ text: Swift::String) throws -> JSON {
        let bytes = text.utf8.map(Byte.init(bitPattern:))
        return try JSON.coder.parse(bytes.span)
    }

    private static func members(_ json: JSON) -> [Swift::String: JSON] {
        Dictionary(uniqueKeysWithValues: (json.object ?? []).map { ($0.key, $0.value) })
    }

    private static func body(of request: HTTP.Router.Request) throws -> [Swift::String: JSON] {
        let text = Swift::String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self)
        let wholeNumbersAsInTheExamples = text.replacing(".0", with: "")
        return try Self.members(Self.json(wholeNumbersAsInTheExamples))
    }

    @Test(arguments: [
        #"{"scope":{"ownerId":"team_demo","projectIds":["prj_demo"]},"timeRange":{"start":"2026-12-16T09:00:00Z","end":"2026-12-16T09:15:00Z"},"metrics":{"requests":{"metric":"vercel.cdn_request.count","aggregation":"count"}},"groupBy":["route"],"rowLimit":10}"#,
        #"{"scope":{"ownerId":"team_demo","projectIds":["prj_demo"]},"timeRange":{"start":"2026-12-16T09:00:00Z","end":"2026-12-16T09:15:00Z"},"filter":"environment:\"production\"","metrics":{"calls":{"metric":"vercel.function_invocation.count","aggregation":"count"},"failed":{"metric":"vercel.function_invocation.count","aggregation":"count","filter":"httpStatus >= 500 and httpStatus < 600"}},"formulas":{"errorPct":"100 * failed / calls"},"outputs":["calls","errorPct"],"groupBy":["route"],"orderBy":[{"metric":"errorPct","direction":"desc"}],"rowLimit":5}"#,
        #"{"scope":{"ownerId":"team_demo","projectIds":["prj_demo"]},"timeRange":{"start":"2026-12-16T09:00:00Z","end":"2026-12-16T09:15:00Z"},"metrics":{"calls":{"metric":"vercel.function_invocation.count","aggregation":"count"}},"groupBy":["route"],"bucketSeconds":300,"seriesSelection":{"limit":5,"rankBy":[{"metric":"calls","direction":"desc"}],"remainder":"aggregate"}}"#,
        #"{"scope":{"ownerId":"team_demo","projectIds":["prj_demo"]},"timeRange":{"start":"2026-12-16T09:00:00Z","end":"2026-12-16T09:15:00Z"},"metrics":{"p95":{"metric":"checkout.latency","aggregation":"p95"}},"groupBy":["plan"],"filter":"region:\"us-east\"","rowLimit":5}"#,
    ])
    func `the examples of a query for metrics are read and written back`(example: Swift::String) throws {
        let query = try VercelContracts1.V1.Observability.Metrics.Request.Create.coder.parse(json: Self.json(example))
        let call = Vercel.API.Call.v1(.observability(.metrics(.create(.init(.init(teamId: "team_demo"), query)))))
        let sent = try Vercel.API.router.request(for: call)

        #expect(sent.method == .post)
        #expect(sent.target.reference == "/v1/observability/metrics?teamId=team_demo")
        #expect(try Self.body(of: sent) == Self.members(Self.json(example)))
        #expect(try Vercel.API.Laws.reads(call))
    }

    @Test
    func `the example of a metric's metadata is read and written back`() throws {
        let example = #"{"unit":"milliseconds","description":"Checkout duration"}"#
        let metadata = try VercelContracts1.V1.Observability.Metrics.Metadata.Request.Replace.coder.parse(json: Self.json(example))
        let call = Vercel.API.Call.v1(.observability(.metrics(.metadata(.replace(.init(.init(teamId: "team_demo", metric: "checkout.latency"), metadata))))))
        let sent = try Vercel.API.router.request(for: call)

        #expect(metadata.unit == .milliseconds)
        #expect(sent.method == .put)
        #expect(sent.target.reference == "/v1/observability/metrics/metadata?teamId=team_demo&metric=checkout.latency")
        #expect(try Self.body(of: sent) == Self.members(Self.json(example)))
        #expect(try Vercel.API.Laws.reads(call))
    }
}
