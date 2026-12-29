import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Domains: Hashable, Sendable, JSON.Coded {
        @Named("apexName")
        public var apexName: String
        public var name: String
        @Named("projectId")
        public var projectId: String
        public var verified: Bool
        @Named("createdAt")
        public var createdAt: Double?
        @Named("customEnvironmentId")
        public var customEnvironmentId: String?
        @Named("gitBranch")
        public var gitBranch: String?
        public var redirect: String?
        @Named("redirectStatusCode")
        public var redirectStatusCode: Double?
        @Named("updatedAt")
        public var updatedAt: Double?
        public var verification: [Vercel.Domains.Verification]?

        public init(
            apexName: String,
            name: String,
            projectId: String,
            verified: Bool,
            createdAt: Double? = nil,
            customEnvironmentId: String? = nil,
            gitBranch: String? = nil,
            redirect: String? = nil,
            redirectStatusCode: Double? = nil,
            updatedAt: Double? = nil,
            verification: [Vercel.Domains.Verification]? = nil
        ) {
            self.apexName = apexName
            self.name = name
            self.projectId = projectId
            self.verified = verified
            self.createdAt = createdAt
            self.customEnvironmentId = customEnvironmentId
            self.gitBranch = gitBranch
            self.redirect = redirect
            self.redirectStatusCode = redirectStatusCode
            self.updatedAt = updatedAt
            self.verification = verification
        }
    }
}

extension Vercel.Domains {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Verification: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public var reason: String
        public var type: String
        public var value: String

        public init(domain: String, reason: String, type: String, value: String) {
            self.domain = domain
            self.reason = reason
            self.type = type
            self.value = value
        }
    }
}
