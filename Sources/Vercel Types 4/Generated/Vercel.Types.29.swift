import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_3

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Invocations: Hashable, Sendable, JSON.Coded {
        @Named("invocationId")
        public var invocationId: String
        public var attempt: Double
        @Named("teamId")
        public var teamId: String
        public var source: Vercel.Invocations.Source
        @Named("createdAt")
        public var createdAt: Double
        @Named("repositoryKey")
        public var repositoryKey: String
        public var ref: String
        @Named("commitSha")
        public var commitSha: String
        public var status: Vercel.Invocations.Status
        public var skipped: Vercel.Skipped?
        @Named("bootstrappingStarted")
        public var bootstrappingStarted: Vercel.BootstrappingStarted?
        @Named("bootstrappingFailed")
        public var bootstrappingFailed: Vercel.Skipped?
        @Named("sandboxSnapshotted")
        public var sandboxSnapshotted: Vercel.Invocations.SandboxSnapshotted?
        @Named("sandboxNamed")
        public var sandboxNamed: Vercel.Invocations.SandboxNamed?
        @Named("jobDefinitionsCreated")
        public var jobDefinitionsCreated: Vercel.Invocations.JobDefinitionsCreated?
        public var completed: Vercel.Invocations.Completed?
        @Named("setupConclusion")
        public var setupConclusion: Vercel.Invocations.SetupConclusion?
        @Named("runConclusion")
        public var runConclusion: Vercel.Invocations.RunConclusion?
        public var cancellation: Vercel.Cancellation?

        public init(
            invocationId: String,
            attempt: Double,
            teamId: String,
            source: Vercel.Invocations.Source,
            createdAt: Double,
            repositoryKey: String,
            ref: String,
            commitSha: String,
            status: Vercel.Invocations.Status,
            skipped: Vercel.Skipped? = nil,
            bootstrappingStarted: Vercel.BootstrappingStarted? = nil,
            bootstrappingFailed: Vercel.Skipped? = nil,
            sandboxSnapshotted: Vercel.Invocations.SandboxSnapshotted? = nil,
            sandboxNamed: Vercel.Invocations.SandboxNamed? = nil,
            jobDefinitionsCreated: Vercel.Invocations.JobDefinitionsCreated? = nil,
            completed: Vercel.Invocations.Completed? = nil,
            setupConclusion: Vercel.Invocations.SetupConclusion? = nil,
            runConclusion: Vercel.Invocations.RunConclusion? = nil,
            cancellation: Vercel.Cancellation? = nil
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

extension Vercel.Invocations.Source.VercelCi.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Invocations.Source.VercelCi {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vercelCi = "vercel-ci"
    }
}

extension Vercel.Invocations.Source.VercelNativeChecks.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Invocations.Source.VercelNativeChecks {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vercelNativeChecks = "vercel-native-checks"
    }
}

extension Vercel.Invocations.Source {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("vercel-native-checks") { return .vercelNativeChecks(try Vercel.Invocations.Source.VercelNativeChecks.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("vercel-ci") { return .vercelCi(try Vercel.Invocations.Source.VercelCi.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .vercelCi(let value): try Vercel.Invocations.Source.VercelCi.coder.json(value)
                case .vercelNativeChecks(let value): try Vercel.Invocations.Source.VercelNativeChecks.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Invocations.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VercelCi: Hashable, Sendable, JSON.Coded {
        public let type: Vercel.Invocations.Source.VercelCi.TypeValue

        public init() {
            self.type = .vercelCi
        }

        private init(type: Vercel.Invocations.Source.VercelCi.TypeValue) {
            self.type = type
        }
    }
}

extension Vercel.Invocations.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VercelNativeChecks: Hashable, Sendable, JSON.Coded {
        public let type: Vercel.Invocations.Source.VercelNativeChecks.TypeValue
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

        private init(type: Vercel.Invocations.Source.VercelNativeChecks.TypeValue, deploymentId: String, projectId: String, deploymentTargetSlug: String) {
            self.type = type
            self.deploymentId = deploymentId
            self.projectId = projectId
            self.deploymentTargetSlug = deploymentTargetSlug
        }
    }
}

extension Vercel.Invocations.JobDefinitionsCreated.Source {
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

extension Vercel.Invocations.JobDefinitionsCreated {
    public enum Source: Hashable, Sendable, JSON.Coded {
        indirect case turboJson(String)
        indirect case vercelCiConfig(String)
        indirect case projectSettings(String)
        case other(JSON)
    }
}

extension Vercel.Invocations.Completed.Conclusion {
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

extension Vercel.Invocations.Completed {
    public enum Conclusion: Hashable, Sendable, JSON.Coded {
        indirect case succeeded(String)
        indirect case failed(String)
        indirect case skipped(String)
        indirect case canceled(String)
        case other(JSON)
    }
}

extension Vercel.Invocations.SetupConclusion.Result {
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

extension Vercel.Invocations.SetupConclusion {
    public enum Result: Hashable, Sendable, JSON.Coded {
        indirect case succeeded(String)
        indirect case failed(String)
        indirect case skipped(String)
        case other(JSON)
    }
}

extension Vercel.Invocations.RunConclusion.Result {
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

extension Vercel.Invocations.RunConclusion {
    public enum Result: Hashable, Sendable, JSON.Coded {
        indirect case succeeded(String)
        indirect case failed(String)
        indirect case skipped(String)
        indirect case canceled(String)
        case other(JSON)
    }
}

extension Vercel.Invocations.Status {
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

extension Vercel.Invocations {
    public enum Source: Hashable, Sendable, JSON.Coded {
        indirect case vercelCi(Vercel.Invocations.Source.VercelCi)
        indirect case vercelNativeChecks(Vercel.Invocations.Source.VercelNativeChecks)
        case other(JSON)
    }
}

extension Vercel.Invocations {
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

extension Vercel.Invocations {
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

extension Vercel.Invocations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JobDefinitionsCreated: Hashable, Sendable, JSON.Coded {
        public var names: [String]
        public var source: Vercel.Invocations.JobDefinitionsCreated.Source?
        @Named("scheduledAt")
        public var scheduledAt: Double?

        public init(names: [String], source: Vercel.Invocations.JobDefinitionsCreated.Source? = nil, scheduledAt: Double? = nil) {
            self.names = names
            self.source = source
            self.scheduledAt = scheduledAt
        }
    }
}

extension Vercel.Invocations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Completed: Hashable, Sendable, JSON.Coded {
        @Named("completedAt")
        public var completedAt: Double
        public var conclusion: Vercel.Invocations.Completed.Conclusion?

        public init(completedAt: Double, conclusion: Vercel.Invocations.Completed.Conclusion? = nil) {
            self.completedAt = completedAt
            self.conclusion = conclusion
        }
    }
}

extension Vercel.Invocations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetupConclusion: Hashable, Sendable, JSON.Coded {
        public var result: Vercel.Invocations.SetupConclusion.Result

        public init(result: Vercel.Invocations.SetupConclusion.Result) {
            self.result = result
        }
    }
}

extension Vercel.Invocations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunConclusion: Hashable, Sendable, JSON.Coded {
        public var result: Vercel.Invocations.RunConclusion.Result

        public init(result: Vercel.Invocations.RunConclusion.Result) {
            self.result = result
        }
    }
}

extension Vercel.Invocations {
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
