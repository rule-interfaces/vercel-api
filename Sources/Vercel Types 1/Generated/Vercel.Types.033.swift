public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Bitbucket2: Hashable, Sendable, JSON.Coded {
        public var login: String?

        public init(login: String? = nil) {
            self.login = login
        }
    }
}
