import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RollingRelease: Hashable, Sendable, JSON.Coded {
        public var target: String
        @Named("canaryResponseHeader")
        public var canaryResponseHeader: Bool?
        public var stages: [Vercel.Stages]?

        public init(target: String, canaryResponseHeader: Bool? = nil, stages: [Vercel.Stages]? = nil) {
            self.target = target
            self.canaryResponseHeader = canaryResponseHeader
            self.stages = stages
        }
    }
}

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Stages: Hashable, Sendable, JSON.Coded {
        @Named("targetPercentage")
        public var targetPercentage: Double
        public var duration: Double?
        @Named("linearShift")
        public var linearShift: Bool?
        @Named("requireApproval")
        public var requireApproval: Bool?

        public init(targetPercentage: Double, duration: Double? = nil, linearShift: Bool? = nil, requireApproval: Bool? = nil) {
            self.targetPercentage = targetPercentage
            self.duration = duration
            self.linearShift = linearShift
            self.requireApproval = requireApproval
        }
    }
}
