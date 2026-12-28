import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentCheckUpdatedPayload: Hashable, Sendable, JSON.Coded {
        @Named("checkId")
        public var checkId: String
        @Named("checkName")
        public var checkName: String
        @Named("projectId")
        public var projectId: String
        @Named("projectName")
        public var projectName: String
        public var next: Vercel.DeploymentCheckUpdatedPayload.Next?
        public var previous: Vercel.DeploymentCheckUpdatedPayload.Previous?

        public init(
            checkId: String,
            checkName: String,
            projectId: String,
            projectName: String,
            next: Vercel.DeploymentCheckUpdatedPayload.Next? = nil,
            previous: Vercel.DeploymentCheckUpdatedPayload.Previous? = nil
        ) {
            self.checkId = checkId
            self.checkName = checkName
            self.projectId = projectId
            self.projectName = projectName
            self.next = next
            self.previous = previous
        }
    }
}

extension Vercel.DeploymentCheckUpdatedPayload {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Next: Hashable, Sendable, JSON.Coded {
        public var targets: [String]

        public init(targets: [String]) {
            self.targets = targets
        }
    }
}

extension Vercel.DeploymentCheckUpdatedPayload {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Previous: Hashable, Sendable, JSON.Coded {
        public var targets: [String]

        public init(targets: [String]) {
            self.targets = targets
        }
    }
}
