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

extension VercelContracts10.V2.VercelCi {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Invocations: Invocations.Interface, Sendable {
        public protocol Interface {
            func list(_ query: VercelContracts10.V2.VercelCi.Invocations.Request.ListQuery) async throws(Vercel.Failure) -> VercelContracts10.V2.VercelCi.Invocations.Reply.List
        }
    }
}

extension VercelContracts10.V2.VercelCi.Invocations: HTTP.Interface {}

extension VercelContracts10.V2.VercelCi.Invocations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/vercel-ci/invocations"
        HTTP.Query.form(
            VercelContracts10.V2.VercelCi.Invocations.Request.ListQuery.self
        ).minimum(1, "status") { $0.status?.count }.minimum(1, "conclusion") { $0.conclusion?.count }.minimum(1, "source") {
            $0.source?.count
        }
    }
}

extension VercelContracts10.V2.VercelCi.Invocations {
    public enum Request {}
}

extension VercelContracts10.V2.VercelCi.Invocations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var provider: VercelContracts10.V2.VercelCi.Invocations.Request.ListQuery.Provider?
        public var repository: String?
        @Named("branchName")
        public var branchName: String?
        public var snapshot: String?
        public var status: [VercelContracts10.V2.VercelCi.Invocations.Request.ListQuery.Status]?
        public var conclusion: [VercelContracts10.V2.VercelCi.Invocations.Request.ListQuery.Conclusion]?
        public var source: [VercelContracts10.V2.VercelCi.Invocations.Request.ListQuery.Source]?
        @Named("authorGitHubId")
        public var authorGitHubId: String?
        public var author: String?
        @Named("createdAfter")
        public var createdAfter: Double?
        @Named("createdBefore")
        public var createdBefore: Double?
        public var limit: Double?
        public var cursor: String?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(
            provider: VercelContracts10.V2.VercelCi.Invocations.Request.ListQuery.Provider? = nil,
            repository: String? = nil,
            branchName: String? = nil,
            snapshot: String? = nil,
            status: [VercelContracts10.V2.VercelCi.Invocations.Request.ListQuery.Status]? = nil,
            conclusion: [VercelContracts10.V2.VercelCi.Invocations.Request.ListQuery.Conclusion]? = nil,
            source: [VercelContracts10.V2.VercelCi.Invocations.Request.ListQuery.Source]? = nil,
            authorGitHubId: String? = nil,
            author: String? = nil,
            createdAfter: Double? = nil,
            createdBefore: Double? = nil,
            limit: Double? = nil,
            cursor: String? = nil,
            teamId: String? = nil,
            slug: String? = nil
        ) {
            self.provider = provider
            self.repository = repository
            self.branchName = branchName
            self.snapshot = snapshot
            self.status = status
            self.conclusion = conclusion
            self.source = source
            self.authorGitHubId = authorGitHubId
            self.author = author
            self.createdAfter = createdAfter
            self.createdBefore = createdBefore
            self.limit = limit
            self.cursor = cursor
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts10.V2.VercelCi.Invocations {
    public enum Reply {}
}

extension VercelContracts10.V2.VercelCi.Invocations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var invocations: [VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations]
        public var repositories: JSON
        public var pagination: VercelContracts10.V2.VercelCi.Invocations.Reply.List.Pagination

        public init(invocations: [VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations], repositories: JSON, pagination: VercelContracts10.V2.VercelCi.Invocations.Reply.List.Pagination) {
            self.invocations = invocations
            self.repositories = repositories
            self.pagination = pagination
        }
    }
}

extension VercelContracts10.V2.VercelCi.Invocations.Request.ListQuery.Provider {
    public var description: String { rawValue }
}

extension VercelContracts10.V2.VercelCi.Invocations.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension VercelContracts10.V2.VercelCi.Invocations.Request.ListQuery.Conclusion {
    public var description: String { rawValue }
}

extension VercelContracts10.V2.VercelCi.Invocations.Request.ListQuery.Source {
    public var description: String { rawValue }
}

extension VercelContracts10.V2.VercelCi.Invocations.Request.ListQuery {
    public enum Provider: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case github
        case gitlab
        case bitbucket
        case vercel
        case cursorOrigin = "cursor-origin"
        case entire
    }
}

extension VercelContracts10.V2.VercelCi.Invocations.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case new
        case awaitingAdmission = "awaiting_admission"
        case awaitingApproval = "awaiting_approval"
        case skipped
        case bootstrapping
        case bootstrappingFailed = "bootstrapping_failed"
        case snapshotted
        case sandboxNamed = "sandbox_named"
        case jobsOnHiveCloneDispatched = "jobs_on_hive_clone_dispatched"
        case jobsOnHiveDispatched = "jobs_on_hive_dispatched"
        case jobsOnHiveCompleted = "jobs_on_hive_completed"
        case jobsOnHiveFailed = "jobs_on_hive_failed"
        case awaitingJobs = "awaiting_jobs"
        case completed
    }
}

extension VercelContracts10.V2.VercelCi.Invocations.Request.ListQuery {
    public enum Conclusion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case succeeded
        case failed
        case skipped
        case canceled
    }
}

extension VercelContracts10.V2.VercelCi.Invocations.Request.ListQuery {
    public enum Source: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case vercelCi = "vercel-ci"
        case vercelNativeChecks = "vercel-native-checks"
    }
}

extension VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.Source.VercelCi.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.Source.VercelCi {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vercelCi = "vercel-ci"
    }
}

extension VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.Source.VercelNativeChecks.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.Source.VercelNativeChecks {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vercelNativeChecks = "vercel-native-checks"
    }
}

extension VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.Source {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("vercel-native-checks") {
                    return .vercelNativeChecks(try VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.Source.VercelNativeChecks.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("vercel-ci") {
                    return .vercelCi(try VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.Source.VercelCi.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .vercelCi(let value): try VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.Source.VercelCi.coder.json(value)
                case .vercelNativeChecks(let value): try VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.Source.VercelNativeChecks.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VercelCi: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.Source.VercelCi.TypeValue

        public init() {
            self.type = .vercelCi
        }

        private init(type: VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.Source.VercelCi.TypeValue) {
            self.type = type
        }
    }
}

extension VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VercelNativeChecks: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.Source.VercelNativeChecks.TypeValue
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
            type: VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.Source.VercelNativeChecks.TypeValue,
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

extension VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.JobDefinitionsCreated.Source {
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

extension VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.JobDefinitionsCreated {
    public enum Source: Hashable, Sendable, JSON.Coded {
        indirect case turboJson(String)
        indirect case vercelCiConfig(String)
        indirect case projectSettings(String)
        case other(JSON)
    }
}

extension VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.Completed.Conclusion {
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

extension VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.Completed {
    public enum Conclusion: Hashable, Sendable, JSON.Coded {
        indirect case succeeded(String)
        indirect case failed(String)
        indirect case skipped(String)
        indirect case canceled(String)
        case other(JSON)
    }
}

extension VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.SetupConclusion.Result {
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

extension VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.SetupConclusion {
    public enum Result: Hashable, Sendable, JSON.Coded {
        indirect case succeeded(String)
        indirect case failed(String)
        indirect case skipped(String)
        case other(JSON)
    }
}

extension VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.RunConclusion.Result {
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

extension VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.RunConclusion {
    public enum Result: Hashable, Sendable, JSON.Coded {
        indirect case succeeded(String)
        indirect case failed(String)
        indirect case skipped(String)
        indirect case canceled(String)
        case other(JSON)
    }
}

extension VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.Cancellation.Mode {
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

extension VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.Cancellation.RequestedBy.Staff.StaffValue {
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

extension VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.Cancellation.RequestedBy.Staff {
    public enum StaffValue: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.Cancellation.RequestedBy {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["staff"] == .bool(true) {
                    return .staff(try VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.Cancellation.RequestedBy.Staff.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["userId"]) {
                    return .userId(try VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.Cancellation.RequestedBy.UserId.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .userId(let value): try VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.Cancellation.RequestedBy.UserId.coder.json(value)
                case .staff(let value): try VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.Cancellation.RequestedBy.Staff.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.Cancellation.RequestedBy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserId: Hashable, Sendable, JSON.Coded {
        @Named("userId")
        public var userId: String

        public init(userId: String) {
            self.userId = userId
        }
    }
}

extension VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.Cancellation.RequestedBy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Staff: Hashable, Sendable, JSON.Coded {
        public let staff: VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.Cancellation.RequestedBy.Staff.StaffValue

        public init() {
            self.staff = .`true`
        }

        private init(staff: VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.Cancellation.RequestedBy.Staff.StaffValue) {
            self.staff = staff
        }
    }
}

extension VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.Cancellation.RaisedToStop.RaisedBy.Staff.StaffValue {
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

extension VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.Cancellation.RaisedToStop.RaisedBy.Staff {
    public enum StaffValue: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.Cancellation.RaisedToStop.RaisedBy {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["staff"] == .bool(true) {
                    return .staff(try VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.Cancellation.RaisedToStop.RaisedBy.Staff.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["userId"]) {
                    return .userId(try VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.Cancellation.RaisedToStop.RaisedBy.UserId.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .userId(let value): try VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.Cancellation.RaisedToStop.RaisedBy.UserId.coder.json(value)
                case .staff(let value): try VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.Cancellation.RaisedToStop.RaisedBy.Staff.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.Cancellation.RaisedToStop.RaisedBy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserId: Hashable, Sendable, JSON.Coded {
        @Named("userId")
        public var userId: String

        public init(userId: String) {
            self.userId = userId
        }
    }
}

extension VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.Cancellation.RaisedToStop.RaisedBy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Staff: Hashable, Sendable, JSON.Coded {
        public let staff: VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.Cancellation.RaisedToStop.RaisedBy.Staff.StaffValue

        public init() {
            self.staff = .`true`
        }

        private init(staff: VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.Cancellation.RaisedToStop.RaisedBy.Staff.StaffValue) {
            self.staff = staff
        }
    }
}

extension VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.Cancellation.RaisedToStop {
    public enum RaisedBy: Hashable, Sendable, JSON.Coded {
        indirect case userId(VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.Cancellation.RaisedToStop.RaisedBy.UserId)
        indirect case staff(VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.Cancellation.RaisedToStop.RaisedBy.Staff)
        case other(JSON)
    }
}

extension VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.Cancellation {
    public enum Mode: Hashable, Sendable, JSON.Coded {
        indirect case cancel(String)
        indirect case stop(String)
        case other(JSON)
    }
}

extension VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.Cancellation {
    public enum RequestedBy: Hashable, Sendable, JSON.Coded {
        indirect case userId(VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.Cancellation.RequestedBy.UserId)
        indirect case staff(VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.Cancellation.RequestedBy.Staff)
        case other(JSON)
    }
}

extension VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.Cancellation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RaisedToStop: Hashable, Sendable, JSON.Coded {
        @Named("raisedAt")
        public var raisedAt: Double
        @Named("raisedBy")
        public var raisedBy: VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.Cancellation.RaisedToStop.RaisedBy

        public init(raisedAt: Double, raisedBy: VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.Cancellation.RaisedToStop.RaisedBy) {
            self.raisedAt = raisedAt
            self.raisedBy = raisedBy
        }
    }
}

extension VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.Status {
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

extension VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations {
    public enum Source: Hashable, Sendable, JSON.Coded {
        indirect case vercelCi(VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.Source.VercelCi)
        indirect case vercelNativeChecks(VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.Source.VercelNativeChecks)
        case other(JSON)
    }
}

extension VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Skipped: Hashable, Sendable, JSON.Coded {
        public var reason: String

        public init(reason: String) {
            self.reason = reason
        }
    }
}

extension VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BootstrappingStarted: Hashable, Sendable, JSON.Coded {
        @Named("startedAt")
        public var startedAt: Double

        public init(startedAt: Double) {
            self.startedAt = startedAt
        }
    }
}

extension VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BootstrappingFailed: Hashable, Sendable, JSON.Coded {
        public var reason: String

        public init(reason: String) {
            self.reason = reason
        }
    }
}

extension VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations {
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

extension VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations {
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

extension VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JobDefinitionsCreated: Hashable, Sendable, JSON.Coded {
        public var names: [String]
        public var source: VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.JobDefinitionsCreated.Source?
        @Named("scheduledAt")
        public var scheduledAt: Double?

        public init(names: [String], source: VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.JobDefinitionsCreated.Source? = nil, scheduledAt: Double? = nil) {
            self.names = names
            self.source = source
            self.scheduledAt = scheduledAt
        }
    }
}

extension VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Completed: Hashable, Sendable, JSON.Coded {
        @Named("completedAt")
        public var completedAt: Double
        public var conclusion: VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.Completed.Conclusion?

        public init(completedAt: Double, conclusion: VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.Completed.Conclusion? = nil) {
            self.completedAt = completedAt
            self.conclusion = conclusion
        }
    }
}

extension VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetupConclusion: Hashable, Sendable, JSON.Coded {
        public var result: VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.SetupConclusion.Result

        public init(result: VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.SetupConclusion.Result) {
            self.result = result
        }
    }
}

extension VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunConclusion: Hashable, Sendable, JSON.Coded {
        public var result: VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.RunConclusion.Result

        public init(result: VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.RunConclusion.Result) {
            self.result = result
        }
    }
}

extension VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cancellation: Hashable, Sendable, JSON.Coded {
        public var mode: VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.Cancellation.Mode
        @Named("requestedAt")
        public var requestedAt: Double
        @Named("requestedBy")
        public var requestedBy: VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.Cancellation.RequestedBy
        @Named("raisedToStop")
        public var raisedToStop: VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.Cancellation.RaisedToStop?

        public init(
            mode: VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.Cancellation.Mode,
            requestedAt: Double,
            requestedBy: VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.Cancellation.RequestedBy,
            raisedToStop: VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.Cancellation.RaisedToStop? = nil
        ) {
            self.mode = mode
            self.requestedAt = requestedAt
            self.requestedBy = requestedBy
            self.raisedToStop = raisedToStop
        }
    }
}

extension VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations {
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

extension VercelContracts10.V2.VercelCi.Invocations.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Invocations: Hashable, Sendable, JSON.Coded {
        @Named("invocationId")
        public var invocationId: String
        public var attempt: Double
        @Named("teamId")
        public var teamId: String
        public var source: VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.Source
        @Named("createdAt")
        public var createdAt: Double
        @Named("repositoryKey")
        public var repositoryKey: String
        public var ref: String
        @Named("commitSha")
        public var commitSha: String
        public var status: VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.Status
        public var skipped: VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.Skipped?
        @Named("bootstrappingStarted")
        public var bootstrappingStarted: VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.BootstrappingStarted?
        @Named("bootstrappingFailed")
        public var bootstrappingFailed: VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.BootstrappingFailed?
        @Named("sandboxSnapshotted")
        public var sandboxSnapshotted: VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.SandboxSnapshotted?
        @Named("sandboxNamed")
        public var sandboxNamed: VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.SandboxNamed?
        @Named("jobDefinitionsCreated")
        public var jobDefinitionsCreated: VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.JobDefinitionsCreated?
        public var completed: VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.Completed?
        @Named("setupConclusion")
        public var setupConclusion: VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.SetupConclusion?
        @Named("runConclusion")
        public var runConclusion: VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.RunConclusion?
        public var cancellation: VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.Cancellation?

        public init(
            invocationId: String,
            attempt: Double,
            teamId: String,
            source: VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.Source,
            createdAt: Double,
            repositoryKey: String,
            ref: String,
            commitSha: String,
            status: VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.Status,
            skipped: VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.Skipped? = nil,
            bootstrappingStarted: VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.BootstrappingStarted? = nil,
            bootstrappingFailed: VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.BootstrappingFailed? = nil,
            sandboxSnapshotted: VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.SandboxSnapshotted? = nil,
            sandboxNamed: VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.SandboxNamed? = nil,
            jobDefinitionsCreated: VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.JobDefinitionsCreated? = nil,
            completed: VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.Completed? = nil,
            setupConclusion: VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.SetupConclusion? = nil,
            runConclusion: VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.RunConclusion? = nil,
            cancellation: VercelContracts10.V2.VercelCi.Invocations.Reply.List.Invocations.Cancellation? = nil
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

extension VercelContracts10.V2.VercelCi.Invocations.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pagination: Hashable, Sendable, JSON.Coded {
        @Named("nextCursor")
        public var nextCursor: String?

        public init(nextCursor: String? = nil) {
            self.nextCursor = nextCursor
        }
    }
}
