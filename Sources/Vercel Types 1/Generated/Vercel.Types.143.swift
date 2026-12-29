import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    public enum Environments3: Hashable, Sendable, JSON.Coded {
        indirect case system(Vercel.Environments3.System)
        indirect case custom(Vercel.Environments3.Custom)
        case other(JSON)
    }
}

extension Vercel.Environments3.System.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Environments3.System.Target {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "production": .production
            case "preview": .preview
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .production: "production"
        case .preview: "preview"
        case .other(let value): value
        }
    }
}

extension Vercel.Environments3.System {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case system
    }
}

extension Vercel.Environments3.System {
    public enum Target: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case production
        case preview
        case other(String)
    }
}

extension Vercel.Environments3.Custom.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Environments3.Custom {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case custom
    }
}

extension Vercel.Environments3 {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("system") { return .system(try Vercel.Environments3.System.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("custom") { return .custom(try Vercel.Environments3.Custom.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .system(let value): try Vercel.Environments3.System.coder.json(value)
                case .custom(let value): try Vercel.Environments3.Custom.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Environments3 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct System: Hashable, Sendable, JSON.Coded {
        public let type: Vercel.Environments3.System.TypeValue
        public var target: Vercel.Environments3.System.Target

        public init(target: Vercel.Environments3.System.Target) {
            self.target = target
            self.type = .system
        }

        private init(type: Vercel.Environments3.System.TypeValue, target: Vercel.Environments3.System.Target) {
            self.type = type
            self.target = target
        }
    }
}

extension Vercel.Environments3 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Custom: Hashable, Sendable, JSON.Coded {
        public let type: Vercel.Environments3.Custom.TypeValue
        @Named("environmentId")
        public var environmentId: String

        public init(environmentId: String) {
            self.environmentId = environmentId
            self.type = .custom
        }

        private init(type: Vercel.Environments3.Custom.TypeValue, environmentId: String) {
            self.type = type
            self.environmentId = environmentId
        }
    }
}
