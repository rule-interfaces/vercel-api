import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Run2: Hashable, Sendable, JSON.Coded {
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
        public var started: Vercel.BootstrappingStarted?
        public var completed: Vercel.Run2.Completed?
        @Named("deploymentBinding")
        public var deploymentBinding: Vercel.Run2.DeploymentBinding?

        public init(
            invocationId: String,
            invocationAttempt: Double,
            jobDefinitionId: String,
            jobRunAttempt: Double,
            taskDefinitionId: String,
            attempt: Double,
            createdAt: Double,
            started: Vercel.BootstrappingStarted? = nil,
            completed: Vercel.Run2.Completed? = nil,
            deploymentBinding: Vercel.Run2.DeploymentBinding? = nil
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

extension Vercel.Run2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Completed: Hashable, Sendable, JSON.Coded {
        @Named("completedAt")
        public var completedAt: Double
        public var conclusion: Vercel.Conclusion

        public init(completedAt: Double, conclusion: Vercel.Conclusion) {
            self.completedAt = completedAt
            self.conclusion = conclusion
        }
    }
}

extension Vercel.Run2 {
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
