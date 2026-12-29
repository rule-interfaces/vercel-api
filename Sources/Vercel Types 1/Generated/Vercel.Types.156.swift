public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FromAccount: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: Vercel.FromAccount.TypeValue
        public var slug: String?
        public var username: String?

        public init(id: String, type: Vercel.FromAccount.TypeValue, slug: String? = nil, username: String? = nil) {
            self.id = id
            self.type = type
            self.slug = slug
            self.username = username
        }
    }
}

extension Vercel.FromAccount.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "team": .team
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .team: "team"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension Vercel.FromAccount {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case team
        case user
        case other(String)
    }
}
