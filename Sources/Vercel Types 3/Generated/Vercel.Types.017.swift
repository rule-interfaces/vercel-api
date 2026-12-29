public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OidcProviders: Hashable, Sendable, JSON.Coded {
        public var to: Vercel.To2
        public var claims: [String: [String]]
        public var label: String?

        public init(to: Vercel.To2, claims: [String: [String]], label: String? = nil) {
            self.to = to
            self.claims = claims
            self.label = label
        }
    }
}
