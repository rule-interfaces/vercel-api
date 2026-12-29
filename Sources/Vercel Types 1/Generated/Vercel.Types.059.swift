public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Creator5: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: Vercel.Creator5.TypeValue
        public var name: String?

        public init(id: String, type: Vercel.Creator5.TypeValue, name: String? = nil) {
            self.id = id
            self.type = type
            self.name = name
        }
    }
}

extension Vercel.Creator5.TypeValue {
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

extension Vercel.Creator5 {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case app
        case integration
        case project
        case system
        case user
        case other(String)
    }
}
