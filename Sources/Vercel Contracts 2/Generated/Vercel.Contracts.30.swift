public import Async_Sequence
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
public import HTTP_Router_Stream
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Vercel_Types

extension VercelContracts2.V1.Projects.Deployments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RuntimeLogs: RuntimeLogs.Interface, Sendable {
        public protocol Interface {
            func get(
                idOrName: String,
                deploymentId: String,
                _ query: VercelContracts2.V1.Projects.Deployments.RuntimeLogs.Request.GetQuery
            ) async throws(Vercel.Failure) -> Async::Async.Sequence.Witness<VercelContracts2.V1.Projects.Deployments.RuntimeLogs.Reply.Get, Vercel.Failure>
        }
    }
}

extension VercelContracts2.V1.Projects.Deployments.RuntimeLogs: HTTP.Interface {}

extension VercelContracts2.V1.Projects.Deployments.RuntimeLogs.Get: HTTP.Streaming {
    public typealias Part = VercelContracts2.V1.Projects.Deployments.RuntimeLogs.Reply.Get

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.idOrName
        "deployments"
        \.deploymentId
        "runtime-logs"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/stream+json"))
        HTTP.Query.form(VercelContracts2.V1.Projects.Deployments.RuntimeLogs.Request.GetQuery.self)
    }

    public static var stream: HTTP.Reply.Stream { .init(.lines) }
}

extension VercelContracts2.V1.Projects.Deployments.RuntimeLogs {
    public enum Request {}
}

extension VercelContracts2.V1.Projects.Deployments.RuntimeLogs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts2.V1.Projects.Deployments.RuntimeLogs {
    public enum Reply {}
}

extension VercelContracts2.V1.Projects.Deployments.RuntimeLogs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public var level: VercelContracts2.V1.Projects.Deployments.RuntimeLogs.Reply.Get.Level
        public var message: String
        @Named("messageTruncated")
        public var messageTruncated: Bool
        @Named("requestMethod")
        public var requestMethod: String
        @Named("requestPath")
        public var requestPath: String
        @Named("responseStatusCode")
        public var responseStatusCode: Double
        @Named("rowId")
        public var rowId: String
        public var source: VercelContracts2.V1.Projects.Deployments.RuntimeLogs.Reply.Get.Source
        @Named("timestampInMs")
        public var timestampInMs: Double

        public init(
            domain: String,
            level: VercelContracts2.V1.Projects.Deployments.RuntimeLogs.Reply.Get.Level,
            message: String,
            messageTruncated: Bool,
            requestMethod: String,
            requestPath: String,
            responseStatusCode: Double,
            rowId: String,
            source: VercelContracts2.V1.Projects.Deployments.RuntimeLogs.Reply.Get.Source,
            timestampInMs: Double
        ) {
            self.domain = domain
            self.level = level
            self.message = message
            self.messageTruncated = messageTruncated
            self.requestMethod = requestMethod
            self.requestPath = requestPath
            self.responseStatusCode = responseStatusCode
            self.rowId = rowId
            self.source = source
            self.timestampInMs = timestampInMs
        }
    }
}

extension VercelContracts2.V1.Projects.Deployments.RuntimeLogs.Reply.Get.Level {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "debug": .debug
            case "error": .error
            case "fatal": .fatal
            case "info": .info
            case "trace": .trace
            case "warning": .warning
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .debug: "debug"
        case .error: "error"
        case .fatal: "fatal"
        case .info: "info"
        case .trace: "trace"
        case .warning: "warning"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Deployments.RuntimeLogs.Reply.Get.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "delimiter": .delimiter
            case "edge-function": .edgeFunction
            case "edge-middleware": .edgeMiddleware
            case "request": .request
            case "serverless": .serverless
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .delimiter: "delimiter"
        case .edgeFunction: "edge-function"
        case .edgeMiddleware: "edge-middleware"
        case .request: "request"
        case .serverless: "serverless"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Deployments.RuntimeLogs.Reply.Get {
    public enum Level: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case debug
        case error
        case fatal
        case info
        case trace
        case warning
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Deployments.RuntimeLogs.Reply.Get {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case delimiter
        case edgeFunction
        case edgeMiddleware
        case request
        case serverless
        case other(String)
    }
}
