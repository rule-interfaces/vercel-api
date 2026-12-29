import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Policy: Hashable, Sendable, JSON.Coded {
        public var claims: [Vercel.Policy.Claims]
        @Named("clientId")
        public var clientId: String
        @Named("createdAt")
        public var createdAt: Double
        @Named("issuerUrl")
        public var issuerUrl: String
        public var permissions: [String]
        @Named("policyId")
        public var policyId: String
        @Named("teamId")
        public var teamId: String
        @Named("updatedAt")
        public var updatedAt: Double
        @Named("accessTokenTtl")
        public var accessTokenTtl: Double?
        public var name: String?
        public var resources: Vercel.Policy.Resources?

        public init(
            claims: [Vercel.Policy.Claims],
            clientId: String,
            createdAt: Double,
            issuerUrl: String,
            permissions: [String],
            policyId: String,
            teamId: String,
            updatedAt: Double,
            accessTokenTtl: Double? = nil,
            name: String? = nil,
            resources: Vercel.Policy.Resources? = nil
        ) {
            self.claims = claims
            self.clientId = clientId
            self.createdAt = createdAt
            self.issuerUrl = issuerUrl
            self.permissions = permissions
            self.policyId = policyId
            self.teamId = teamId
            self.updatedAt = updatedAt
            self.accessTokenTtl = accessTokenTtl
            self.name = name
            self.resources = resources
        }
    }
}

extension Vercel.Policy.Claims {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Values: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var wildcards: Bool

        public init(value: String, wildcards: Bool) {
            self.value = value
            self.wildcards = wildcards
        }
    }
}

extension Vercel.Policy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Claims: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var values: [Vercel.Policy.Claims.Values]

        public init(name: String, values: [Vercel.Policy.Claims.Values]) {
            self.name = name
            self.values = values
        }
    }
}

extension Vercel.Policy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Resources: Hashable, Sendable, JSON.Coded {
        @Named("projectIds")
        public var projectIds: [String]

        public init(projectIds: [String]) {
            self.projectIds = projectIds
        }
    }
}
