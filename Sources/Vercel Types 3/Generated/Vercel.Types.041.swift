import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomClaims: Hashable, Sendable, JSON.Coded {
        public var roles: [String]?
        @Named("defaultRole")
        public var defaultRole: String?
        @Named("claimRules")
        public var claimRules: [Vercel.ClaimRules]?

        public init(roles: [String]? = nil, defaultRole: String? = nil, claimRules: [Vercel.ClaimRules]? = nil) {
            self.roles = roles
            self.defaultRole = defaultRole
            self.claimRules = claimRules
        }
    }
}
