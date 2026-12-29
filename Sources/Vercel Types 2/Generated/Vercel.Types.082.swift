public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Locale: Hashable, Sendable, JSON.Coded {
        public var cookie: String?
        public var redirect: [String: String]?

        public init(cookie: String? = nil, redirect: [String: String]? = nil) {
            self.cookie = cookie
            self.redirect = redirect
        }
    }
}
