import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tasks: Hashable, Sendable, JSON.Coded {
        @Named("jobDefinitionId")
        public var jobDefinitionId: String
        @Named("jobName")
        public var jobName: String
        @Named("jobRunAttempt")
        public var jobRunAttempt: Double
        @Named("taskDefinitionId")
        public var taskDefinitionId: String
        @Named("taskName")
        public var taskName: String
        public var lines: [Vercel.Lines]
        @Named("taskRunAttempt")
        public var taskRunAttempt: Double?
        public var conclusion: Vercel.Conclusion?

        public init(
            jobDefinitionId: String,
            jobName: String,
            jobRunAttempt: Double,
            taskDefinitionId: String,
            taskName: String,
            lines: [Vercel.Lines],
            taskRunAttempt: Double? = nil,
            conclusion: Vercel.Conclusion? = nil
        ) {
            self.jobDefinitionId = jobDefinitionId
            self.jobName = jobName
            self.jobRunAttempt = jobRunAttempt
            self.taskDefinitionId = taskDefinitionId
            self.taskName = taskName
            self.lines = lines
            self.taskRunAttempt = taskRunAttempt
            self.conclusion = conclusion
        }
    }
}
