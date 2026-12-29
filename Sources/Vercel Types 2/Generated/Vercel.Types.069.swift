public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OidcTokenClaims: Hashable, Sendable, JSON.Coded {
        public var aud: String
        public var environment: String
        public var iss: String
        public var owner: String
        public var ownerId: String
        public var project: String
        public var projectId: String
        public var scope: String
        public var sub: String
        public var customEnvironmentId: String?
        public var deploymentId: String?
        public var mfeGroupIds: [String]?
        public var plan: String?
        public var projectTier: String?

        public init(
            aud: String,
            environment: String,
            iss: String,
            owner: String,
            ownerId: String,
            project: String,
            projectId: String,
            scope: String,
            sub: String,
            customEnvironmentId: String? = nil,
            deploymentId: String? = nil,
            mfeGroupIds: [String]? = nil,
            plan: String? = nil,
            projectTier: String? = nil
        ) {
            self.aud = aud
            self.environment = environment
            self.iss = iss
            self.owner = owner
            self.ownerId = ownerId
            self.project = project
            self.projectId = projectId
            self.scope = scope
            self.sub = sub
            self.customEnvironmentId = customEnvironmentId
            self.deploymentId = deploymentId
            self.mfeGroupIds = mfeGroupIds
            self.plan = plan
            self.projectTier = projectTier
        }
    }
}
