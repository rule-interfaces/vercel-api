import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VcrRepositoryPermission: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: String
        @Named("repositoryId")
        public var repositoryId: String
        @Named("teamId")
        public var teamId: String
        @Named("teamSlug")
        public var teamSlug: String

        public init(createdAt: String, repositoryId: String, teamId: String, teamSlug: String) {
            self.createdAt = createdAt
            self.repositoryId = repositoryId
            self.teamId = teamId
            self.teamSlug = teamSlug
        }
    }
}
