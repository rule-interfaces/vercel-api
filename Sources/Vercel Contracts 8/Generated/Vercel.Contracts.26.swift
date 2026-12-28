import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Vercel_Types

extension VercelContracts8.V1.VercelCi.Invocations.Attempts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Logs: Logs.Interface, Sendable {
        public protocol Interface {
            func get(
                invocationId: String,
                attempt: String,
                _ query: VercelContracts8.V1.VercelCi.Invocations.Attempts.Logs.Request.GetQuery
            ) async throws(Vercel.Failure) -> VercelContracts8.V1.VercelCi.Invocations.Attempts.Logs.Reply.Get
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Logs: HTTP.Interface {}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Logs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/vercel-ci/invocations"
        \.invocationId
        "attempts"
        \.attempt
        "logs"
        HTTP.Query.form(VercelContracts8.V1.VercelCi.Invocations.Attempts.Logs.Request.GetQuery.self).minimum(1, "level") { $0.level?.count }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Logs {
    public enum Request {}
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Logs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var level: [VercelContracts8.V1.VercelCi.Invocations.Attempts.Logs.Request.GetQuery.Level]?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(level: [VercelContracts8.V1.VercelCi.Invocations.Attempts.Logs.Request.GetQuery.Level]? = nil, teamId: String? = nil, slug: String? = nil) {
            self.level = level
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Logs {
    public enum Reply {}
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Logs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var lines: [VercelContracts8.V1.VercelCi.Invocations.Attempts.Logs.Reply.Get.Lines]

        public init(lines: [VercelContracts8.V1.VercelCi.Invocations.Attempts.Logs.Reply.Get.Lines]) {
            self.lines = lines
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Logs.Request.GetQuery.Level {
    public var description: String { rawValue }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Logs.Request.GetQuery {
    public enum Level: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case trace
        case debug
        case command
        case info
        case warn
        case error
        case systemError
        case fatal
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Logs.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Lines: Hashable, Sendable, JSON.Coded {
        public var level: String
        public var timestamp: Double
        public var message: String

        public init(level: String, timestamp: Double, message: String) {
            self.level = level
            self.timestamp = timestamp
            self.message = message
        }
    }
}
