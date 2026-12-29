public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_4

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InjectionRules: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public var headers: [String: String]
        public var match: Vercel.Match3?

        public init(domain: String, headers: [String: String], match: Vercel.Match3? = nil) {
            self.domain = domain
            self.headers = headers
            self.match = match
        }
    }
}
