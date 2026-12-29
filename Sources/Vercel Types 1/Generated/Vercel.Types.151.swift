public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedUser: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var username: String

        public init(email: String, username: String) {
            self.email = email
            self.username = username
        }
    }
}
