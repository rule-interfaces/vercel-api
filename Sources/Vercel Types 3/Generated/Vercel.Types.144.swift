public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var username: String

        public init(id: String, username: String) {
            self.id = id
            self.username = username
        }
    }
}
