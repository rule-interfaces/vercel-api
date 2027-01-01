public import Async_Sequence
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import HTTP_Router_Stream
import IETF_RFC_9110
public import Interface
public import JSON
public import Vercel_Types
public import Vercel_Types_4

extension VercelContracts6.V3.Deployments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            func listStream(
                idOrUrl: String,
                _ query: VercelContracts6.V3.Deployments.Events.Request.ListQuery
            ) async throws(Vercel.Failure) -> Async::Async.Sequence.Witness<Vercel.GetDeploymentEventsReply, Vercel.Failure>
            func list(idOrUrl: String, _ query: VercelContracts6.V3.Deployments.Events.Request.ListQuery) async throws(Vercel.Failure) -> [Vercel.GetDeploymentEventsReply]
        }
    }
}

extension VercelContracts6.V3.Deployments.Events: HTTP.Interface {}

extension VercelContracts6.V3.Deployments.Events.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/deployments"
        \.idOrUrl
        "events"
        HTTP.Query.form(VercelContracts6.V3.Deployments.Events.Request.ListQuery.self)
    }
}

extension VercelContracts6.V3.Deployments.Events.ListStream: HTTP.Streaming {
    public typealias Part = Vercel.GetDeploymentEventsReply

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/deployments"
        \.idOrUrl
        "events"
        HTTP.Query.Pair("follow", "1")
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/stream+json"))
        HTTP.Query.form(VercelContracts6.V3.Deployments.Events.Request.ListQuery.self)
    }

    public static var stream: HTTP.Reply.Stream { .init(.lines) }
}

extension VercelContracts6.V3.Deployments.Events {
    public enum Request {}
}

extension VercelContracts6.V3.Deployments.Events.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var direction: VercelContracts6.V3.Deployments.Events.Request.ListQuery.Direction?
        public var limit: Double?
        public var name: String?
        public var since: Double?
        public var until: Double?
        @Named("statusCode")
        public var statusCode: VercelContracts6.V3.Deployments.Events.Request.ListQuery.StatusCode?
        public var delimiter: Double?
        public var builds: Double?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(
            direction: VercelContracts6.V3.Deployments.Events.Request.ListQuery.Direction? = nil,
            limit: Double? = nil,
            name: String? = nil,
            since: Double? = nil,
            until: Double? = nil,
            statusCode: VercelContracts6.V3.Deployments.Events.Request.ListQuery.StatusCode? = nil,
            delimiter: Double? = nil,
            builds: Double? = nil,
            teamId: String? = nil,
            slug: String? = nil
        ) {
            self.direction = direction
            self.limit = limit
            self.name = name
            self.since = since
            self.until = until
            self.statusCode = statusCode
            self.delimiter = delimiter
            self.builds = builds
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts6.V3.Deployments.Events.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension VercelContracts6.V3.Deployments.Events.Request.ListQuery.StatusCode {
    public static var fields: Vercel.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Vercel.read(Double.fields, node) { return .number(value) }
                if let value = Vercel.read(String.fields, node) { return .text(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .number(let value): try Double.fields.serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}

extension VercelContracts6.V3.Deployments.Events.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case backward
        case forward
    }
}

extension VercelContracts6.V3.Deployments.Events.Request.ListQuery {
    public indirect enum StatusCode: Hashable, Sendable, Form.Coded {
        case number(Double)
        case text(String)
        case other(String)
    }
}
