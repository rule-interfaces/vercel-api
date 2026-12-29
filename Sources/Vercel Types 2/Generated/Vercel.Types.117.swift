public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    public enum Next19: Hashable, Sendable, JSON.Coded {
        indirect case object(Vercel.Next19.Object)
        indirect case limited(Vercel.Next19.Limited)
        case other(JSON)
    }
}

extension Vercel.Next19.Object.Access {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "default": .`default`
            case "none": .none
            case "unlimited": .unlimited
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`default`: "default"
        case .none: "none"
        case .unlimited: "unlimited"
        case .other(let value): value
        }
    }
}

extension Vercel.Next19.Object {
    public enum Access: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case none
        case unlimited
        case other(String)
    }
}

extension Vercel.Next19.Limited.Access {
    public var description: String { rawValue }
}

extension Vercel.Next19.Limited {
    public enum Access: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case limited
    }
}

extension Vercel.Next19 {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["access"] == .string("limited") { return .limited(try Vercel.Next19.Limited.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["access"]) { return .object(try Vercel.Next19.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try Vercel.Next19.Object.coder.json(value)
                case .limited(let value): try Vercel.Next19.Limited.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Next19 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var access: Vercel.Next19.Object.Access

        public init(access: Vercel.Next19.Object.Access) {
            self.access = access
        }
    }
}

extension Vercel.Next19 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Limited: Hashable, Sendable, JSON.Coded {
        public let access: Vercel.Next19.Limited.Access
        public var limit: String

        public init(limit: String) {
            self.limit = limit
            self.access = .limited
        }

        private init(access: Vercel.Next19.Limited.Access, limit: String) {
            self.access = access
            self.limit = limit
        }
    }
}
