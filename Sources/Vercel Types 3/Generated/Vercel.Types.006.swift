import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAccessGroupReply: Hashable, Sendable, JSON.Coded {
        @Named("accessGroupId")
        public var accessGroupId: String
        @Named("createdAt")
        public var createdAt: String
        public var entitlements: [String]
        @Named("membersCount")
        public var membersCount: Double
        public var name: String
        @Named("projectsCount")
        public var projectsCount: Double
        @Named("teamId")
        public var teamId: String
        @Named("updatedAt")
        public var updatedAt: String
        @Named("teamPermissions")
        public var teamPermissions: [String]?
        @Named("teamRoles")
        public var teamRoles: [String]?

        public init(
            accessGroupId: String,
            createdAt: String,
            entitlements: [String],
            membersCount: Double,
            name: String,
            projectsCount: Double,
            teamId: String,
            updatedAt: String,
            teamPermissions: [String]? = nil,
            teamRoles: [String]? = nil
        ) {
            self.accessGroupId = accessGroupId
            self.createdAt = createdAt
            self.entitlements = entitlements
            self.membersCount = membersCount
            self.name = name
            self.projectsCount = projectsCount
            self.teamId = teamId
            self.updatedAt = updatedAt
            self.teamPermissions = teamPermissions
            self.teamRoles = teamRoles
        }
    }
}
