import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectTriggerDestination: Hashable, Sendable, JSON.Coded {
        @Named("projectId")
        public var projectId: String
        public var branch: String?
        @Named("customEnvironmentId")
        public var customEnvironmentId: String?
        public var path: String?

        public init(projectId: String, branch: String? = nil, customEnvironmentId: String? = nil, path: String? = nil) {
            self.projectId = projectId
            self.branch = branch
            self.customEnvironmentId = customEnvironmentId
            self.path = path
        }
    }
}

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectTriggerConfiguration: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
        }
    }
}
