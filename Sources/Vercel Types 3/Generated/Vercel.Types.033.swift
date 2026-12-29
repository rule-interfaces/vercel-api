public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User2: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var id: String
        public var username: String
        public var avatar: String?
        public var name: String?

        public init(email: String, id: String, username: String, avatar: String? = nil, name: String? = nil) {
            self.email = email
            self.id = id
            self.username = username
            self.avatar = avatar
            self.name = name
        }
    }
}
