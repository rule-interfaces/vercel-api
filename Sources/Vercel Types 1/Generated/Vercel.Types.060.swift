import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items2: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items3: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var hash: String

        public init(id: String, hash: String) {
            self.id = id
            self.hash = hash
        }
    }
}

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items4: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("allowlistScope")
        public var allowlistScope: Vercel.Items4.AllowlistScope?

        public init(id: String, allowlistScope: Vercel.Items4.AllowlistScope? = nil) {
            self.id = id
            self.allowlistScope = allowlistScope
        }
    }
}

extension Vercel.Items4.AllowlistScope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "origin": .origin
            case "url": .url
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .origin: "origin"
        case .url: "url"
        case .other(let value): value
        }
    }
}

extension Vercel.Items4 {
    public enum AllowlistScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case origin
        case url
        case other(String)
    }
}
