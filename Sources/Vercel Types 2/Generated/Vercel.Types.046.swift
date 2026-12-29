import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Organization: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: String
        @Named("organizationId")
        public var organizationId: String
        public var slug: String
        @Named("teamCount")
        public var teamCount: Double
        @Named("teamId")
        public var teamId: String
        @Named("updatedAt")
        public var updatedAt: String
        public var avatar: String?
        public var name: String?
        @Named("requiresAuthentication")
        public var requiresAuthentication: Bool?
        @Named("userRole")
        public var userRole: String?

        public init(
            createdAt: String,
            organizationId: String,
            slug: String,
            teamCount: Double,
            teamId: String,
            updatedAt: String,
            avatar: String? = nil,
            name: String? = nil,
            requiresAuthentication: Bool? = nil,
            userRole: String? = nil
        ) {
            self.createdAt = createdAt
            self.organizationId = organizationId
            self.slug = slug
            self.teamCount = teamCount
            self.teamId = teamId
            self.updatedAt = updatedAt
            self.avatar = avatar
            self.name = name
            self.requiresAuthentication = requiresAuthentication
            self.userRole = userRole
        }
    }
}
