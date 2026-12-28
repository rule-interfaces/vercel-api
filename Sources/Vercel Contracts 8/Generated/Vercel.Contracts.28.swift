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

extension VercelContracts8.V1.VercelCi.Invocations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Attempts: Attempts.Interface, Sendable {
        public protocol Interface {
            var jobDefinitions: VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions { get }
            var logs: VercelContracts8.V1.VercelCi.Invocations.Attempts.Logs { get }
            var taskLogs: VercelContracts8.V1.VercelCi.Invocations.Attempts.TaskLogs { get }
            func list(
                invocationId: String,
                _ query: VercelContracts8.V1.VercelCi.Invocations.Attempts.Request.ListQuery
            ) async throws(Vercel.Failure) -> VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List
            func get(
                invocationId: String,
                attempt: String,
                _ query: VercelContracts8.V1.VercelCi.Invocations.Attempts.Request.GetQuery
            ) async throws(Vercel.Failure) -> VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get
            func retry(
                invocationId: String,
                attempt: String,
                _ query: VercelContracts8.V1.VercelCi.Invocations.Attempts.Request.RetryQuery
            ) async throws(Vercel.Failure) -> VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Retry
            func cancel(
                invocationId: String,
                attempt: String,
                _ query: VercelContracts8.V1.VercelCi.Invocations.Attempts.Request.CancelQuery
            ) async throws(Vercel.Failure) -> VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Cancel
            func stop(
                invocationId: String,
                attempt: String,
                _ query: VercelContracts8.V1.VercelCi.Invocations.Attempts.Request.StopQuery
            ) async throws(Vercel.Failure) -> VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Stop
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts: HTTP.Interface {}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/vercel-ci/invocations"
        \.invocationId
        "attempts"
        HTTP.Query.form(VercelContracts8.V1.VercelCi.Invocations.Attempts.Request.ListQuery.self)
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/vercel-ci/invocations"
        \.invocationId
        "attempts"
        \.attempt
        HTTP.Query.form(VercelContracts8.V1.VercelCi.Invocations.Attempts.Request.GetQuery.self)
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Retry: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/vercel-ci/invocations"
        \.invocationId
        "attempts"
        \.attempt
        "retry"
        HTTP.Query.form(VercelContracts8.V1.VercelCi.Invocations.Attempts.Request.RetryQuery.self)
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/vercel-ci/invocations"
        \.invocationId
        "attempts"
        \.attempt
        "cancel"
        HTTP.Query.form(VercelContracts8.V1.VercelCi.Invocations.Attempts.Request.CancelQuery.self)
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Stop: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/vercel-ci/invocations"
        \.invocationId
        "attempts"
        \.attempt
        "stop"
        HTTP.Query.form(VercelContracts8.V1.VercelCi.Invocations.Attempts.Request.StopQuery.self)
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts {
    public enum Request {}
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Request {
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

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct RetryQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CancelQuery: Hashable, Sendable, Form.Coded {
        public var slug: String?
        @Named("teamId")
        public var teamId: String?

        public init(slug: String? = nil, teamId: String? = nil) {
            self.slug = slug
            self.teamId = teamId
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct StopQuery: Hashable, Sendable, Form.Coded {
        public var slug: String?
        @Named("teamId")
        public var teamId: String?

        public init(slug: String? = nil, teamId: String? = nil) {
            self.slug = slug
            self.teamId = teamId
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts {
    public enum Reply {}
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var attempts: [VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts]
        public var repositories: JSON

        public init(attempts: [VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts], repositories: JSON) {
            self.attempts = attempts
            self.repositories = repositories
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var invocation: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation
        public var repositories: JSON

        public init(invocation: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation, repositories: JSON) {
            self.invocation = invocation
            self.repositories = repositories
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Retry: Hashable, Sendable, JSON.Coded {
        @Named("invocationId")
        public var invocationId: String
        public var attempt: Double

        public init(invocationId: String, attempt: Double) {
            self.invocationId = invocationId
            self.attempt = attempt
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cancel: Hashable, Sendable, JSON.Coded {
        @Named("invocationId")
        public var invocationId: String
        public var attempt: Double
        public var cancellation: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Cancel.Cancellation

        public init(invocationId: String, attempt: Double, cancellation: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Cancel.Cancellation) {
            self.invocationId = invocationId
            self.attempt = attempt
            self.cancellation = cancellation
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Stop: Hashable, Sendable, JSON.Coded {
        @Named("invocationId")
        public var invocationId: String
        public var attempt: Double
        public var cancellation: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Stop.Cancellation

        public init(invocationId: String, attempt: Double, cancellation: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Stop.Cancellation) {
            self.invocationId = invocationId
            self.attempt = attempt
            self.cancellation = cancellation
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.Source.VercelCi.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.Source.VercelCi {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vercelCi = "vercel-ci"
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.Source.VercelNativeChecks.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.Source.VercelNativeChecks {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vercelNativeChecks = "vercel-native-checks"
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.Source {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("vercel-native-checks") {
                    return .vercelNativeChecks(try VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.Source.VercelNativeChecks.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("vercel-ci") {
                    return .vercelCi(try VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.Source.VercelCi.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .vercelCi(let value): try VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.Source.VercelCi.coder.json(value)
                case .vercelNativeChecks(let value): try VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.Source.VercelNativeChecks.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VercelCi: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.Source.VercelCi.TypeValue

        public init() {
            self.type = .vercelCi
        }

        private init(type: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.Source.VercelCi.TypeValue) {
            self.type = type
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VercelNativeChecks: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.Source.VercelNativeChecks.TypeValue
        @Named("deploymentId")
        public var deploymentId: String
        @Named("projectId")
        public var projectId: String
        @Named("deploymentTargetSlug")
        public var deploymentTargetSlug: String

        public init(deploymentId: String, projectId: String, deploymentTargetSlug: String) {
            self.deploymentId = deploymentId
            self.projectId = projectId
            self.deploymentTargetSlug = deploymentTargetSlug
            self.type = .vercelNativeChecks
        }

        private init(
            type: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.Source.VercelNativeChecks.TypeValue,
            deploymentId: String,
            projectId: String,
            deploymentTargetSlug: String
        ) {
            self.type = type
            self.deploymentId = deploymentId
            self.projectId = projectId
            self.deploymentTargetSlug = deploymentTargetSlug
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.JobDefinitionsCreated.Source {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("turbo-json")].contains(json) { return .turboJson(try String.coder.parse(json: json)) }
                if json.isString && [.string("vercel-ci-config")].contains(json) { return .vercelCiConfig(try String.coder.parse(json: json)) }
                if json.isString && [.string("project-settings")].contains(json) { return .projectSettings(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .turboJson(let value): try String.coder.json(value)
                case .vercelCiConfig(let value): try String.coder.json(value)
                case .projectSettings(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.JobDefinitionsCreated {
    public enum Source: Hashable, Sendable, JSON.Coded {
        indirect case turboJson(String)
        indirect case vercelCiConfig(String)
        indirect case projectSettings(String)
        case other(JSON)
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.Completed.Conclusion {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("succeeded")].contains(json) { return .succeeded(try String.coder.parse(json: json)) }
                if json.isString && [.string("failed")].contains(json) { return .failed(try String.coder.parse(json: json)) }
                if json.isString && [.string("skipped")].contains(json) { return .skipped(try String.coder.parse(json: json)) }
                if json.isString && [.string("canceled")].contains(json) { return .canceled(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .succeeded(let value): try String.coder.json(value)
                case .failed(let value): try String.coder.json(value)
                case .skipped(let value): try String.coder.json(value)
                case .canceled(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.Completed {
    public enum Conclusion: Hashable, Sendable, JSON.Coded {
        indirect case succeeded(String)
        indirect case failed(String)
        indirect case skipped(String)
        indirect case canceled(String)
        case other(JSON)
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.SetupConclusion.Result {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("succeeded")].contains(json) { return .succeeded(try String.coder.parse(json: json)) }
                if json.isString && [.string("failed")].contains(json) { return .failed(try String.coder.parse(json: json)) }
                if json.isString && [.string("skipped")].contains(json) { return .skipped(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .succeeded(let value): try String.coder.json(value)
                case .failed(let value): try String.coder.json(value)
                case .skipped(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.SetupConclusion {
    public enum Result: Hashable, Sendable, JSON.Coded {
        indirect case succeeded(String)
        indirect case failed(String)
        indirect case skipped(String)
        case other(JSON)
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.RunConclusion.Result {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("succeeded")].contains(json) { return .succeeded(try String.coder.parse(json: json)) }
                if json.isString && [.string("failed")].contains(json) { return .failed(try String.coder.parse(json: json)) }
                if json.isString && [.string("skipped")].contains(json) { return .skipped(try String.coder.parse(json: json)) }
                if json.isString && [.string("canceled")].contains(json) { return .canceled(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .succeeded(let value): try String.coder.json(value)
                case .failed(let value): try String.coder.json(value)
                case .skipped(let value): try String.coder.json(value)
                case .canceled(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.RunConclusion {
    public enum Result: Hashable, Sendable, JSON.Coded {
        indirect case succeeded(String)
        indirect case failed(String)
        indirect case skipped(String)
        indirect case canceled(String)
        case other(JSON)
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.Cancellation.Mode {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("cancel")].contains(json) { return .cancel(try String.coder.parse(json: json)) }
                if json.isString && [.string("stop")].contains(json) { return .stop(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .cancel(let value): try String.coder.json(value)
                case .stop(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.Cancellation.RequestedBy.Staff.StaffValue {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.Cancellation.RequestedBy.Staff {
    public enum StaffValue: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.Cancellation.RequestedBy {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["staff"] == .bool(true) {
                    return .staff(try VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.Cancellation.RequestedBy.Staff.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["userId"]) {
                    return .userId(try VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.Cancellation.RequestedBy.UserId.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .userId(let value): try VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.Cancellation.RequestedBy.UserId.coder.json(value)
                case .staff(let value): try VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.Cancellation.RequestedBy.Staff.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.Cancellation.RequestedBy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserId: Hashable, Sendable, JSON.Coded {
        @Named("userId")
        public var userId: String

        public init(userId: String) {
            self.userId = userId
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.Cancellation.RequestedBy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Staff: Hashable, Sendable, JSON.Coded {
        public let staff: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.Cancellation.RequestedBy.Staff.StaffValue

        public init() {
            self.staff = .`true`
        }

        private init(staff: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.Cancellation.RequestedBy.Staff.StaffValue) {
            self.staff = staff
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.Cancellation.RaisedToStop.RaisedBy.Staff.StaffValue {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.Cancellation.RaisedToStop.RaisedBy.Staff {
    public enum StaffValue: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.Cancellation.RaisedToStop.RaisedBy {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["staff"] == .bool(true) {
                    return .staff(try VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.Cancellation.RaisedToStop.RaisedBy.Staff.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["userId"]) {
                    return .userId(try VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.Cancellation.RaisedToStop.RaisedBy.UserId.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .userId(let value): try VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.Cancellation.RaisedToStop.RaisedBy.UserId.coder.json(value)
                case .staff(let value): try VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.Cancellation.RaisedToStop.RaisedBy.Staff.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.Cancellation.RaisedToStop.RaisedBy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserId: Hashable, Sendable, JSON.Coded {
        @Named("userId")
        public var userId: String

        public init(userId: String) {
            self.userId = userId
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.Cancellation.RaisedToStop.RaisedBy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Staff: Hashable, Sendable, JSON.Coded {
        public let staff: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.Cancellation.RaisedToStop.RaisedBy.Staff.StaffValue

        public init() {
            self.staff = .`true`
        }

        private init(staff: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.Cancellation.RaisedToStop.RaisedBy.Staff.StaffValue) {
            self.staff = staff
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.Cancellation.RaisedToStop {
    public enum RaisedBy: Hashable, Sendable, JSON.Coded {
        indirect case userId(VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.Cancellation.RaisedToStop.RaisedBy.UserId)
        indirect case staff(VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.Cancellation.RaisedToStop.RaisedBy.Staff)
        case other(JSON)
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.Cancellation {
    public enum Mode: Hashable, Sendable, JSON.Coded {
        indirect case cancel(String)
        indirect case stop(String)
        case other(JSON)
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.Cancellation {
    public enum RequestedBy: Hashable, Sendable, JSON.Coded {
        indirect case userId(VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.Cancellation.RequestedBy.UserId)
        indirect case staff(VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.Cancellation.RequestedBy.Staff)
        case other(JSON)
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.Cancellation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RaisedToStop: Hashable, Sendable, JSON.Coded {
        @Named("raisedAt")
        public var raisedAt: Double
        @Named("raisedBy")
        public var raisedBy: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.Cancellation.RaisedToStop.RaisedBy

        public init(raisedAt: Double, raisedBy: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.Cancellation.RaisedToStop.RaisedBy) {
            self.raisedAt = raisedAt
            self.raisedBy = raisedBy
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.Status {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("new")].contains(json) { return .new(try String.coder.parse(json: json)) }
                if json.isString && [.string("awaiting_admission")].contains(json) { return .awaitingAdmission(try String.coder.parse(json: json)) }
                if json.isString && [.string("awaiting_approval")].contains(json) { return .awaitingApproval(try String.coder.parse(json: json)) }
                if json.isString && [.string("skipped")].contains(json) { return .skipped(try String.coder.parse(json: json)) }
                if json.isString && [.string("bootstrapping")].contains(json) { return .bootstrapping(try String.coder.parse(json: json)) }
                if json.isString && [.string("bootstrapping_failed")].contains(json) { return .bootstrappingFailed(try String.coder.parse(json: json)) }
                if json.isString && [.string("snapshotted")].contains(json) { return .snapshotted(try String.coder.parse(json: json)) }
                if json.isString && [.string("sandbox_named")].contains(json) { return .sandboxNamed(try String.coder.parse(json: json)) }
                if json.isString && [.string("jobs_on_hive_clone_dispatched")].contains(json) { return .jobsOnHiveCloneDispatched(try String.coder.parse(json: json)) }
                if json.isString && [.string("jobs_on_hive_dispatched")].contains(json) { return .jobsOnHiveDispatched(try String.coder.parse(json: json)) }
                if json.isString && [.string("jobs_on_hive_completed")].contains(json) { return .jobsOnHiveCompleted(try String.coder.parse(json: json)) }
                if json.isString && [.string("jobs_on_hive_failed")].contains(json) { return .jobsOnHiveFailed(try String.coder.parse(json: json)) }
                if json.isString && [.string("awaiting_jobs")].contains(json) { return .awaitingJobs(try String.coder.parse(json: json)) }
                if json.isString && [.string("completed")].contains(json) { return .completed(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .new(let value): try String.coder.json(value)
                case .awaitingAdmission(let value): try String.coder.json(value)
                case .awaitingApproval(let value): try String.coder.json(value)
                case .skipped(let value): try String.coder.json(value)
                case .bootstrapping(let value): try String.coder.json(value)
                case .bootstrappingFailed(let value): try String.coder.json(value)
                case .snapshotted(let value): try String.coder.json(value)
                case .sandboxNamed(let value): try String.coder.json(value)
                case .jobsOnHiveCloneDispatched(let value): try String.coder.json(value)
                case .jobsOnHiveDispatched(let value): try String.coder.json(value)
                case .jobsOnHiveCompleted(let value): try String.coder.json(value)
                case .jobsOnHiveFailed(let value): try String.coder.json(value)
                case .awaitingJobs(let value): try String.coder.json(value)
                case .completed(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts {
    public enum Source: Hashable, Sendable, JSON.Coded {
        indirect case vercelCi(VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.Source.VercelCi)
        indirect case vercelNativeChecks(VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.Source.VercelNativeChecks)
        case other(JSON)
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Skipped: Hashable, Sendable, JSON.Coded {
        public var reason: String

        public init(reason: String) {
            self.reason = reason
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BootstrappingStarted: Hashable, Sendable, JSON.Coded {
        @Named("startedAt")
        public var startedAt: Double

        public init(startedAt: Double) {
            self.startedAt = startedAt
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BootstrappingFailed: Hashable, Sendable, JSON.Coded {
        public var reason: String

        public init(reason: String) {
            self.reason = reason
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxSnapshotted: Hashable, Sendable, JSON.Coded {
        @Named("sandboxSnapshotId")
        public var sandboxSnapshotId: String
        @Named("workingDirectory")
        public var workingDirectory: String
        @Named("snapshottedAt")
        public var snapshottedAt: Double?

        public init(sandboxSnapshotId: String, workingDirectory: String, snapshottedAt: Double? = nil) {
            self.sandboxSnapshotId = sandboxSnapshotId
            self.workingDirectory = workingDirectory
            self.snapshottedAt = snapshottedAt
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxNamed: Hashable, Sendable, JSON.Coded {
        @Named("sandboxName")
        public var sandboxName: String
        @Named("workingDirectory")
        public var workingDirectory: String
        @Named("readyAt")
        public var readyAt: Double?

        public init(sandboxName: String, workingDirectory: String, readyAt: Double? = nil) {
            self.sandboxName = sandboxName
            self.workingDirectory = workingDirectory
            self.readyAt = readyAt
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JobDefinitionsCreated: Hashable, Sendable, JSON.Coded {
        public var names: [String]
        public var source: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.JobDefinitionsCreated.Source?
        @Named("scheduledAt")
        public var scheduledAt: Double?

        public init(names: [String], source: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.JobDefinitionsCreated.Source? = nil, scheduledAt: Double? = nil) {
            self.names = names
            self.source = source
            self.scheduledAt = scheduledAt
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Completed: Hashable, Sendable, JSON.Coded {
        @Named("completedAt")
        public var completedAt: Double
        public var conclusion: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.Completed.Conclusion?

        public init(completedAt: Double, conclusion: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.Completed.Conclusion? = nil) {
            self.completedAt = completedAt
            self.conclusion = conclusion
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetupConclusion: Hashable, Sendable, JSON.Coded {
        public var result: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.SetupConclusion.Result

        public init(result: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.SetupConclusion.Result) {
            self.result = result
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunConclusion: Hashable, Sendable, JSON.Coded {
        public var result: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.RunConclusion.Result

        public init(result: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.RunConclusion.Result) {
            self.result = result
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cancellation: Hashable, Sendable, JSON.Coded {
        public var mode: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.Cancellation.Mode
        @Named("requestedAt")
        public var requestedAt: Double
        @Named("requestedBy")
        public var requestedBy: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.Cancellation.RequestedBy
        @Named("raisedToStop")
        public var raisedToStop: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.Cancellation.RaisedToStop?

        public init(
            mode: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.Cancellation.Mode,
            requestedAt: Double,
            requestedBy: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.Cancellation.RequestedBy,
            raisedToStop: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.Cancellation.RaisedToStop? = nil
        ) {
            self.mode = mode
            self.requestedAt = requestedAt
            self.requestedBy = requestedBy
            self.raisedToStop = raisedToStop
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts {
    public enum Status: Hashable, Sendable, JSON.Coded {
        indirect case new(String)
        indirect case awaitingAdmission(String)
        indirect case awaitingApproval(String)
        indirect case skipped(String)
        indirect case bootstrapping(String)
        indirect case bootstrappingFailed(String)
        indirect case snapshotted(String)
        indirect case sandboxNamed(String)
        indirect case jobsOnHiveCloneDispatched(String)
        indirect case jobsOnHiveDispatched(String)
        indirect case jobsOnHiveCompleted(String)
        indirect case jobsOnHiveFailed(String)
        indirect case awaitingJobs(String)
        indirect case completed(String)
        case other(JSON)
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Attempts: Hashable, Sendable, JSON.Coded {
        @Named("invocationId")
        public var invocationId: String
        public var attempt: Double
        @Named("teamId")
        public var teamId: String
        public var source: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.Source
        @Named("createdAt")
        public var createdAt: Double
        @Named("repositoryKey")
        public var repositoryKey: String
        public var ref: String
        @Named("commitSha")
        public var commitSha: String
        public var status: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.Status
        public var skipped: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.Skipped?
        @Named("bootstrappingStarted")
        public var bootstrappingStarted: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.BootstrappingStarted?
        @Named("bootstrappingFailed")
        public var bootstrappingFailed: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.BootstrappingFailed?
        @Named("sandboxSnapshotted")
        public var sandboxSnapshotted: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.SandboxSnapshotted?
        @Named("sandboxNamed")
        public var sandboxNamed: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.SandboxNamed?
        @Named("jobDefinitionsCreated")
        public var jobDefinitionsCreated: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.JobDefinitionsCreated?
        public var completed: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.Completed?
        @Named("setupConclusion")
        public var setupConclusion: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.SetupConclusion?
        @Named("runConclusion")
        public var runConclusion: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.RunConclusion?
        public var cancellation: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.Cancellation?

        public init(
            invocationId: String,
            attempt: Double,
            teamId: String,
            source: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.Source,
            createdAt: Double,
            repositoryKey: String,
            ref: String,
            commitSha: String,
            status: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.Status,
            skipped: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.Skipped? = nil,
            bootstrappingStarted: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.BootstrappingStarted? = nil,
            bootstrappingFailed: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.BootstrappingFailed? = nil,
            sandboxSnapshotted: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.SandboxSnapshotted? = nil,
            sandboxNamed: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.SandboxNamed? = nil,
            jobDefinitionsCreated: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.JobDefinitionsCreated? = nil,
            completed: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.Completed? = nil,
            setupConclusion: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.SetupConclusion? = nil,
            runConclusion: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.RunConclusion? = nil,
            cancellation: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.List.Attempts.Cancellation? = nil
        ) {
            self.invocationId = invocationId
            self.attempt = attempt
            self.teamId = teamId
            self.source = source
            self.createdAt = createdAt
            self.repositoryKey = repositoryKey
            self.ref = ref
            self.commitSha = commitSha
            self.status = status
            self.skipped = skipped
            self.bootstrappingStarted = bootstrappingStarted
            self.bootstrappingFailed = bootstrappingFailed
            self.sandboxSnapshotted = sandboxSnapshotted
            self.sandboxNamed = sandboxNamed
            self.jobDefinitionsCreated = jobDefinitionsCreated
            self.completed = completed
            self.setupConclusion = setupConclusion
            self.runConclusion = runConclusion
            self.cancellation = cancellation
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.Source.VercelCi.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.Source.VercelCi {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vercelCi = "vercel-ci"
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.Source.VercelNativeChecks.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.Source.VercelNativeChecks {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vercelNativeChecks = "vercel-native-checks"
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.Source {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("vercel-native-checks") {
                    return .vercelNativeChecks(try VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.Source.VercelNativeChecks.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("vercel-ci") {
                    return .vercelCi(try VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.Source.VercelCi.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .vercelCi(let value): try VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.Source.VercelCi.coder.json(value)
                case .vercelNativeChecks(let value): try VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.Source.VercelNativeChecks.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VercelCi: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.Source.VercelCi.TypeValue

        public init() {
            self.type = .vercelCi
        }

        private init(type: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.Source.VercelCi.TypeValue) {
            self.type = type
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VercelNativeChecks: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.Source.VercelNativeChecks.TypeValue
        @Named("deploymentId")
        public var deploymentId: String
        @Named("projectId")
        public var projectId: String
        @Named("deploymentTargetSlug")
        public var deploymentTargetSlug: String

        public init(deploymentId: String, projectId: String, deploymentTargetSlug: String) {
            self.deploymentId = deploymentId
            self.projectId = projectId
            self.deploymentTargetSlug = deploymentTargetSlug
            self.type = .vercelNativeChecks
        }

        private init(
            type: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.Source.VercelNativeChecks.TypeValue,
            deploymentId: String,
            projectId: String,
            deploymentTargetSlug: String
        ) {
            self.type = type
            self.deploymentId = deploymentId
            self.projectId = projectId
            self.deploymentTargetSlug = deploymentTargetSlug
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.JobDefinitionsCreated.Source {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("turbo-json")].contains(json) { return .turboJson(try String.coder.parse(json: json)) }
                if json.isString && [.string("vercel-ci-config")].contains(json) { return .vercelCiConfig(try String.coder.parse(json: json)) }
                if json.isString && [.string("project-settings")].contains(json) { return .projectSettings(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .turboJson(let value): try String.coder.json(value)
                case .vercelCiConfig(let value): try String.coder.json(value)
                case .projectSettings(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.JobDefinitionsCreated {
    public enum Source: Hashable, Sendable, JSON.Coded {
        indirect case turboJson(String)
        indirect case vercelCiConfig(String)
        indirect case projectSettings(String)
        case other(JSON)
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.Completed.Conclusion {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("succeeded")].contains(json) { return .succeeded(try String.coder.parse(json: json)) }
                if json.isString && [.string("failed")].contains(json) { return .failed(try String.coder.parse(json: json)) }
                if json.isString && [.string("skipped")].contains(json) { return .skipped(try String.coder.parse(json: json)) }
                if json.isString && [.string("canceled")].contains(json) { return .canceled(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .succeeded(let value): try String.coder.json(value)
                case .failed(let value): try String.coder.json(value)
                case .skipped(let value): try String.coder.json(value)
                case .canceled(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.Completed {
    public enum Conclusion: Hashable, Sendable, JSON.Coded {
        indirect case succeeded(String)
        indirect case failed(String)
        indirect case skipped(String)
        indirect case canceled(String)
        case other(JSON)
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.SetupConclusion.Result {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("succeeded")].contains(json) { return .succeeded(try String.coder.parse(json: json)) }
                if json.isString && [.string("failed")].contains(json) { return .failed(try String.coder.parse(json: json)) }
                if json.isString && [.string("skipped")].contains(json) { return .skipped(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .succeeded(let value): try String.coder.json(value)
                case .failed(let value): try String.coder.json(value)
                case .skipped(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.SetupConclusion {
    public enum Result: Hashable, Sendable, JSON.Coded {
        indirect case succeeded(String)
        indirect case failed(String)
        indirect case skipped(String)
        case other(JSON)
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.RunConclusion.Result {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("succeeded")].contains(json) { return .succeeded(try String.coder.parse(json: json)) }
                if json.isString && [.string("failed")].contains(json) { return .failed(try String.coder.parse(json: json)) }
                if json.isString && [.string("skipped")].contains(json) { return .skipped(try String.coder.parse(json: json)) }
                if json.isString && [.string("canceled")].contains(json) { return .canceled(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .succeeded(let value): try String.coder.json(value)
                case .failed(let value): try String.coder.json(value)
                case .skipped(let value): try String.coder.json(value)
                case .canceled(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.RunConclusion {
    public enum Result: Hashable, Sendable, JSON.Coded {
        indirect case succeeded(String)
        indirect case failed(String)
        indirect case skipped(String)
        indirect case canceled(String)
        case other(JSON)
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.Cancellation.Mode {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("cancel")].contains(json) { return .cancel(try String.coder.parse(json: json)) }
                if json.isString && [.string("stop")].contains(json) { return .stop(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .cancel(let value): try String.coder.json(value)
                case .stop(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.Cancellation.RequestedBy.Staff.StaffValue {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.Cancellation.RequestedBy.Staff {
    public enum StaffValue: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.Cancellation.RequestedBy {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["staff"] == .bool(true) {
                    return .staff(try VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.Cancellation.RequestedBy.Staff.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["userId"]) {
                    return .userId(try VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.Cancellation.RequestedBy.UserId.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .userId(let value): try VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.Cancellation.RequestedBy.UserId.coder.json(value)
                case .staff(let value): try VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.Cancellation.RequestedBy.Staff.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.Cancellation.RequestedBy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserId: Hashable, Sendable, JSON.Coded {
        @Named("userId")
        public var userId: String

        public init(userId: String) {
            self.userId = userId
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.Cancellation.RequestedBy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Staff: Hashable, Sendable, JSON.Coded {
        public let staff: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.Cancellation.RequestedBy.Staff.StaffValue

        public init() {
            self.staff = .`true`
        }

        private init(staff: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.Cancellation.RequestedBy.Staff.StaffValue) {
            self.staff = staff
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.Cancellation.RaisedToStop.RaisedBy.Staff.StaffValue {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.Cancellation.RaisedToStop.RaisedBy.Staff {
    public enum StaffValue: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.Cancellation.RaisedToStop.RaisedBy {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["staff"] == .bool(true) {
                    return .staff(try VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.Cancellation.RaisedToStop.RaisedBy.Staff.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["userId"]) {
                    return .userId(try VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.Cancellation.RaisedToStop.RaisedBy.UserId.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .userId(let value): try VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.Cancellation.RaisedToStop.RaisedBy.UserId.coder.json(value)
                case .staff(let value): try VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.Cancellation.RaisedToStop.RaisedBy.Staff.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.Cancellation.RaisedToStop.RaisedBy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserId: Hashable, Sendable, JSON.Coded {
        @Named("userId")
        public var userId: String

        public init(userId: String) {
            self.userId = userId
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.Cancellation.RaisedToStop.RaisedBy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Staff: Hashable, Sendable, JSON.Coded {
        public let staff: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.Cancellation.RaisedToStop.RaisedBy.Staff.StaffValue

        public init() {
            self.staff = .`true`
        }

        private init(staff: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.Cancellation.RaisedToStop.RaisedBy.Staff.StaffValue) {
            self.staff = staff
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.Cancellation.RaisedToStop {
    public enum RaisedBy: Hashable, Sendable, JSON.Coded {
        indirect case userId(VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.Cancellation.RaisedToStop.RaisedBy.UserId)
        indirect case staff(VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.Cancellation.RaisedToStop.RaisedBy.Staff)
        case other(JSON)
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.Cancellation {
    public enum Mode: Hashable, Sendable, JSON.Coded {
        indirect case cancel(String)
        indirect case stop(String)
        case other(JSON)
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.Cancellation {
    public enum RequestedBy: Hashable, Sendable, JSON.Coded {
        indirect case userId(VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.Cancellation.RequestedBy.UserId)
        indirect case staff(VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.Cancellation.RequestedBy.Staff)
        case other(JSON)
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.Cancellation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RaisedToStop: Hashable, Sendable, JSON.Coded {
        @Named("raisedAt")
        public var raisedAt: Double
        @Named("raisedBy")
        public var raisedBy: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.Cancellation.RaisedToStop.RaisedBy

        public init(raisedAt: Double, raisedBy: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.Cancellation.RaisedToStop.RaisedBy) {
            self.raisedAt = raisedAt
            self.raisedBy = raisedBy
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.Status {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("new")].contains(json) { return .new(try String.coder.parse(json: json)) }
                if json.isString && [.string("awaiting_admission")].contains(json) { return .awaitingAdmission(try String.coder.parse(json: json)) }
                if json.isString && [.string("awaiting_approval")].contains(json) { return .awaitingApproval(try String.coder.parse(json: json)) }
                if json.isString && [.string("skipped")].contains(json) { return .skipped(try String.coder.parse(json: json)) }
                if json.isString && [.string("bootstrapping")].contains(json) { return .bootstrapping(try String.coder.parse(json: json)) }
                if json.isString && [.string("bootstrapping_failed")].contains(json) { return .bootstrappingFailed(try String.coder.parse(json: json)) }
                if json.isString && [.string("snapshotted")].contains(json) { return .snapshotted(try String.coder.parse(json: json)) }
                if json.isString && [.string("sandbox_named")].contains(json) { return .sandboxNamed(try String.coder.parse(json: json)) }
                if json.isString && [.string("jobs_on_hive_clone_dispatched")].contains(json) { return .jobsOnHiveCloneDispatched(try String.coder.parse(json: json)) }
                if json.isString && [.string("jobs_on_hive_dispatched")].contains(json) { return .jobsOnHiveDispatched(try String.coder.parse(json: json)) }
                if json.isString && [.string("jobs_on_hive_completed")].contains(json) { return .jobsOnHiveCompleted(try String.coder.parse(json: json)) }
                if json.isString && [.string("jobs_on_hive_failed")].contains(json) { return .jobsOnHiveFailed(try String.coder.parse(json: json)) }
                if json.isString && [.string("awaiting_jobs")].contains(json) { return .awaitingJobs(try String.coder.parse(json: json)) }
                if json.isString && [.string("completed")].contains(json) { return .completed(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .new(let value): try String.coder.json(value)
                case .awaitingAdmission(let value): try String.coder.json(value)
                case .awaitingApproval(let value): try String.coder.json(value)
                case .skipped(let value): try String.coder.json(value)
                case .bootstrapping(let value): try String.coder.json(value)
                case .bootstrappingFailed(let value): try String.coder.json(value)
                case .snapshotted(let value): try String.coder.json(value)
                case .sandboxNamed(let value): try String.coder.json(value)
                case .jobsOnHiveCloneDispatched(let value): try String.coder.json(value)
                case .jobsOnHiveDispatched(let value): try String.coder.json(value)
                case .jobsOnHiveCompleted(let value): try String.coder.json(value)
                case .jobsOnHiveFailed(let value): try String.coder.json(value)
                case .awaitingJobs(let value): try String.coder.json(value)
                case .completed(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation {
    public enum Source: Hashable, Sendable, JSON.Coded {
        indirect case vercelCi(VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.Source.VercelCi)
        indirect case vercelNativeChecks(VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.Source.VercelNativeChecks)
        case other(JSON)
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Skipped: Hashable, Sendable, JSON.Coded {
        public var reason: String

        public init(reason: String) {
            self.reason = reason
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BootstrappingStarted: Hashable, Sendable, JSON.Coded {
        @Named("startedAt")
        public var startedAt: Double

        public init(startedAt: Double) {
            self.startedAt = startedAt
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BootstrappingFailed: Hashable, Sendable, JSON.Coded {
        public var reason: String

        public init(reason: String) {
            self.reason = reason
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxSnapshotted: Hashable, Sendable, JSON.Coded {
        @Named("sandboxSnapshotId")
        public var sandboxSnapshotId: String
        @Named("workingDirectory")
        public var workingDirectory: String
        @Named("snapshottedAt")
        public var snapshottedAt: Double?

        public init(sandboxSnapshotId: String, workingDirectory: String, snapshottedAt: Double? = nil) {
            self.sandboxSnapshotId = sandboxSnapshotId
            self.workingDirectory = workingDirectory
            self.snapshottedAt = snapshottedAt
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxNamed: Hashable, Sendable, JSON.Coded {
        @Named("sandboxName")
        public var sandboxName: String
        @Named("workingDirectory")
        public var workingDirectory: String
        @Named("readyAt")
        public var readyAt: Double?

        public init(sandboxName: String, workingDirectory: String, readyAt: Double? = nil) {
            self.sandboxName = sandboxName
            self.workingDirectory = workingDirectory
            self.readyAt = readyAt
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JobDefinitionsCreated: Hashable, Sendable, JSON.Coded {
        public var names: [String]
        public var source: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.JobDefinitionsCreated.Source?
        @Named("scheduledAt")
        public var scheduledAt: Double?

        public init(names: [String], source: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.JobDefinitionsCreated.Source? = nil, scheduledAt: Double? = nil) {
            self.names = names
            self.source = source
            self.scheduledAt = scheduledAt
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Completed: Hashable, Sendable, JSON.Coded {
        @Named("completedAt")
        public var completedAt: Double
        public var conclusion: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.Completed.Conclusion?

        public init(completedAt: Double, conclusion: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.Completed.Conclusion? = nil) {
            self.completedAt = completedAt
            self.conclusion = conclusion
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetupConclusion: Hashable, Sendable, JSON.Coded {
        public var result: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.SetupConclusion.Result

        public init(result: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.SetupConclusion.Result) {
            self.result = result
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunConclusion: Hashable, Sendable, JSON.Coded {
        public var result: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.RunConclusion.Result

        public init(result: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.RunConclusion.Result) {
            self.result = result
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cancellation: Hashable, Sendable, JSON.Coded {
        public var mode: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.Cancellation.Mode
        @Named("requestedAt")
        public var requestedAt: Double
        @Named("requestedBy")
        public var requestedBy: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.Cancellation.RequestedBy
        @Named("raisedToStop")
        public var raisedToStop: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.Cancellation.RaisedToStop?

        public init(
            mode: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.Cancellation.Mode,
            requestedAt: Double,
            requestedBy: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.Cancellation.RequestedBy,
            raisedToStop: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.Cancellation.RaisedToStop? = nil
        ) {
            self.mode = mode
            self.requestedAt = requestedAt
            self.requestedBy = requestedBy
            self.raisedToStop = raisedToStop
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation {
    public enum Status: Hashable, Sendable, JSON.Coded {
        indirect case new(String)
        indirect case awaitingAdmission(String)
        indirect case awaitingApproval(String)
        indirect case skipped(String)
        indirect case bootstrapping(String)
        indirect case bootstrappingFailed(String)
        indirect case snapshotted(String)
        indirect case sandboxNamed(String)
        indirect case jobsOnHiveCloneDispatched(String)
        indirect case jobsOnHiveDispatched(String)
        indirect case jobsOnHiveCompleted(String)
        indirect case jobsOnHiveFailed(String)
        indirect case awaitingJobs(String)
        indirect case completed(String)
        case other(JSON)
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Invocation: Hashable, Sendable, JSON.Coded {
        @Named("invocationId")
        public var invocationId: String
        public var attempt: Double
        @Named("teamId")
        public var teamId: String
        public var source: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.Source
        @Named("createdAt")
        public var createdAt: Double
        @Named("repositoryKey")
        public var repositoryKey: String
        public var ref: String
        @Named("commitSha")
        public var commitSha: String
        public var status: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.Status
        public var skipped: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.Skipped?
        @Named("bootstrappingStarted")
        public var bootstrappingStarted: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.BootstrappingStarted?
        @Named("bootstrappingFailed")
        public var bootstrappingFailed: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.BootstrappingFailed?
        @Named("sandboxSnapshotted")
        public var sandboxSnapshotted: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.SandboxSnapshotted?
        @Named("sandboxNamed")
        public var sandboxNamed: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.SandboxNamed?
        @Named("jobDefinitionsCreated")
        public var jobDefinitionsCreated: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.JobDefinitionsCreated?
        public var completed: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.Completed?
        @Named("setupConclusion")
        public var setupConclusion: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.SetupConclusion?
        @Named("runConclusion")
        public var runConclusion: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.RunConclusion?
        public var cancellation: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.Cancellation?

        public init(
            invocationId: String,
            attempt: Double,
            teamId: String,
            source: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.Source,
            createdAt: Double,
            repositoryKey: String,
            ref: String,
            commitSha: String,
            status: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.Status,
            skipped: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.Skipped? = nil,
            bootstrappingStarted: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.BootstrappingStarted? = nil,
            bootstrappingFailed: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.BootstrappingFailed? = nil,
            sandboxSnapshotted: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.SandboxSnapshotted? = nil,
            sandboxNamed: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.SandboxNamed? = nil,
            jobDefinitionsCreated: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.JobDefinitionsCreated? = nil,
            completed: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.Completed? = nil,
            setupConclusion: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.SetupConclusion? = nil,
            runConclusion: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.RunConclusion? = nil,
            cancellation: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Get.Invocation.Cancellation? = nil
        ) {
            self.invocationId = invocationId
            self.attempt = attempt
            self.teamId = teamId
            self.source = source
            self.createdAt = createdAt
            self.repositoryKey = repositoryKey
            self.ref = ref
            self.commitSha = commitSha
            self.status = status
            self.skipped = skipped
            self.bootstrappingStarted = bootstrappingStarted
            self.bootstrappingFailed = bootstrappingFailed
            self.sandboxSnapshotted = sandboxSnapshotted
            self.sandboxNamed = sandboxNamed
            self.jobDefinitionsCreated = jobDefinitionsCreated
            self.completed = completed
            self.setupConclusion = setupConclusion
            self.runConclusion = runConclusion
            self.cancellation = cancellation
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Cancel.Cancellation.Mode {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("cancel")].contains(json) { return .cancel(try String.coder.parse(json: json)) }
                if json.isString && [.string("stop")].contains(json) { return .stop(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .cancel(let value): try String.coder.json(value)
                case .stop(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Cancel.Cancellation.RequestedBy.Staff.StaffValue {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Cancel.Cancellation.RequestedBy.Staff {
    public enum StaffValue: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Cancel.Cancellation.RequestedBy {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["staff"] == .bool(true) {
                    return .staff(try VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Cancel.Cancellation.RequestedBy.Staff.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["userId"]) {
                    return .userId(try VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Cancel.Cancellation.RequestedBy.UserId.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .userId(let value): try VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Cancel.Cancellation.RequestedBy.UserId.coder.json(value)
                case .staff(let value): try VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Cancel.Cancellation.RequestedBy.Staff.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Cancel.Cancellation.RequestedBy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserId: Hashable, Sendable, JSON.Coded {
        @Named("userId")
        public var userId: String

        public init(userId: String) {
            self.userId = userId
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Cancel.Cancellation.RequestedBy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Staff: Hashable, Sendable, JSON.Coded {
        public let staff: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Cancel.Cancellation.RequestedBy.Staff.StaffValue

        public init() {
            self.staff = .`true`
        }

        private init(staff: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Cancel.Cancellation.RequestedBy.Staff.StaffValue) {
            self.staff = staff
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Cancel.Cancellation.RaisedToStop.RaisedBy.Staff.StaffValue {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Cancel.Cancellation.RaisedToStop.RaisedBy.Staff {
    public enum StaffValue: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Cancel.Cancellation.RaisedToStop.RaisedBy {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["staff"] == .bool(true) {
                    return .staff(try VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Cancel.Cancellation.RaisedToStop.RaisedBy.Staff.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["userId"]) {
                    return .userId(try VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Cancel.Cancellation.RaisedToStop.RaisedBy.UserId.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .userId(let value): try VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Cancel.Cancellation.RaisedToStop.RaisedBy.UserId.coder.json(value)
                case .staff(let value): try VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Cancel.Cancellation.RaisedToStop.RaisedBy.Staff.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Cancel.Cancellation.RaisedToStop.RaisedBy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserId: Hashable, Sendable, JSON.Coded {
        @Named("userId")
        public var userId: String

        public init(userId: String) {
            self.userId = userId
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Cancel.Cancellation.RaisedToStop.RaisedBy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Staff: Hashable, Sendable, JSON.Coded {
        public let staff: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Cancel.Cancellation.RaisedToStop.RaisedBy.Staff.StaffValue

        public init() {
            self.staff = .`true`
        }

        private init(staff: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Cancel.Cancellation.RaisedToStop.RaisedBy.Staff.StaffValue) {
            self.staff = staff
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Cancel.Cancellation.RaisedToStop {
    public enum RaisedBy: Hashable, Sendable, JSON.Coded {
        indirect case userId(VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Cancel.Cancellation.RaisedToStop.RaisedBy.UserId)
        indirect case staff(VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Cancel.Cancellation.RaisedToStop.RaisedBy.Staff)
        case other(JSON)
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Cancel.Cancellation {
    public enum Mode: Hashable, Sendable, JSON.Coded {
        indirect case cancel(String)
        indirect case stop(String)
        case other(JSON)
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Cancel.Cancellation {
    public enum RequestedBy: Hashable, Sendable, JSON.Coded {
        indirect case userId(VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Cancel.Cancellation.RequestedBy.UserId)
        indirect case staff(VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Cancel.Cancellation.RequestedBy.Staff)
        case other(JSON)
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Cancel.Cancellation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RaisedToStop: Hashable, Sendable, JSON.Coded {
        @Named("raisedAt")
        public var raisedAt: Double
        @Named("raisedBy")
        public var raisedBy: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Cancel.Cancellation.RaisedToStop.RaisedBy

        public init(raisedAt: Double, raisedBy: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Cancel.Cancellation.RaisedToStop.RaisedBy) {
            self.raisedAt = raisedAt
            self.raisedBy = raisedBy
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Cancel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cancellation: Hashable, Sendable, JSON.Coded {
        public var mode: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Cancel.Cancellation.Mode
        @Named("requestedAt")
        public var requestedAt: Double
        @Named("requestedBy")
        public var requestedBy: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Cancel.Cancellation.RequestedBy
        @Named("raisedToStop")
        public var raisedToStop: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Cancel.Cancellation.RaisedToStop?

        public init(
            mode: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Cancel.Cancellation.Mode,
            requestedAt: Double,
            requestedBy: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Cancel.Cancellation.RequestedBy,
            raisedToStop: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Cancel.Cancellation.RaisedToStop? = nil
        ) {
            self.mode = mode
            self.requestedAt = requestedAt
            self.requestedBy = requestedBy
            self.raisedToStop = raisedToStop
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Stop.Cancellation.Mode {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("cancel")].contains(json) { return .cancel(try String.coder.parse(json: json)) }
                if json.isString && [.string("stop")].contains(json) { return .stop(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .cancel(let value): try String.coder.json(value)
                case .stop(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Stop.Cancellation.RequestedBy.Staff.StaffValue {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Stop.Cancellation.RequestedBy.Staff {
    public enum StaffValue: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Stop.Cancellation.RequestedBy {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["staff"] == .bool(true) {
                    return .staff(try VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Stop.Cancellation.RequestedBy.Staff.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["userId"]) {
                    return .userId(try VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Stop.Cancellation.RequestedBy.UserId.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .userId(let value): try VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Stop.Cancellation.RequestedBy.UserId.coder.json(value)
                case .staff(let value): try VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Stop.Cancellation.RequestedBy.Staff.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Stop.Cancellation.RequestedBy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserId: Hashable, Sendable, JSON.Coded {
        @Named("userId")
        public var userId: String

        public init(userId: String) {
            self.userId = userId
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Stop.Cancellation.RequestedBy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Staff: Hashable, Sendable, JSON.Coded {
        public let staff: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Stop.Cancellation.RequestedBy.Staff.StaffValue

        public init() {
            self.staff = .`true`
        }

        private init(staff: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Stop.Cancellation.RequestedBy.Staff.StaffValue) {
            self.staff = staff
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Stop.Cancellation.RaisedToStop.RaisedBy.Staff.StaffValue {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Stop.Cancellation.RaisedToStop.RaisedBy.Staff {
    public enum StaffValue: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Stop.Cancellation.RaisedToStop.RaisedBy {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["staff"] == .bool(true) {
                    return .staff(try VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Stop.Cancellation.RaisedToStop.RaisedBy.Staff.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["userId"]) {
                    return .userId(try VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Stop.Cancellation.RaisedToStop.RaisedBy.UserId.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .userId(let value): try VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Stop.Cancellation.RaisedToStop.RaisedBy.UserId.coder.json(value)
                case .staff(let value): try VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Stop.Cancellation.RaisedToStop.RaisedBy.Staff.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Stop.Cancellation.RaisedToStop.RaisedBy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserId: Hashable, Sendable, JSON.Coded {
        @Named("userId")
        public var userId: String

        public init(userId: String) {
            self.userId = userId
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Stop.Cancellation.RaisedToStop.RaisedBy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Staff: Hashable, Sendable, JSON.Coded {
        public let staff: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Stop.Cancellation.RaisedToStop.RaisedBy.Staff.StaffValue

        public init() {
            self.staff = .`true`
        }

        private init(staff: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Stop.Cancellation.RaisedToStop.RaisedBy.Staff.StaffValue) {
            self.staff = staff
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Stop.Cancellation.RaisedToStop {
    public enum RaisedBy: Hashable, Sendable, JSON.Coded {
        indirect case userId(VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Stop.Cancellation.RaisedToStop.RaisedBy.UserId)
        indirect case staff(VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Stop.Cancellation.RaisedToStop.RaisedBy.Staff)
        case other(JSON)
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Stop.Cancellation {
    public enum Mode: Hashable, Sendable, JSON.Coded {
        indirect case cancel(String)
        indirect case stop(String)
        case other(JSON)
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Stop.Cancellation {
    public enum RequestedBy: Hashable, Sendable, JSON.Coded {
        indirect case userId(VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Stop.Cancellation.RequestedBy.UserId)
        indirect case staff(VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Stop.Cancellation.RequestedBy.Staff)
        case other(JSON)
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Stop.Cancellation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RaisedToStop: Hashable, Sendable, JSON.Coded {
        @Named("raisedAt")
        public var raisedAt: Double
        @Named("raisedBy")
        public var raisedBy: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Stop.Cancellation.RaisedToStop.RaisedBy

        public init(raisedAt: Double, raisedBy: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Stop.Cancellation.RaisedToStop.RaisedBy) {
            self.raisedAt = raisedAt
            self.raisedBy = raisedBy
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Stop {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cancellation: Hashable, Sendable, JSON.Coded {
        public var mode: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Stop.Cancellation.Mode
        @Named("requestedAt")
        public var requestedAt: Double
        @Named("requestedBy")
        public var requestedBy: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Stop.Cancellation.RequestedBy
        @Named("raisedToStop")
        public var raisedToStop: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Stop.Cancellation.RaisedToStop?

        public init(
            mode: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Stop.Cancellation.Mode,
            requestedAt: Double,
            requestedBy: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Stop.Cancellation.RequestedBy,
            raisedToStop: VercelContracts8.V1.VercelCi.Invocations.Attempts.Reply.Stop.Cancellation.RaisedToStop? = nil
        ) {
            self.mode = mode
            self.requestedAt = requestedAt
            self.requestedBy = requestedBy
            self.raisedToStop = raisedToStop
        }
    }
}
