import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_3

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrustedSources: Hashable, Sendable, JSON.Coded {
        @Named("enableVercelCiSameRepository")
        public var enableVercelCiSameRepository: Bool?
        @Named("oidcProviders")
        public var oidcProviders: [String: [Vercel.TrustedSources.OidcProviders]]?
        public var projects: [String: Vercel.TrustedSources.Projects]?

        public init(enableVercelCiSameRepository: Bool? = nil, oidcProviders: [String: [Vercel.TrustedSources.OidcProviders]]? = nil, projects: [String: Vercel.TrustedSources.Projects]? = nil) {
            self.enableVercelCiSameRepository = enableVercelCiSameRepository
            self.oidcProviders = oidcProviders
            self.projects = projects
        }
    }
}

extension Vercel.TrustedSources.Projects {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomAllow: Hashable, Sendable, JSON.Coded {
        public var from: Vercel.To
        public var to: Vercel.To

        public init(from: Vercel.To, to: Vercel.To) {
            self.from = from
            self.to = to
        }
    }
}

extension Vercel.TrustedSources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OidcProviders: Hashable, Sendable, JSON.Coded {
        public var to: Vercel.To
        public var claims: [String: [String]]
        public var label: String?

        public init(to: Vercel.To, claims: [String: [String]], label: String? = nil) {
            self.to = to
            self.claims = claims
            self.label = label
        }
    }
}

extension Vercel.TrustedSources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Projects: Hashable, Sendable, JSON.Coded {
        @Named("customAllow")
        public var customAllow: [Vercel.TrustedSources.Projects.CustomAllow]?
        public var label: String?

        public init(customAllow: [Vercel.TrustedSources.Projects.CustomAllow]? = nil, label: String? = nil) {
            self.customAllow = customAllow
            self.label = label
        }
    }
}
