import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RollingRelease2: Hashable, Sendable, JSON.Coded {
        @Named("advancementType")
        public var advancementType: Vercel.RollingRelease2.AdvancementType
        public var stages: [Vercel.RollingRelease2.Stages]
        @Named("startedAt")
        public var startedAt: Double
        public var state: Vercel.RollingRelease2.State
        @Named("updatedAt")
        public var updatedAt: Double
        @Named("activeStage")
        public var activeStage: Vercel.ActiveStage?
        @Named("canaryDeployment")
        public var canaryDeployment: Vercel.CanaryDeployment?
        @Named("currentCanaryPercentage")
        public var currentCanaryPercentage: Double?
        @Named("currentDeployment")
        public var currentDeployment: Vercel.CanaryDeployment?
        @Named("nextStage")
        public var nextStage: Vercel.ActiveStage?
        @Named("queuedDeploymentId")
        public var queuedDeploymentId: String?
        public var substate: String?

        public init(
            advancementType: Vercel.RollingRelease2.AdvancementType,
            stages: [Vercel.RollingRelease2.Stages],
            startedAt: Double,
            state: Vercel.RollingRelease2.State,
            updatedAt: Double,
            activeStage: Vercel.ActiveStage? = nil,
            canaryDeployment: Vercel.CanaryDeployment? = nil,
            currentCanaryPercentage: Double? = nil,
            currentDeployment: Vercel.CanaryDeployment? = nil,
            nextStage: Vercel.ActiveStage? = nil,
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

extension Vercel.RollingRelease2.AdvancementType {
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

extension Vercel.RollingRelease2.State {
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

extension Vercel.RollingRelease2 {
    public enum AdvancementType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case automatic
        case manualApproval
        case other(String)
    }
}

extension Vercel.RollingRelease2 {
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

extension Vercel.RollingRelease2 {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aborted
        case active
        case complete
        case other(String)
    }
}
