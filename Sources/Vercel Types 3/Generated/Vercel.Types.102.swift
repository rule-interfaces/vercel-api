public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserAuthorization: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var scopes: [String]?

        public init(enabled: Bool, scopes: [String]? = nil) {
            self.enabled = enabled
            self.scopes = scopes
        }
    }
}
