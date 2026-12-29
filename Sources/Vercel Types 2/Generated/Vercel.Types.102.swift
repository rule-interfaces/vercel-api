import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Next11: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        @Named("issuerUrls")
        public var issuerUrls: [String]

        public init(enabled: Bool, issuerUrls: [String]) {
            self.enabled = enabled
            self.issuerUrls = issuerUrls
        }
    }
}
