import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct APIKey: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        @Named("partialKey")
        public var partialKey: String
        @Named("teamId")
        public var teamId: String
        public var purpose: String
        @Named("activeAt")
        public var activeAt: Double
        @Named("createdAt")
        public var createdAt: Double
        @Named("createdBy")
        public var createdBy: String
        @Named("projectId")
        public var projectId: String?
        @Named("expiresAt")
        public var expiresAt: Double?
        @Named("leakedAt")
        public var leakedAt: Double?
        @Named("leakedUrl")
        public var leakedUrl: String?
        @Named("createdByAppId")
        public var createdByAppId: String?
        public var quota: Vercel.APIKeyQuota?
        public var metadata: JSON?

        public init(
            id: String,
            name: String,
            partialKey: String,
            teamId: String,
            purpose: String,
            activeAt: Double,
            createdAt: Double,
            createdBy: String,
            projectId: String? = nil,
            expiresAt: Double? = nil,
            leakedAt: Double? = nil,
            leakedUrl: String? = nil,
            createdByAppId: String? = nil,
            quota: Vercel.APIKeyQuota? = nil,
            metadata: JSON? = nil
        ) {
            self.id = id
            self.name = name
            self.partialKey = partialKey
            self.teamId = teamId
            self.purpose = purpose
            self.activeAt = activeAt
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.projectId = projectId
            self.expiresAt = expiresAt
            self.leakedAt = leakedAt
            self.leakedUrl = leakedUrl
            self.createdByAppId = createdByAppId
            self.quota = quota
            self.metadata = metadata
        }
    }
}
