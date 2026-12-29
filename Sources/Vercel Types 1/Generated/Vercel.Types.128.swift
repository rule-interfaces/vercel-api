public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BotIdRoutes: Hashable, Sendable, JSON.Coded {
        public var method: String
        public var path: String

        public init(method: String, path: String) {
            self.method = method
            self.path = path
        }
    }
}
