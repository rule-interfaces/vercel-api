import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Values: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var scope: String?
        @Named("expiresAt")
        public var expiresAt: Int64?

        public init(value: String, scope: String? = nil, expiresAt: Int64? = nil) {
            self.value = value
            self.scope = scope
            self.expiresAt = expiresAt
        }
    }
}
