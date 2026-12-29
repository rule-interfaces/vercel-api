import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExpectationRef: Hashable, Sendable, JSON.Coded {
        @Named("invocationAttempt")
        public var invocationAttempt: Double
        @Named("invocationId")
        public var invocationId: String
        @Named("jobDefinitionId")
        public var jobDefinitionId: String
        @Named("jobRunAttempt")
        public var jobRunAttempt: Double

        public init(invocationAttempt: Double, invocationId: String, jobDefinitionId: String, jobRunAttempt: Double) {
            self.invocationAttempt = invocationAttempt
            self.invocationId = invocationId
            self.jobDefinitionId = jobDefinitionId
            self.jobRunAttempt = jobRunAttempt
        }
    }
}
