public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_2

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Platform: Hashable, Sendable, JSON.Coded {
        public var creator: Vercel.Platform.Creator
        public var origin: Vercel.Platform.Origin
        public var source: Vercel.NewTeam
        public var meta: [String: String]?

        public init(creator: Vercel.Platform.Creator, origin: Vercel.Platform.Origin, source: Vercel.NewTeam, meta: [String: String]? = nil) {
            self.creator = creator
            self.origin = origin
            self.source = source
            self.meta = meta
        }
    }
}

extension Vercel.Platform.Origin.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "id": .id
            case "url": .url
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .id: "id"
        case .url: "url"
        case .other(let value): value
        }
    }
}

extension Vercel.Platform.Origin {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case id
        case url
        case other(String)
    }
}

extension Vercel.Platform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Creator: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var avatar: String?

        public init(name: String, avatar: String? = nil) {
            self.name = name
            self.avatar = avatar
        }
    }
}

extension Vercel.Platform {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Origin: Hashable, Sendable, JSON.Coded {
        public var type: Vercel.Platform.Origin.TypeValue
        public var value: String

        public init(type: Vercel.Platform.Origin.TypeValue, value: String) {
            self.type = type
            self.value = value
        }
    }
}
