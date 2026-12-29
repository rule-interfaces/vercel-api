public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Query: Hashable, Sendable, JSON.Coded {
        public var since: String
        public var until: String
        public var filter: String?

        public init(since: String, until: String, filter: String? = nil) {
            self.since = since
            self.until = until
            self.filter = filter
        }
    }
}
