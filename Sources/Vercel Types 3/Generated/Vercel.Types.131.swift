import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VcrRepository: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: String
        public var id: String
        public var name: String
        @Named("projectId")
        public var projectId: String
        public var `public`: Bool
        @Named("updatedAt")
        public var updatedAt: String

        public init(createdAt: String, id: String, name: String, projectId: String, public: Bool, updatedAt: String) {
            self.createdAt = createdAt
            self.id = id
            self.name = name
            self.projectId = projectId
            self.`public` = `public`
            self.updatedAt = updatedAt
        }
    }
}
