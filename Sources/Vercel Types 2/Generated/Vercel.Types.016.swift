public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Revoke: Hashable, Sendable, JSON.Coded {
        public var secret: String
        public var regenerate: Bool

        public init(secret: String, regenerate: Bool) {
            self.secret = secret
            self.regenerate = regenerate
        }
    }
}
