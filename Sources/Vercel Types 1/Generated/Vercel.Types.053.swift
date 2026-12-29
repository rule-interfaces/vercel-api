import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeployHook: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        public var id: String
        public var name: String
        public var ref: String

        public init(createdAt: Double, id: String, name: String, ref: String) {
            self.createdAt = createdAt
            self.id = id
            self.name = name
            self.ref = ref
        }
    }
}

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DefaultApp: Hashable, Sendable, JSON.Coded {
        @Named("projectId")
        public var projectId: String
        @Named("defaultRoute")
        public var defaultRoute: String?

        public init(projectId: String, defaultRoute: String? = nil) {
            self.projectId = projectId
            self.defaultRoute = defaultRoute
        }
    }
}
