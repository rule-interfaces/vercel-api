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
    public struct Tree: Tree.Interface, Sendable {
        public protocol Interface {
            func get(
                invocationId: String,
                _ query: VercelContracts8.V1.VercelCi.Invocations.Tree.Request.GetQuery
            ) async throws(Vercel.Failure) -> VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree: HTTP.Interface {}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/vercel-ci/invocations"
        \.invocationId
        "tree"
        HTTP.Query.form(VercelContracts8.V1.VercelCi.Invocations.Tree.Request.GetQuery.self)
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree {
    public enum Request {}
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var attempt: String?
        public var follow: Double?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(attempt: String? = nil, follow: Double? = nil, teamId: String? = nil, slug: String? = nil) {
            self.attempt = attempt
            self.follow = follow
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree {
    public enum Reply {}
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var invocation: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation
        public var repositories: JSON
        public var jobs: [VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs]

        public init(invocation: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation, repositories: JSON, jobs: [VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs]) {
            self.invocation = invocation
            self.repositories = repositories
            self.jobs = jobs
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.Source.VercelCi.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.Source.VercelCi {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vercelCi = "vercel-ci"
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.Source.VercelNativeChecks.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.Source.VercelNativeChecks {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vercelNativeChecks = "vercel-native-checks"
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.Source {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("vercel-native-checks") {
                    return .vercelNativeChecks(try VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.Source.VercelNativeChecks.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("vercel-ci") {
                    return .vercelCi(try VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.Source.VercelCi.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .vercelCi(let value): try VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.Source.VercelCi.coder.json(value)
                case .vercelNativeChecks(let value): try VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.Source.VercelNativeChecks.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VercelCi: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.Source.VercelCi.TypeValue

        public init() {
            self.type = .vercelCi
        }

        private init(type: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.Source.VercelCi.TypeValue) {
            self.type = type
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VercelNativeChecks: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.Source.VercelNativeChecks.TypeValue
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
            type: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.Source.VercelNativeChecks.TypeValue,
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

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.JobDefinitionsCreated.Source {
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

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.JobDefinitionsCreated {
    public enum Source: Hashable, Sendable, JSON.Coded {
        indirect case turboJson(String)
        indirect case vercelCiConfig(String)
        indirect case projectSettings(String)
        case other(JSON)
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.Completed.Conclusion {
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

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.Completed {
    public enum Conclusion: Hashable, Sendable, JSON.Coded {
        indirect case succeeded(String)
        indirect case failed(String)
        indirect case skipped(String)
        indirect case canceled(String)
        case other(JSON)
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.SetupConclusion.Result {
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

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.SetupConclusion {
    public enum Result: Hashable, Sendable, JSON.Coded {
        indirect case succeeded(String)
        indirect case failed(String)
        indirect case skipped(String)
        case other(JSON)
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.RunConclusion.Result {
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

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.RunConclusion {
    public enum Result: Hashable, Sendable, JSON.Coded {
        indirect case succeeded(String)
        indirect case failed(String)
        indirect case skipped(String)
        indirect case canceled(String)
        case other(JSON)
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.Cancellation.Mode {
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

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.Cancellation.RequestedBy.Staff.StaffValue {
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

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.Cancellation.RequestedBy.Staff {
    public enum StaffValue: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.Cancellation.RequestedBy {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["staff"] == .bool(true) {
                    return .staff(try VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.Cancellation.RequestedBy.Staff.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["userId"]) {
                    return .userId(try VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.Cancellation.RequestedBy.UserId.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .userId(let value): try VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.Cancellation.RequestedBy.UserId.coder.json(value)
                case .staff(let value): try VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.Cancellation.RequestedBy.Staff.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.Cancellation.RequestedBy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserId: Hashable, Sendable, JSON.Coded {
        @Named("userId")
        public var userId: String

        public init(userId: String) {
            self.userId = userId
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.Cancellation.RequestedBy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Staff: Hashable, Sendable, JSON.Coded {
        public let staff: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.Cancellation.RequestedBy.Staff.StaffValue

        public init() {
            self.staff = .`true`
        }

        private init(staff: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.Cancellation.RequestedBy.Staff.StaffValue) {
            self.staff = staff
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.Cancellation.RaisedToStop.RaisedBy.Staff.StaffValue {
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

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.Cancellation.RaisedToStop.RaisedBy.Staff {
    public enum StaffValue: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.Cancellation.RaisedToStop.RaisedBy {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["staff"] == .bool(true) {
                    return .staff(try VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.Cancellation.RaisedToStop.RaisedBy.Staff.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["userId"]) {
                    return .userId(try VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.Cancellation.RaisedToStop.RaisedBy.UserId.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .userId(let value): try VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.Cancellation.RaisedToStop.RaisedBy.UserId.coder.json(value)
                case .staff(let value): try VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.Cancellation.RaisedToStop.RaisedBy.Staff.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.Cancellation.RaisedToStop.RaisedBy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserId: Hashable, Sendable, JSON.Coded {
        @Named("userId")
        public var userId: String

        public init(userId: String) {
            self.userId = userId
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.Cancellation.RaisedToStop.RaisedBy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Staff: Hashable, Sendable, JSON.Coded {
        public let staff: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.Cancellation.RaisedToStop.RaisedBy.Staff.StaffValue

        public init() {
            self.staff = .`true`
        }

        private init(staff: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.Cancellation.RaisedToStop.RaisedBy.Staff.StaffValue) {
            self.staff = staff
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.Cancellation.RaisedToStop {
    public enum RaisedBy: Hashable, Sendable, JSON.Coded {
        indirect case userId(VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.Cancellation.RaisedToStop.RaisedBy.UserId)
        indirect case staff(VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.Cancellation.RaisedToStop.RaisedBy.Staff)
        case other(JSON)
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.Cancellation {
    public enum Mode: Hashable, Sendable, JSON.Coded {
        indirect case cancel(String)
        indirect case stop(String)
        case other(JSON)
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.Cancellation {
    public enum RequestedBy: Hashable, Sendable, JSON.Coded {
        indirect case userId(VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.Cancellation.RequestedBy.UserId)
        indirect case staff(VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.Cancellation.RequestedBy.Staff)
        case other(JSON)
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.Cancellation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RaisedToStop: Hashable, Sendable, JSON.Coded {
        @Named("raisedAt")
        public var raisedAt: Double
        @Named("raisedBy")
        public var raisedBy: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.Cancellation.RaisedToStop.RaisedBy

        public init(raisedAt: Double, raisedBy: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.Cancellation.RaisedToStop.RaisedBy) {
            self.raisedAt = raisedAt
            self.raisedBy = raisedBy
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.Status {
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

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation {
    public enum Source: Hashable, Sendable, JSON.Coded {
        indirect case vercelCi(VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.Source.VercelCi)
        indirect case vercelNativeChecks(VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.Source.VercelNativeChecks)
        case other(JSON)
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Skipped: Hashable, Sendable, JSON.Coded {
        public var reason: String

        public init(reason: String) {
            self.reason = reason
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BootstrappingStarted: Hashable, Sendable, JSON.Coded {
        @Named("startedAt")
        public var startedAt: Double

        public init(startedAt: Double) {
            self.startedAt = startedAt
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BootstrappingFailed: Hashable, Sendable, JSON.Coded {
        public var reason: String

        public init(reason: String) {
            self.reason = reason
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation {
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

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation {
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

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JobDefinitionsCreated: Hashable, Sendable, JSON.Coded {
        public var names: [String]
        public var source: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.JobDefinitionsCreated.Source?
        @Named("scheduledAt")
        public var scheduledAt: Double?

        public init(names: [String], source: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.JobDefinitionsCreated.Source? = nil, scheduledAt: Double? = nil) {
            self.names = names
            self.source = source
            self.scheduledAt = scheduledAt
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Completed: Hashable, Sendable, JSON.Coded {
        @Named("completedAt")
        public var completedAt: Double
        public var conclusion: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.Completed.Conclusion?

        public init(completedAt: Double, conclusion: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.Completed.Conclusion? = nil) {
            self.completedAt = completedAt
            self.conclusion = conclusion
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetupConclusion: Hashable, Sendable, JSON.Coded {
        public var result: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.SetupConclusion.Result

        public init(result: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.SetupConclusion.Result) {
            self.result = result
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunConclusion: Hashable, Sendable, JSON.Coded {
        public var result: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.RunConclusion.Result

        public init(result: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.RunConclusion.Result) {
            self.result = result
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cancellation: Hashable, Sendable, JSON.Coded {
        public var mode: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.Cancellation.Mode
        @Named("requestedAt")
        public var requestedAt: Double
        @Named("requestedBy")
        public var requestedBy: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.Cancellation.RequestedBy
        @Named("raisedToStop")
        public var raisedToStop: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.Cancellation.RaisedToStop?

        public init(
            mode: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.Cancellation.Mode,
            requestedAt: Double,
            requestedBy: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.Cancellation.RequestedBy,
            raisedToStop: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.Cancellation.RaisedToStop? = nil
        ) {
            self.mode = mode
            self.requestedAt = requestedAt
            self.requestedBy = requestedBy
            self.raisedToStop = raisedToStop
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation {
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

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Definition.Kind {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("command")].contains(json) { return .command(try String.coder.parse(json: json)) }
                if json.isString && [.string("turbo")].contains(json) { return .turbo(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .command(let value): try String.coder.json(value)
                case .turbo(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Definition {
    public enum Kind: Hashable, Sendable, JSON.Coded {
        indirect case command(String)
        indirect case turbo(String)
        case other(JSON)
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Run.Completed.Conclusion.Succeeded.Result {
    public var description: String { rawValue }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Run.Completed.Conclusion.Succeeded {
    public enum Result: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case succeeded
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Run.Completed.Conclusion.Failed.Result {
    public var description: String { rawValue }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Run.Completed.Conclusion.Failed {
    public enum Result: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case failed
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Run.Completed.Conclusion.Skipped.Result {
    public var description: String { rawValue }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Run.Completed.Conclusion.Skipped {
    public enum Result: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case skipped
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Run.Completed.Conclusion {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["result"] == .string("failed") {
                    return .failed(try VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Run.Completed.Conclusion.Failed.coder.parse(json: json))
                }
                if json.isObject && json["result"] == .string("skipped") {
                    return .skipped(try VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Run.Completed.Conclusion.Skipped.coder.parse(json: json))
                }
                if json.isObject && json["result"] == .string("succeeded") {
                    return .succeeded(try VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Run.Completed.Conclusion.Succeeded.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .succeeded(let value): try VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Run.Completed.Conclusion.Succeeded.coder.json(value)
                case .failed(let value): try VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Run.Completed.Conclusion.Failed.coder.json(value)
                case .skipped(let value): try VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Run.Completed.Conclusion.Skipped.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Run.Completed.Conclusion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Succeeded: Hashable, Sendable, JSON.Coded {
        public let result: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Run.Completed.Conclusion.Succeeded.Result

        public init() {
            self.result = .succeeded
        }

        private init(result: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Run.Completed.Conclusion.Succeeded.Result) {
            self.result = result
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Run.Completed.Conclusion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Failed: Hashable, Sendable, JSON.Coded {
        public let result: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Run.Completed.Conclusion.Failed.Result
        public var reason: String

        public init(reason: String) {
            self.reason = reason
            self.result = .failed
        }

        private init(result: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Run.Completed.Conclusion.Failed.Result, reason: String) {
            self.result = result
            self.reason = reason
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Run.Completed.Conclusion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Skipped: Hashable, Sendable, JSON.Coded {
        public let result: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Run.Completed.Conclusion.Skipped.Result
        public var reason: String

        public init(reason: String) {
            self.reason = reason
            self.result = .skipped
        }

        private init(result: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Run.Completed.Conclusion.Skipped.Result, reason: String) {
            self.result = result
            self.reason = reason
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Run.Completed {
    public enum Conclusion: Hashable, Sendable, JSON.Coded {
        indirect case succeeded(VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Run.Completed.Conclusion.Succeeded)
        indirect case failed(VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Run.Completed.Conclusion.Failed)
        indirect case skipped(VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Run.Completed.Conclusion.Skipped)
        case other(JSON)
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Run {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Started: Hashable, Sendable, JSON.Coded {
        @Named("startedAt")
        public var startedAt: Double

        public init(startedAt: Double) {
            self.startedAt = startedAt
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Run {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Completed: Hashable, Sendable, JSON.Coded {
        @Named("completedAt")
        public var completedAt: Double
        public var conclusion: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Run.Completed.Conclusion

        public init(completedAt: Double, conclusion: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Run.Completed.Conclusion) {
            self.completedAt = completedAt
            self.conclusion = conclusion
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks.Definition.Operation.Command.Kind {
    public var description: String { rawValue }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks.Definition.Operation.Command {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case command
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks.Definition.Operation.Deployment.Kind {
    public var description: String { rawValue }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks.Definition.Operation.Deployment.Target {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("production")].contains(json) { return .production(try String.coder.parse(json: json)) }
                if json.isString && [.string("preview")].contains(json) { return .preview(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .production(let value): try String.coder.json(value)
                case .preview(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks.Definition.Operation.Deployment {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deployment
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks.Definition.Operation.Deployment {
    public enum Target: Hashable, Sendable, JSON.Coded {
        indirect case production(String)
        indirect case preview(String)
        case other(JSON)
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks.Definition.Operation {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("deployment") {
                    return .deployment(try VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks.Definition.Operation.Deployment.coder.parse(json: json))
                }
                if json.isObject && json["kind"] == .string("command") {
                    return .command(try VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks.Definition.Operation.Command.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .command(let value): try VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks.Definition.Operation.Command.coder.json(value)
                case .deployment(let value): try VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks.Definition.Operation.Deployment.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks.Definition.Operation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Command: Hashable, Sendable, JSON.Coded {
        public let kind: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks.Definition.Operation.Command.Kind
        public var command: String

        public init(command: String) {
            self.command = command
            self.kind = .command
        }

        private init(kind: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks.Definition.Operation.Command.Kind, command: String) {
            self.kind = kind
            self.command = command
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks.Definition.Operation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Deployment: Hashable, Sendable, JSON.Coded {
        public let kind: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks.Definition.Operation.Deployment.Kind
        @Named("projectId")
        public var projectId: String
        public var target: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks.Definition.Operation.Deployment.Target

        public init(projectId: String, target: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks.Definition.Operation.Deployment.Target) {
            self.projectId = projectId
            self.target = target
            self.kind = .deployment
        }

        private init(
            kind: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks.Definition.Operation.Deployment.Kind,
            projectId: String,
            target: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks.Definition.Operation.Deployment.Target
        ) {
            self.kind = kind
            self.projectId = projectId
            self.target = target
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks.Definition {
    public enum Operation: Hashable, Sendable, JSON.Coded {
        indirect case command(VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks.Definition.Operation.Command)
        indirect case deployment(VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks.Definition.Operation.Deployment)
        case other(JSON)
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks.Run.Completed.Conclusion.Succeeded.Result {
    public var description: String { rawValue }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks.Run.Completed.Conclusion.Succeeded {
    public enum Result: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case succeeded
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks.Run.Completed.Conclusion.Cached.Result {
    public var description: String { rawValue }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks.Run.Completed.Conclusion.Cached {
    public enum Result: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cached
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks.Run.Completed.Conclusion.Failed.Result {
    public var description: String { rawValue }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks.Run.Completed.Conclusion.Failed {
    public enum Result: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case failed
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks.Run.Completed.Conclusion.Skipped.Result {
    public var description: String { rawValue }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks.Run.Completed.Conclusion.Skipped {
    public enum Result: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case skipped
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks.Run.Completed.Conclusion {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["result"] == .string("failed") {
                    return .failed(try VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks.Run.Completed.Conclusion.Failed.coder.parse(json: json))
                }
                if json.isObject && json["result"] == .string("skipped") {
                    return .skipped(try VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks.Run.Completed.Conclusion.Skipped.coder.parse(json: json))
                }
                if json.isObject && json["result"] == .string("succeeded") {
                    return .succeeded(try VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks.Run.Completed.Conclusion.Succeeded.coder.parse(json: json))
                }
                if json.isObject && json["result"] == .string("cached") {
                    return .cached(try VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks.Run.Completed.Conclusion.Cached.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .succeeded(let value): try VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks.Run.Completed.Conclusion.Succeeded.coder.json(value)
                case .cached(let value): try VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks.Run.Completed.Conclusion.Cached.coder.json(value)
                case .failed(let value): try VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks.Run.Completed.Conclusion.Failed.coder.json(value)
                case .skipped(let value): try VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks.Run.Completed.Conclusion.Skipped.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks.Run.Completed.Conclusion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Succeeded: Hashable, Sendable, JSON.Coded {
        public let result: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks.Run.Completed.Conclusion.Succeeded.Result

        public init() {
            self.result = .succeeded
        }

        private init(result: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks.Run.Completed.Conclusion.Succeeded.Result) {
            self.result = result
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks.Run.Completed.Conclusion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cached: Hashable, Sendable, JSON.Coded {
        public let result: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks.Run.Completed.Conclusion.Cached.Result

        public init() {
            self.result = .cached
        }

        private init(result: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks.Run.Completed.Conclusion.Cached.Result) {
            self.result = result
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks.Run.Completed.Conclusion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Failed: Hashable, Sendable, JSON.Coded {
        public let result: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks.Run.Completed.Conclusion.Failed.Result
        public var reason: String
        public var message: String?

        public init(reason: String, message: String? = nil) {
            self.reason = reason
            self.message = message
            self.result = .failed
        }

        private init(result: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks.Run.Completed.Conclusion.Failed.Result, reason: String, message: String?) {
            self.result = result
            self.reason = reason
            self.message = message
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks.Run.Completed.Conclusion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Skipped: Hashable, Sendable, JSON.Coded {
        public let result: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks.Run.Completed.Conclusion.Skipped.Result
        public var reason: String

        public init(reason: String) {
            self.reason = reason
            self.result = .skipped
        }

        private init(result: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks.Run.Completed.Conclusion.Skipped.Result, reason: String) {
            self.result = result
            self.reason = reason
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks.Run.Completed {
    public enum Conclusion: Hashable, Sendable, JSON.Coded {
        indirect case succeeded(VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks.Run.Completed.Conclusion.Succeeded)
        indirect case cached(VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks.Run.Completed.Conclusion.Cached)
        indirect case failed(VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks.Run.Completed.Conclusion.Failed)
        indirect case skipped(VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks.Run.Completed.Conclusion.Skipped)
        case other(JSON)
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks.Run {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Started: Hashable, Sendable, JSON.Coded {
        @Named("startedAt")
        public var startedAt: Double

        public init(startedAt: Double) {
            self.startedAt = startedAt
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks.Run {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Completed: Hashable, Sendable, JSON.Coded {
        @Named("completedAt")
        public var completedAt: Double
        public var conclusion: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks.Run.Completed.Conclusion

        public init(completedAt: Double, conclusion: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks.Run.Completed.Conclusion) {
            self.completedAt = completedAt
            self.conclusion = conclusion
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks.Run {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentBinding: Hashable, Sendable, JSON.Coded {
        @Named("deploymentId")
        public var deploymentId: String
        @Named("deploymentCreatedAt")
        public var deploymentCreatedAt: Double
        @Named("eventAt")
        public var eventAt: Double
        @Named("readyState")
        public var readyState: String?

        public init(deploymentId: String, deploymentCreatedAt: Double, eventAt: Double, readyState: String? = nil) {
            self.deploymentId = deploymentId
            self.deploymentCreatedAt = deploymentCreatedAt
            self.eventAt = eventAt
            self.readyState = readyState
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Definition: Hashable, Sendable, JSON.Coded {
        @Named("invocationId")
        public var invocationId: String
        @Named("invocationAttempt")
        public var invocationAttempt: Double
        @Named("jobDefinitionId")
        public var jobDefinitionId: String
        @Named("jobRunAttempt")
        public var jobRunAttempt: Double
        @Named("taskDefinitionId")
        public var taskDefinitionId: String
        public var name: String
        public var operation: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks.Definition.Operation
        @Named("dependencyTaskDefinitionIds")
        public var dependencyTaskDefinitionIds: [String]
        @Named("createdAt")
        public var createdAt: Double
        @Named("packageDirectory")
        public var packageDirectory: String?

        public init(
            invocationId: String,
            invocationAttempt: Double,
            jobDefinitionId: String,
            jobRunAttempt: Double,
            taskDefinitionId: String,
            name: String,
            operation: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks.Definition.Operation,
            dependencyTaskDefinitionIds: [String],
            createdAt: Double,
            packageDirectory: String? = nil
        ) {
            self.invocationId = invocationId
            self.invocationAttempt = invocationAttempt
            self.jobDefinitionId = jobDefinitionId
            self.jobRunAttempt = jobRunAttempt
            self.taskDefinitionId = taskDefinitionId
            self.name = name
            self.operation = operation
            self.dependencyTaskDefinitionIds = dependencyTaskDefinitionIds
            self.createdAt = createdAt
            self.packageDirectory = packageDirectory
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Run: Hashable, Sendable, JSON.Coded {
        @Named("invocationId")
        public var invocationId: String
        @Named("invocationAttempt")
        public var invocationAttempt: Double
        @Named("jobDefinitionId")
        public var jobDefinitionId: String
        @Named("jobRunAttempt")
        public var jobRunAttempt: Double
        @Named("taskDefinitionId")
        public var taskDefinitionId: String
        public var attempt: Double
        @Named("createdAt")
        public var createdAt: Double
        public var started: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks.Run.Started?
        public var completed: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks.Run.Completed?
        @Named("deploymentBinding")
        public var deploymentBinding: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks.Run.DeploymentBinding?

        public init(
            invocationId: String,
            invocationAttempt: Double,
            jobDefinitionId: String,
            jobRunAttempt: Double,
            taskDefinitionId: String,
            attempt: Double,
            createdAt: Double,
            started: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks.Run.Started? = nil,
            completed: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks.Run.Completed? = nil,
            deploymentBinding: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks.Run.DeploymentBinding? = nil
        ) {
            self.invocationId = invocationId
            self.invocationAttempt = invocationAttempt
            self.jobDefinitionId = jobDefinitionId
            self.jobRunAttempt = jobRunAttempt
            self.taskDefinitionId = taskDefinitionId
            self.attempt = attempt
            self.createdAt = createdAt
            self.started = started
            self.completed = completed
            self.deploymentBinding = deploymentBinding
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Definition: Hashable, Sendable, JSON.Coded {
        @Named("invocationId")
        public var invocationId: String
        @Named("invocationAttempt")
        public var invocationAttempt: Double
        @Named("jobDefinitionId")
        public var jobDefinitionId: String
        public var kind: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Definition.Kind
        public var name: String
        public var command: String
        @Named("createdAt")
        public var createdAt: Double

        public init(
            invocationId: String,
            invocationAttempt: Double,
            jobDefinitionId: String,
            kind: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Definition.Kind,
            name: String,
            command: String,
            createdAt: Double
        ) {
            self.invocationId = invocationId
            self.invocationAttempt = invocationAttempt
            self.jobDefinitionId = jobDefinitionId
            self.kind = kind
            self.name = name
            self.command = command
            self.createdAt = createdAt
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Run: Hashable, Sendable, JSON.Coded {
        @Named("invocationId")
        public var invocationId: String
        @Named("invocationAttempt")
        public var invocationAttempt: Double
        @Named("jobDefinitionId")
        public var jobDefinitionId: String
        public var attempt: Double
        @Named("createdAt")
        public var createdAt: Double
        public var started: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Run.Started?
        public var completed: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Run.Completed?

        public init(
            invocationId: String,
            invocationAttempt: Double,
            jobDefinitionId: String,
            attempt: Double,
            createdAt: Double,
            started: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Run.Started? = nil,
            completed: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Run.Completed? = nil
        ) {
            self.invocationId = invocationId
            self.invocationAttempt = invocationAttempt
            self.jobDefinitionId = jobDefinitionId
            self.attempt = attempt
            self.createdAt = createdAt
            self.started = started
            self.completed = completed
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tasks: Hashable, Sendable, JSON.Coded {
        public var definition: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks.Definition
        public var run: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks.Run?

        public init(definition: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks.Definition, run: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks.Run? = nil) {
            self.definition = definition
            self.run = run
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Invocation: Hashable, Sendable, JSON.Coded {
        @Named("invocationId")
        public var invocationId: String
        public var attempt: Double
        @Named("teamId")
        public var teamId: String
        public var source: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.Source
        @Named("createdAt")
        public var createdAt: Double
        @Named("repositoryKey")
        public var repositoryKey: String
        public var ref: String
        @Named("commitSha")
        public var commitSha: String
        public var status: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.Status
        public var skipped: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.Skipped?
        @Named("bootstrappingStarted")
        public var bootstrappingStarted: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.BootstrappingStarted?
        @Named("bootstrappingFailed")
        public var bootstrappingFailed: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.BootstrappingFailed?
        @Named("sandboxSnapshotted")
        public var sandboxSnapshotted: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.SandboxSnapshotted?
        @Named("sandboxNamed")
        public var sandboxNamed: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.SandboxNamed?
        @Named("jobDefinitionsCreated")
        public var jobDefinitionsCreated: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.JobDefinitionsCreated?
        public var completed: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.Completed?
        @Named("setupConclusion")
        public var setupConclusion: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.SetupConclusion?
        @Named("runConclusion")
        public var runConclusion: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.RunConclusion?
        public var cancellation: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.Cancellation?

        public init(
            invocationId: String,
            attempt: Double,
            teamId: String,
            source: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.Source,
            createdAt: Double,
            repositoryKey: String,
            ref: String,
            commitSha: String,
            status: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.Status,
            skipped: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.Skipped? = nil,
            bootstrappingStarted: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.BootstrappingStarted? = nil,
            bootstrappingFailed: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.BootstrappingFailed? = nil,
            sandboxSnapshotted: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.SandboxSnapshotted? = nil,
            sandboxNamed: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.SandboxNamed? = nil,
            jobDefinitionsCreated: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.JobDefinitionsCreated? = nil,
            completed: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.Completed? = nil,
            setupConclusion: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.SetupConclusion? = nil,
            runConclusion: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.RunConclusion? = nil,
            cancellation: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Invocation.Cancellation? = nil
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

extension VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Jobs: Hashable, Sendable, JSON.Coded {
        public var definition: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Definition
        public var tasks: [VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks]
        public var run: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Run?

        public init(
            definition: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Definition,
            tasks: [VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Tasks],
            run: VercelContracts8.V1.VercelCi.Invocations.Tree.Reply.Get.Jobs.Run? = nil
        ) {
            self.definition = definition
            self.tasks = tasks
            self.run = run
        }
    }
}
