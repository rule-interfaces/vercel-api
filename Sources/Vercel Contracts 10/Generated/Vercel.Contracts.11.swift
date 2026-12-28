import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Vercel_Types

extension VercelContracts10.V8.Artifacts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: VercelContracts10.V8.Artifacts.Events.Request.CreateQuery,
                _ headers: VercelContracts10.V8.Artifacts.Events.Request.CreateHeaders,
                _ request: [VercelContracts10.V8.Artifacts.Events.Request.CreateBody]
            ) async throws(Vercel.Failure)
        }
    }
}

extension VercelContracts10.V8.Artifacts.Events: HTTP.Interface {}

extension VercelContracts10.V8.Artifacts.Events.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v8/artifacts/events"
        HTTP.Query.form(VercelContracts10.V8.Artifacts.Events.Request.CreateQuery.self)
        HTTP.Header.record(VercelContracts10.V8.Artifacts.Events.Request.CreateHeaders.self)
        HTTP.Body.json([VercelContracts10.V8.Artifacts.Events.Request.CreateBody].self)
    }
}

extension VercelContracts10.V8.Artifacts.Events {
    public enum Request {}
}

extension VercelContracts10.V8.Artifacts.Events.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts10.V8.Artifacts.Events.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xArtifactClientCi: String?
        public var xArtifactClientInteractive: Int64?

        public init(xArtifactClientCi: String? = nil, xArtifactClientInteractive: Int64? = nil) {
            self.xArtifactClientCi = xArtifactClientCi
            self.xArtifactClientInteractive = xArtifactClientInteractive
        }
    }
}

extension VercelContracts10.V8.Artifacts.Events.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateBody: Hashable, Sendable, JSON.Coded {
        @Named("sessionId")
        public var sessionId: String
        public var source: VercelContracts10.V8.Artifacts.Events.Request.CreateBody.Source
        public var event: VercelContracts10.V8.Artifacts.Events.Request.CreateBody.Event
        public var hash: String
        public var duration: Double?

        public init(
            sessionId: String,
            source: VercelContracts10.V8.Artifacts.Events.Request.CreateBody.Source,
            event: VercelContracts10.V8.Artifacts.Events.Request.CreateBody.Event,
            hash: String,
            duration: Double? = nil
        ) {
            self.sessionId = sessionId
            self.source = source
            self.event = event
            self.hash = hash
            self.duration = duration
        }
    }
}

extension VercelContracts10.V8.Artifacts.Events.Request.CreateHeaders {
    public static var names: [String] { ["x-artifact-client-ci", "x-artifact-client-interactive"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xArtifactClientCi: values.xArtifactClientCi, xArtifactClientInteractive: values.xArtifactClientInteractive)
    }

    public var values: Values { .init(xArtifactClientCi: xArtifactClientCi, xArtifactClientInteractive: xArtifactClientInteractive) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension VercelContracts10.V8.Artifacts.Events.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-artifact-client-ci")
        public var xArtifactClientCi: String?
        @Named("x-artifact-client-interactive")
        public var xArtifactClientInteractive: Int64?

        public init(xArtifactClientCi: String? = nil, xArtifactClientInteractive: Int64? = nil) {
            self.xArtifactClientCi = xArtifactClientCi
            self.xArtifactClientInteractive = xArtifactClientInteractive
        }
    }
}

extension VercelContracts10.V8.Artifacts.Events.Request.CreateBody.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LOCAL": .local
            case "REMOTE": .remote
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .local: "LOCAL"
        case .remote: "REMOTE"
        case .other(let value): value
        }
    }
}

extension VercelContracts10.V8.Artifacts.Events.Request.CreateBody.Event {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "HIT": .hit
            case "MISS": .miss
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .hit: "HIT"
        case .miss: "MISS"
        case .other(let value): value
        }
    }
}

extension VercelContracts10.V8.Artifacts.Events.Request.CreateBody {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case local
        case remote
        case other(String)
    }
}

extension VercelContracts10.V8.Artifacts.Events.Request.CreateBody {
    public enum Event: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hit
        case miss
        case other(String)
    }
}
