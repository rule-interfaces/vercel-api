import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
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
