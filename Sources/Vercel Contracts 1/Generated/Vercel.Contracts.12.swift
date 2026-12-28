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

extension VercelContracts1.V1.Projects.RollingRelease {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ApproveStage: ApproveStage.Interface, Sendable {
        public protocol Interface {
            func create(
                idOrName: String,
                _ query: VercelContracts1.V1.Projects.RollingRelease.ApproveStage.Request.CreateQuery,
                _ request: VercelContracts1.V1.Projects.RollingRelease.ApproveStage.Request.Create
            ) async throws(Vercel.Failure) -> VercelContracts1.V1.Projects.RollingRelease.ApproveStage.Reply.Create
        }
    }
}

extension VercelContracts1.V1.Projects.RollingRelease.ApproveStage: HTTP.Interface {}

extension VercelContracts1.V1.Projects.RollingRelease.ApproveStage.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.idOrName
        "rolling-release/approve-stage"
        HTTP.Query.form(VercelContracts1.V1.Projects.RollingRelease.ApproveStage.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts1.V1.Projects.RollingRelease.ApproveStage.Request.Create.self)
    }
}

extension VercelContracts1.V1.Projects.RollingRelease.ApproveStage {
    public enum Request {}
}

extension VercelContracts1.V1.Projects.RollingRelease.ApproveStage.Request {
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

extension VercelContracts1.V1.Projects.RollingRelease.ApproveStage.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("nextStageIndex")
        public var nextStageIndex: Double
        @Named("canaryDeploymentId")
        public var canaryDeploymentId: String

        public init(nextStageIndex: Double, canaryDeploymentId: String) {
            self.nextStageIndex = nextStageIndex
            self.canaryDeploymentId = canaryDeploymentId
        }
    }
}

extension VercelContracts1.V1.Projects.RollingRelease.ApproveStage {
    public enum Reply {}
}

extension VercelContracts1.V1.Projects.RollingRelease.ApproveStage.Reply {
    @Coded(keys: .snake)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("rollingRelease")
        public var rollingRelease: VercelContracts1.V1.Projects.RollingRelease.ApproveStage.Reply.Create.RollingRelease?

        public init(rollingRelease: VercelContracts1.V1.Projects.RollingRelease.ApproveStage.Reply.Create.RollingRelease? = nil) {
            self.rollingRelease = rollingRelease
        }
    }
}

extension VercelContracts1.V1.Projects.RollingRelease.ApproveStage.Reply.Create.RollingRelease.AdvancementType {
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

extension VercelContracts1.V1.Projects.RollingRelease.ApproveStage.Reply.Create.RollingRelease.CanaryDeployment.ReadyState {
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

extension VercelContracts1.V1.Projects.RollingRelease.ApproveStage.Reply.Create.RollingRelease.CanaryDeployment.Source {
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

extension VercelContracts1.V1.Projects.RollingRelease.ApproveStage.Reply.Create.RollingRelease.CanaryDeployment.Target {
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

extension VercelContracts1.V1.Projects.RollingRelease.ApproveStage.Reply.Create.RollingRelease.CanaryDeployment {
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

extension VercelContracts1.V1.Projects.RollingRelease.ApproveStage.Reply.Create.RollingRelease.CanaryDeployment {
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

extension VercelContracts1.V1.Projects.RollingRelease.ApproveStage.Reply.Create.RollingRelease.CanaryDeployment {
    public enum Target: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case production
        case staging
        case other(String)
    }
}

extension VercelContracts1.V1.Projects.RollingRelease.ApproveStage.Reply.Create.RollingRelease.CurrentDeployment.ReadyState {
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

extension VercelContracts1.V1.Projects.RollingRelease.ApproveStage.Reply.Create.RollingRelease.CurrentDeployment.Source {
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

extension VercelContracts1.V1.Projects.RollingRelease.ApproveStage.Reply.Create.RollingRelease.CurrentDeployment.Target {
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

extension VercelContracts1.V1.Projects.RollingRelease.ApproveStage.Reply.Create.RollingRelease.CurrentDeployment {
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

extension VercelContracts1.V1.Projects.RollingRelease.ApproveStage.Reply.Create.RollingRelease.CurrentDeployment {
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

extension VercelContracts1.V1.Projects.RollingRelease.ApproveStage.Reply.Create.RollingRelease.CurrentDeployment {
    public enum Target: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case production
        case staging
        case other(String)
    }
}

extension VercelContracts1.V1.Projects.RollingRelease.ApproveStage.Reply.Create.RollingRelease.State {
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

extension VercelContracts1.V1.Projects.RollingRelease.ApproveStage.Reply.Create.RollingRelease {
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

extension VercelContracts1.V1.Projects.RollingRelease.ApproveStage.Reply.Create.RollingRelease {
    public enum AdvancementType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case automatic
        case manualApproval
        case other(String)
    }
}

extension VercelContracts1.V1.Projects.RollingRelease.ApproveStage.Reply.Create.RollingRelease {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CanaryDeployment: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        public var id: String
        public var name: String
        @Named("readyState")
        public var readyState: VercelContracts1.V1.Projects.RollingRelease.ApproveStage.Reply.Create.RollingRelease.CanaryDeployment.ReadyState
        public var url: String
        @Named("readyStateAt")
        public var readyStateAt: Double?
        public var source: VercelContracts1.V1.Projects.RollingRelease.ApproveStage.Reply.Create.RollingRelease.CanaryDeployment.Source?
        public var target: VercelContracts1.V1.Projects.RollingRelease.ApproveStage.Reply.Create.RollingRelease.CanaryDeployment.Target?

        public init(
            createdAt: Double,
            id: String,
            name: String,
            readyState: VercelContracts1.V1.Projects.RollingRelease.ApproveStage.Reply.Create.RollingRelease.CanaryDeployment.ReadyState,
            url: String,
            readyStateAt: Double? = nil,
            source: VercelContracts1.V1.Projects.RollingRelease.ApproveStage.Reply.Create.RollingRelease.CanaryDeployment.Source? = nil,
            target: VercelContracts1.V1.Projects.RollingRelease.ApproveStage.Reply.Create.RollingRelease.CanaryDeployment.Target? = nil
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

extension VercelContracts1.V1.Projects.RollingRelease.ApproveStage.Reply.Create.RollingRelease {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CurrentDeployment: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        public var id: String
        public var name: String
        @Named("readyState")
        public var readyState: VercelContracts1.V1.Projects.RollingRelease.ApproveStage.Reply.Create.RollingRelease.CurrentDeployment.ReadyState
        public var url: String
        @Named("readyStateAt")
        public var readyStateAt: Double?
        public var source: VercelContracts1.V1.Projects.RollingRelease.ApproveStage.Reply.Create.RollingRelease.CurrentDeployment.Source?
        public var target: VercelContracts1.V1.Projects.RollingRelease.ApproveStage.Reply.Create.RollingRelease.CurrentDeployment.Target?

        public init(
            createdAt: Double,
            id: String,
            name: String,
            readyState: VercelContracts1.V1.Projects.RollingRelease.ApproveStage.Reply.Create.RollingRelease.CurrentDeployment.ReadyState,
            url: String,
            readyStateAt: Double? = nil,
            source: VercelContracts1.V1.Projects.RollingRelease.ApproveStage.Reply.Create.RollingRelease.CurrentDeployment.Source? = nil,
            target: VercelContracts1.V1.Projects.RollingRelease.ApproveStage.Reply.Create.RollingRelease.CurrentDeployment.Target? = nil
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

extension VercelContracts1.V1.Projects.RollingRelease.ApproveStage.Reply.Create.RollingRelease {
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

extension VercelContracts1.V1.Projects.RollingRelease.ApproveStage.Reply.Create.RollingRelease {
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

extension VercelContracts1.V1.Projects.RollingRelease.ApproveStage.Reply.Create.RollingRelease {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aborted
        case active
        case complete
        case other(String)
    }
}

extension VercelContracts1.V1.Projects.RollingRelease.ApproveStage.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RollingRelease: Hashable, Sendable, JSON.Coded {
        @Named("advancementType")
        public var advancementType: VercelContracts1.V1.Projects.RollingRelease.ApproveStage.Reply.Create.RollingRelease.AdvancementType
        public var stages: [VercelContracts1.V1.Projects.RollingRelease.ApproveStage.Reply.Create.RollingRelease.Stages]
        @Named("startedAt")
        public var startedAt: Double
        public var state: VercelContracts1.V1.Projects.RollingRelease.ApproveStage.Reply.Create.RollingRelease.State
        @Named("updatedAt")
        public var updatedAt: Double
        @Named("activeStage")
        public var activeStage: VercelContracts1.V1.Projects.RollingRelease.ApproveStage.Reply.Create.RollingRelease.ActiveStage?
        @Named("canaryDeployment")
        public var canaryDeployment: VercelContracts1.V1.Projects.RollingRelease.ApproveStage.Reply.Create.RollingRelease.CanaryDeployment?
        @Named("currentCanaryPercentage")
        public var currentCanaryPercentage: Double?
        @Named("currentDeployment")
        public var currentDeployment: VercelContracts1.V1.Projects.RollingRelease.ApproveStage.Reply.Create.RollingRelease.CurrentDeployment?
        @Named("nextStage")
        public var nextStage: VercelContracts1.V1.Projects.RollingRelease.ApproveStage.Reply.Create.RollingRelease.NextStage?
        @Named("queuedDeploymentId")
        public var queuedDeploymentId: String?
        public var substate: String?

        public init(
            advancementType: VercelContracts1.V1.Projects.RollingRelease.ApproveStage.Reply.Create.RollingRelease.AdvancementType,
            stages: [VercelContracts1.V1.Projects.RollingRelease.ApproveStage.Reply.Create.RollingRelease.Stages],
            startedAt: Double,
            state: VercelContracts1.V1.Projects.RollingRelease.ApproveStage.Reply.Create.RollingRelease.State,
            updatedAt: Double,
            activeStage: VercelContracts1.V1.Projects.RollingRelease.ApproveStage.Reply.Create.RollingRelease.ActiveStage? = nil,
            canaryDeployment: VercelContracts1.V1.Projects.RollingRelease.ApproveStage.Reply.Create.RollingRelease.CanaryDeployment? = nil,
            currentCanaryPercentage: Double? = nil,
            currentDeployment: VercelContracts1.V1.Projects.RollingRelease.ApproveStage.Reply.Create.RollingRelease.CurrentDeployment? = nil,
            nextStage: VercelContracts1.V1.Projects.RollingRelease.ApproveStage.Reply.Create.RollingRelease.NextStage? = nil,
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
