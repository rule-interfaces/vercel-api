import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    public enum Environments2: Hashable, Sendable, JSON.Coded {
        indirect case system(Vercel.Environments2.System)
        indirect case custom(Vercel.Environments2.Custom)
        case other(JSON)
    }
}

extension Vercel.Environments2.System.Target {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "preview": .preview
            case "production": .production
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .preview: "preview"
        case .production: "production"
        case .other(let value): value
        }
    }
}

extension Vercel.Environments2.System.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Environments2.System {
    public enum Target: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case preview
        case production
        case other(String)
    }
}

extension Vercel.Environments2.System {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case system
    }
}

extension Vercel.Environments2.Custom.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Environments2.Custom {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case custom
    }
}

extension Vercel.Environments2 {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("system") { return .system(try Vercel.Environments2.System.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("custom") { return .custom(try Vercel.Environments2.Custom.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .system(let value): try Vercel.Environments2.System.coder.json(value)
                case .custom(let value): try Vercel.Environments2.Custom.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Environments2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct System: Hashable, Sendable, JSON.Coded {
        public var target: Vercel.Environments2.System.Target
        public let type: Vercel.Environments2.System.TypeValue

        public init(target: Vercel.Environments2.System.Target) {
            self.target = target
            self.type = .system
        }

        private init(target: Vercel.Environments2.System.Target, type: Vercel.Environments2.System.TypeValue) {
            self.target = target
            self.type = type
        }
    }
}

extension Vercel.Environments2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Custom: Hashable, Sendable, JSON.Coded {
        @Named("environmentId")
        public var environmentId: String
        public let type: Vercel.Environments2.Custom.TypeValue

        public init(environmentId: String) {
            self.environmentId = environmentId
            self.type = .custom
        }

        private init(environmentId: String, type: Vercel.Environments2.Custom.TypeValue) {
            self.environmentId = environmentId
            self.type = type
        }
    }
}
