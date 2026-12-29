public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Creator: Hashable, Sendable, JSON.Coded {
        public var uid: String
        public var avatar: String?
        public var name: String?
        public var type: Vercel.Creator.TypeValue?
        public var username: String?

        public init(uid: String, avatar: String? = nil, name: String? = nil, type: Vercel.Creator.TypeValue? = nil, username: String? = nil) {
            self.uid = uid
            self.avatar = avatar
            self.name = name
            self.type = type
            self.username = username
        }
    }
}

extension Vercel.Creator.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "app": .app
            case "integration": .integration
            case "project": .project
            case "system": .system
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .app: "app"
        case .integration: "integration"
        case .project: "project"
        case .system: "system"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension Vercel.Creator {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case app
        case integration
        case project
        case system
        case user
        case other(String)
    }
}
