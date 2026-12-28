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

extension VercelContracts9.V2.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RollingRelease: RollingRelease.Interface, Sendable {
        public protocol Interface {
            var stages: VercelContracts9.V2.Projects.RollingRelease.Stages { get }
            func get(idOrName: String, _ query: VercelContracts9.V2.Projects.RollingRelease.Request.GetQuery) async throws(Vercel.Failure) -> VercelContracts9.V2.Projects.RollingRelease.Reply.Get
        }
    }
}

extension VercelContracts9.V2.Projects.RollingRelease: HTTP.Interface {}

extension VercelContracts9.V2.Projects.RollingRelease.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/projects"
        \.idOrName
        "rolling-release"
        HTTP.Query.form(VercelContracts9.V2.Projects.RollingRelease.Request.GetQuery.self)
    }
}

extension VercelContracts9.V2.Projects.RollingRelease {
    public enum Request {}
}

extension VercelContracts9.V2.Projects.RollingRelease.Request {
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

extension VercelContracts9.V2.Projects.RollingRelease {
    public enum Reply {}
}

extension VercelContracts9.V2.Projects.RollingRelease.Reply {
    public enum Get: Hashable, Sendable, JSON.Coded {
        indirect case v1(VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V1)
        indirect case v2(VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V2)
        case other(JSON)
    }
}

extension VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V1.RollingRelease.AdvancementType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "automatic": .automatic
            case "manual-approval": .manualApproval
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .automatic: "automatic"
        case .manualApproval: "manual-approval"
        case .other(let value): value
        }
    }
}

extension VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V1.RollingRelease.CanaryDeployment.ReadyState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BLOCKED": .blocked
            case "BUILDING": .building
            case "CANCELED": .canceled
            case "ERROR": .error
            case "INITIALIZING": .initializing
            case "QUEUED": .queued
            case "READY": .ready
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .blocked: "BLOCKED"
        case .building: "BUILDING"
        case .canceled: "CANCELED"
        case .error: "ERROR"
        case .initializing: "INITIALIZING"
        case .queued: "QUEUED"
        case .ready: "READY"
        case .other(let value): value
        }
    }
}

extension VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V1.RollingRelease.CanaryDeployment.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "api-trigger-git-deploy": .apiTriggerGitDeploy
            case "cli": .cli
            case "clone/repo": .cloneRepo
            case "drop": .drop
            case "git": .git
            case "git-deploy-hook": .gitDeployHook
            case "import": .`import`
            case "import/repo": .importRepo
            case "redeploy": .redeploy
            case "v0-web": .v0Web
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .apiTriggerGitDeploy: "api-trigger-git-deploy"
        case .cli: "cli"
        case .cloneRepo: "clone/repo"
        case .drop: "drop"
        case .git: "git"
        case .gitDeployHook: "git-deploy-hook"
        case .`import`: "import"
        case .importRepo: "import/repo"
        case .redeploy: "redeploy"
        case .v0Web: "v0-web"
        case .other(let value): value
        }
    }
}

extension VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V1.RollingRelease.CanaryDeployment.Target {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "production": .production
            case "staging": .staging
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .production: "production"
        case .staging: "staging"
        case .other(let value): value
        }
    }
}

extension VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V1.RollingRelease.CanaryDeployment {
    public enum ReadyState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case blocked
        case building
        case canceled
        case error
        case initializing
        case queued
        case ready
        case other(String)
    }
}

extension VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V1.RollingRelease.CanaryDeployment {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case apiTriggerGitDeploy
        case cli
        case cloneRepo
        case drop
        case git
        case gitDeployHook
        case `import`
        case importRepo
        case redeploy
        case v0Web
        case other(String)
    }
}

extension VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V1.RollingRelease.CanaryDeployment {
    public enum Target: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case production
        case staging
        case other(String)
    }
}

extension VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V1.RollingRelease.CurrentDeployment.ReadyState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BLOCKED": .blocked
            case "BUILDING": .building
            case "CANCELED": .canceled
            case "ERROR": .error
            case "INITIALIZING": .initializing
            case "QUEUED": .queued
            case "READY": .ready
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .blocked: "BLOCKED"
        case .building: "BUILDING"
        case .canceled: "CANCELED"
        case .error: "ERROR"
        case .initializing: "INITIALIZING"
        case .queued: "QUEUED"
        case .ready: "READY"
        case .other(let value): value
        }
    }
}

extension VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V1.RollingRelease.CurrentDeployment.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "api-trigger-git-deploy": .apiTriggerGitDeploy
            case "cli": .cli
            case "clone/repo": .cloneRepo
            case "drop": .drop
            case "git": .git
            case "git-deploy-hook": .gitDeployHook
            case "import": .`import`
            case "import/repo": .importRepo
            case "redeploy": .redeploy
            case "v0-web": .v0Web
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .apiTriggerGitDeploy: "api-trigger-git-deploy"
        case .cli: "cli"
        case .cloneRepo: "clone/repo"
        case .drop: "drop"
        case .git: "git"
        case .gitDeployHook: "git-deploy-hook"
        case .`import`: "import"
        case .importRepo: "import/repo"
        case .redeploy: "redeploy"
        case .v0Web: "v0-web"
        case .other(let value): value
        }
    }
}

extension VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V1.RollingRelease.CurrentDeployment.Target {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "production": .production
            case "staging": .staging
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .production: "production"
        case .staging: "staging"
        case .other(let value): value
        }
    }
}

extension VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V1.RollingRelease.CurrentDeployment {
    public enum ReadyState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case blocked
        case building
        case canceled
        case error
        case initializing
        case queued
        case ready
        case other(String)
    }
}

extension VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V1.RollingRelease.CurrentDeployment {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case apiTriggerGitDeploy
        case cli
        case cloneRepo
        case drop
        case git
        case gitDeployHook
        case `import`
        case importRepo
        case redeploy
        case v0Web
        case other(String)
    }
}

extension VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V1.RollingRelease.CurrentDeployment {
    public enum Target: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case production
        case staging
        case other(String)
    }
}

extension VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V1.RollingRelease.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ABORTED": .aborted
            case "ACTIVE": .active
            case "COMPLETE": .complete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aborted: "ABORTED"
        case .active: "ACTIVE"
        case .complete: "COMPLETE"
        case .other(let value): value
        }
    }
}

extension VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V1.RollingRelease {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActiveStage: Hashable, Sendable, JSON.Coded {
        public var index: Double
        @Named("isFinalStage")
        public var isFinalStage: Bool
        @Named("requireApproval")
        public var requireApproval: Bool
        @Named("targetPercentage")
        public var targetPercentage: Double
        public var duration: Double?
        @Named("linearShift")
        public var linearShift: Bool?

        public init(index: Double, isFinalStage: Bool, requireApproval: Bool, targetPercentage: Double, duration: Double? = nil, linearShift: Bool? = nil) {
            self.index = index
            self.isFinalStage = isFinalStage
            self.requireApproval = requireApproval
            self.targetPercentage = targetPercentage
            self.duration = duration
            self.linearShift = linearShift
        }
    }
}

extension VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V1.RollingRelease {
    public enum AdvancementType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case automatic
        case manualApproval
        case other(String)
    }
}

extension VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V1.RollingRelease {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CanaryDeployment: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        public var id: String
        public var name: String
        @Named("readyState")
        public var readyState: VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V1.RollingRelease.CanaryDeployment.ReadyState
        public var url: String
        @Named("readyStateAt")
        public var readyStateAt: Double?
        public var source: VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V1.RollingRelease.CanaryDeployment.Source?
        public var target: VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V1.RollingRelease.CanaryDeployment.Target?

        public init(
            createdAt: Double,
            id: String,
            name: String,
            readyState: VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V1.RollingRelease.CanaryDeployment.ReadyState,
            url: String,
            readyStateAt: Double? = nil,
            source: VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V1.RollingRelease.CanaryDeployment.Source? = nil,
            target: VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V1.RollingRelease.CanaryDeployment.Target? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.name = name
            self.readyState = readyState
            self.url = url
            self.readyStateAt = readyStateAt
            self.source = source
            self.target = target
        }
    }
}

extension VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V1.RollingRelease {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CurrentDeployment: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        public var id: String
        public var name: String
        @Named("readyState")
        public var readyState: VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V1.RollingRelease.CurrentDeployment.ReadyState
        public var url: String
        @Named("readyStateAt")
        public var readyStateAt: Double?
        public var source: VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V1.RollingRelease.CurrentDeployment.Source?
        public var target: VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V1.RollingRelease.CurrentDeployment.Target?

        public init(
            createdAt: Double,
            id: String,
            name: String,
            readyState: VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V1.RollingRelease.CurrentDeployment.ReadyState,
            url: String,
            readyStateAt: Double? = nil,
            source: VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V1.RollingRelease.CurrentDeployment.Source? = nil,
            target: VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V1.RollingRelease.CurrentDeployment.Target? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.name = name
            self.readyState = readyState
            self.url = url
            self.readyStateAt = readyStateAt
            self.source = source
            self.target = target
        }
    }
}

extension VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V1.RollingRelease {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NextStage: Hashable, Sendable, JSON.Coded {
        public var index: Double
        @Named("isFinalStage")
        public var isFinalStage: Bool
        @Named("requireApproval")
        public var requireApproval: Bool
        @Named("targetPercentage")
        public var targetPercentage: Double
        public var duration: Double?
        @Named("linearShift")
        public var linearShift: Bool?

        public init(index: Double, isFinalStage: Bool, requireApproval: Bool, targetPercentage: Double, duration: Double? = nil, linearShift: Bool? = nil) {
            self.index = index
            self.isFinalStage = isFinalStage
            self.requireApproval = requireApproval
            self.targetPercentage = targetPercentage
            self.duration = duration
            self.linearShift = linearShift
        }
    }
}

extension VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V1.RollingRelease {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Stages: Hashable, Sendable, JSON.Coded {
        public var index: Double
        @Named("isFinalStage")
        public var isFinalStage: Bool
        @Named("requireApproval")
        public var requireApproval: Bool
        @Named("targetPercentage")
        public var targetPercentage: Double
        public var duration: Double?
        @Named("linearShift")
        public var linearShift: Bool?

        public init(index: Double, isFinalStage: Bool, requireApproval: Bool, targetPercentage: Double, duration: Double? = nil, linearShift: Bool? = nil) {
            self.index = index
            self.isFinalStage = isFinalStage
            self.requireApproval = requireApproval
            self.targetPercentage = targetPercentage
            self.duration = duration
            self.linearShift = linearShift
        }
    }
}

extension VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V1.RollingRelease {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aborted
        case active
        case complete
        case other(String)
    }
}

extension VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V1.Version {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V1 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RollingRelease: Hashable, Sendable, JSON.Coded {
        @Named("advancementType")
        public var advancementType: VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V1.RollingRelease.AdvancementType
        public var stages: [VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V1.RollingRelease.Stages]
        @Named("startedAt")
        public var startedAt: Double
        public var state: VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V1.RollingRelease.State
        @Named("updatedAt")
        public var updatedAt: Double
        @Named("activeStage")
        public var activeStage: VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V1.RollingRelease.ActiveStage?
        @Named("canaryDeployment")
        public var canaryDeployment: VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V1.RollingRelease.CanaryDeployment?
        @Named("currentCanaryPercentage")
        public var currentCanaryPercentage: Double?
        @Named("currentDeployment")
        public var currentDeployment: VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V1.RollingRelease.CurrentDeployment?
        @Named("nextStage")
        public var nextStage: VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V1.RollingRelease.NextStage?
        @Named("queuedDeploymentId")
        public var queuedDeploymentId: String?
        public var substate: String?

        public init(
            advancementType: VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V1.RollingRelease.AdvancementType,
            stages: [VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V1.RollingRelease.Stages],
            startedAt: Double,
            state: VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V1.RollingRelease.State,
            updatedAt: Double,
            activeStage: VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V1.RollingRelease.ActiveStage? = nil,
            canaryDeployment: VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V1.RollingRelease.CanaryDeployment? = nil,
            currentCanaryPercentage: Double? = nil,
            currentDeployment: VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V1.RollingRelease.CurrentDeployment? = nil,
            nextStage: VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V1.RollingRelease.NextStage? = nil,
            queuedDeploymentId: String? = nil,
            substate: String? = nil
        ) {
            self.advancementType = advancementType
            self.stages = stages
            self.startedAt = startedAt
            self.state = state
            self.updatedAt = updatedAt
            self.activeStage = activeStage
            self.canaryDeployment = canaryDeployment
            self.currentCanaryPercentage = currentCanaryPercentage
            self.currentDeployment = currentDeployment
            self.nextStage = nextStage
            self.queuedDeploymentId = queuedDeploymentId
            self.substate = substate
        }
    }
}

extension VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V1 {
    public enum Version: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case v1
    }
}

extension VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease.Abort.Cause {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DISABLE": .disable
            case "HEALTH_CHECK": .healthCheck
            case "ROLLBACK": .rollback
            case "USER": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disable: "DISABLE"
        case .healthCheck: "HEALTH_CHECK"
        case .rollback: "ROLLBACK"
        case .user: "USER"
        case .other(let value): value
        }
    }
}

extension VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease.Abort {
    public enum Cause: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disable
        case healthCheck
        case rollback
        case user
        case other(String)
    }
}

extension VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease.BaseDeployment.ReadyState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BLOCKED": .blocked
            case "BUILDING": .building
            case "CANCELED": .canceled
            case "ERROR": .error
            case "INITIALIZING": .initializing
            case "QUEUED": .queued
            case "READY": .ready
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .blocked: "BLOCKED"
        case .building: "BUILDING"
        case .canceled: "CANCELED"
        case .error: "ERROR"
        case .initializing: "INITIALIZING"
        case .queued: "QUEUED"
        case .ready: "READY"
        case .other(let value): value
        }
    }
}

extension VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease.BaseDeployment.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "api-trigger-git-deploy": .apiTriggerGitDeploy
            case "cli": .cli
            case "clone/repo": .cloneRepo
            case "drop": .drop
            case "git": .git
            case "git-deploy-hook": .gitDeployHook
            case "import": .`import`
            case "import/repo": .importRepo
            case "redeploy": .redeploy
            case "v0-web": .v0Web
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .apiTriggerGitDeploy: "api-trigger-git-deploy"
        case .cli: "cli"
        case .cloneRepo: "clone/repo"
        case .drop: "drop"
        case .git: "git"
        case .gitDeployHook: "git-deploy-hook"
        case .`import`: "import"
        case .importRepo: "import/repo"
        case .redeploy: "redeploy"
        case .v0Web: "v0-web"
        case .other(let value): value
        }
    }
}

extension VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease.BaseDeployment.Target {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "production": .production
            case "staging": .staging
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .production: "production"
        case .staging: "staging"
        case .other(let value): value
        }
    }
}

extension VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease.BaseDeployment {
    public enum ReadyState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case blocked
        case building
        case canceled
        case error
        case initializing
        case queued
        case ready
        case other(String)
    }
}

extension VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease.BaseDeployment {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case apiTriggerGitDeploy
        case cli
        case cloneRepo
        case drop
        case git
        case gitDeployHook
        case `import`
        case importRepo
        case redeploy
        case v0Web
        case other(String)
    }
}

extension VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease.BaseDeployment {
    public enum Target: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case production
        case staging
        case other(String)
    }
}

extension VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease.Stages.HealthCheck.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease.Stages.HealthCheck {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case errorRate5Xx = "error-rate-5xx"
    }
}

extension VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease.Stages {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HealthCheck: Hashable, Sendable, JSON.Coded {
        @Named("excludePaths")
        public var excludePaths: [String]
        @Named("excludeStatusCodes")
        public var excludeStatusCodes: [Double]
        @Named("failureThreshold")
        public var failureThreshold: Double
        @Named("significanceLevel")
        public var significanceLevel: Double
        public let type: VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease.Stages.HealthCheck.TypeValue
        @Named("windowSize")
        public var windowSize: Double

        public init(excludePaths: [String], excludeStatusCodes: [Double], failureThreshold: Double, significanceLevel: Double, windowSize: Double) {
            self.excludePaths = excludePaths
            self.excludeStatusCodes = excludeStatusCodes
            self.failureThreshold = failureThreshold
            self.significanceLevel = significanceLevel
            self.windowSize = windowSize
            self.type = .errorRate5Xx
        }

        private init(
            excludePaths: [String],
            excludeStatusCodes: [Double],
            failureThreshold: Double,
            significanceLevel: Double,
            type: VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease.Stages.HealthCheck.TypeValue,
            windowSize: Double
        ) {
            self.excludePaths = excludePaths
            self.excludeStatusCodes = excludeStatusCodes
            self.failureThreshold = failureThreshold
            self.significanceLevel = significanceLevel
            self.type = type
            self.windowSize = windowSize
        }
    }
}

extension VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ABORTED": .aborted
            case "ACTIVE": .active
            case "COMPLETE": .complete
            case "PROMOTING": .promoting
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aborted: "ABORTED"
        case .active: "ACTIVE"
        case .complete: "COMPLETE"
        case .promoting: "PROMOTING"
        case .other(let value): value
        }
    }
}

extension VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease.TargetDeployment.ReadyState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BLOCKED": .blocked
            case "BUILDING": .building
            case "CANCELED": .canceled
            case "ERROR": .error
            case "INITIALIZING": .initializing
            case "QUEUED": .queued
            case "READY": .ready
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .blocked: "BLOCKED"
        case .building: "BUILDING"
        case .canceled: "CANCELED"
        case .error: "ERROR"
        case .initializing: "INITIALIZING"
        case .queued: "QUEUED"
        case .ready: "READY"
        case .other(let value): value
        }
    }
}

extension VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease.TargetDeployment.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "api-trigger-git-deploy": .apiTriggerGitDeploy
            case "cli": .cli
            case "clone/repo": .cloneRepo
            case "drop": .drop
            case "git": .git
            case "git-deploy-hook": .gitDeployHook
            case "import": .`import`
            case "import/repo": .importRepo
            case "redeploy": .redeploy
            case "v0-web": .v0Web
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .apiTriggerGitDeploy: "api-trigger-git-deploy"
        case .cli: "cli"
        case .cloneRepo: "clone/repo"
        case .drop: "drop"
        case .git: "git"
        case .gitDeployHook: "git-deploy-hook"
        case .`import`: "import"
        case .importRepo: "import/repo"
        case .redeploy: "redeploy"
        case .v0Web: "v0-web"
        case .other(let value): value
        }
    }
}

extension VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease.TargetDeployment.Target {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "production": .production
            case "staging": .staging
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .production: "production"
        case .staging: "staging"
        case .other(let value): value
        }
    }
}

extension VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease.TargetDeployment {
    public enum ReadyState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case blocked
        case building
        case canceled
        case error
        case initializing
        case queued
        case ready
        case other(String)
    }
}

extension VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease.TargetDeployment {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case apiTriggerGitDeploy
        case cli
        case cloneRepo
        case drop
        case git
        case gitDeployHook
        case `import`
        case importRepo
        case redeploy
        case v0Web
        case other(String)
    }
}

extension VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease.TargetDeployment {
    public enum Target: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case production
        case staging
        case other(String)
    }
}

extension VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Abort: Hashable, Sendable, JSON.Coded {
        public var cause: VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease.Abort.Cause
        @Named("stageIndex")
        public var stageIndex: Double
        @Named("healthCheckNumber")
        public var healthCheckNumber: Double?
        @Named("userId")
        public var userId: String?

        public init(cause: VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease.Abort.Cause, stageIndex: Double, healthCheckNumber: Double? = nil, userId: String? = nil) {
            self.cause = cause
            self.stageIndex = stageIndex
            self.healthCheckNumber = healthCheckNumber
            self.userId = userId
        }
    }
}

extension VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BaseDeployment: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        public var id: String
        public var name: String
        @Named("readyState")
        public var readyState: VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease.BaseDeployment.ReadyState
        public var url: String
        @Named("readyStateAt")
        public var readyStateAt: Double?
        public var source: VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease.BaseDeployment.Source?
        public var target: VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease.BaseDeployment.Target?

        public init(
            createdAt: Double,
            id: String,
            name: String,
            readyState: VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease.BaseDeployment.ReadyState,
            url: String,
            readyStateAt: Double? = nil,
            source: VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease.BaseDeployment.Source? = nil,
            target: VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease.BaseDeployment.Target? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.name = name
            self.readyState = readyState
            self.url = url
            self.readyStateAt = readyStateAt
            self.source = source
            self.target = target
        }
    }
}

extension VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Stages: Hashable, Sendable, JSON.Coded {
        @Named("durationMs")
        public var durationMs: Double
        @Named("targetPercentage")
        public var targetPercentage: Double
        @Named("advancedByHealthCheckNumber")
        public var advancedByHealthCheckNumber: Double?
        @Named("finishedAt")
        public var finishedAt: Double?
        @Named("healthCheck")
        public var healthCheck: VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease.Stages.HealthCheck?
        @Named("startedAt")
        public var startedAt: Double?

        public init(
            durationMs: Double,
            targetPercentage: Double,
            advancedByHealthCheckNumber: Double? = nil,
            finishedAt: Double? = nil,
            healthCheck: VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease.Stages.HealthCheck? = nil,
            startedAt: Double? = nil
        ) {
            self.durationMs = durationMs
            self.targetPercentage = targetPercentage
            self.advancedByHealthCheckNumber = advancedByHealthCheckNumber
            self.finishedAt = finishedAt
            self.healthCheck = healthCheck
            self.startedAt = startedAt
        }
    }
}

extension VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aborted
        case active
        case complete
        case promoting
        case other(String)
    }
}

extension VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TargetDeployment: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        public var id: String
        public var name: String
        @Named("readyState")
        public var readyState: VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease.TargetDeployment.ReadyState
        public var url: String
        @Named("readyStateAt")
        public var readyStateAt: Double?
        public var source: VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease.TargetDeployment.Source?
        public var target: VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease.TargetDeployment.Target?

        public init(
            createdAt: Double,
            id: String,
            name: String,
            readyState: VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease.TargetDeployment.ReadyState,
            url: String,
            readyStateAt: Double? = nil,
            source: VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease.TargetDeployment.Source? = nil,
            target: VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease.TargetDeployment.Target? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.name = name
            self.readyState = readyState
            self.url = url
            self.readyStateAt = readyStateAt
            self.source = source
            self.target = target
        }
    }
}

extension VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V2.Version {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RollingRelease: Hashable, Sendable, JSON.Coded {
        @Named("releaseId")
        public var releaseId: String
        @Named("stageIndex")
        public var stageIndex: Double
        public var stages: [VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease.Stages]
        @Named("startedAt")
        public var startedAt: Double
        public var status: VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease.Status
        public var abort: VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease.Abort?
        @Named("baseDeployment")
        public var baseDeployment: VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease.BaseDeployment?
        @Named("finishedAt")
        public var finishedAt: Double?
        @Named("promotedByHealthCheckNumber")
        public var promotedByHealthCheckNumber: Double?
        @Named("promotingAt")
        public var promotingAt: Double?
        @Named("targetDeployment")
        public var targetDeployment: VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease.TargetDeployment?

        public init(
            releaseId: String,
            stageIndex: Double,
            stages: [VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease.Stages],
            startedAt: Double,
            status: VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease.Status,
            abort: VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease.Abort? = nil,
            baseDeployment: VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease.BaseDeployment? = nil,
            finishedAt: Double? = nil,
            promotedByHealthCheckNumber: Double? = nil,
            promotingAt: Double? = nil,
            targetDeployment: VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease.TargetDeployment? = nil
        ) {
            self.releaseId = releaseId
            self.stageIndex = stageIndex
            self.stages = stages
            self.startedAt = startedAt
            self.status = status
            self.abort = abort
            self.baseDeployment = baseDeployment
            self.finishedAt = finishedAt
            self.promotedByHealthCheckNumber = promotedByHealthCheckNumber
            self.promotingAt = promotingAt
            self.targetDeployment = targetDeployment
        }
    }
}

extension VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V2 {
    public enum Version: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case v2
    }
}

extension VercelContracts9.V2.Projects.RollingRelease.Reply.Get {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["version"] == .string("v1") { return .v1(try VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V1.coder.parse(json: json)) }
                if json.isObject && json["version"] == .string("v2") { return .v2(try VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V2.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .v1(let value): try VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V1.coder.json(value)
                case .v2(let value): try VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts9.V2.Projects.RollingRelease.Reply.Get {
    @Coded(keys: .snake)
    public struct V1: Hashable, Sendable, JSON.Coded {
        public let version: VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V1.Version
        @Named("rollingRelease")
        public var rollingRelease: VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V1.RollingRelease?

        public init(rollingRelease: VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V1.RollingRelease? = nil) {
            self.rollingRelease = rollingRelease
            self.version = .v1
        }

        private init(version: VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V1.Version, rollingRelease: VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V1.RollingRelease?) {
            self.version = version
            self.rollingRelease = rollingRelease
        }
    }
}

extension VercelContracts9.V2.Projects.RollingRelease.Reply.Get {
    @Coded(keys: .snake)
    public struct V2: Hashable, Sendable, JSON.Coded {
        public let version: VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V2.Version
        @Named("rollingRelease")
        public var rollingRelease: VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease?

        public init(rollingRelease: VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease? = nil) {
            self.rollingRelease = rollingRelease
            self.version = .v2
        }

        private init(version: VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V2.Version, rollingRelease: VercelContracts9.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease?) {
            self.version = version
            self.rollingRelease = rollingRelease
        }
    }
}
