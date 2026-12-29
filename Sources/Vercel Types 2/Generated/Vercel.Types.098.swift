import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Next7: Hashable, Sendable, JSON.Coded {
        @Named("envId")
        public var envId: Vercel.Next7.EnvId
        @Named("perimeterId")
        public var perimeterId: String
        @Named("enableBuilds")
        public var enableBuilds: Bool?
        @Named("enableFunctions")
        public var enableFunctions: Bool?

        public init(envId: Vercel.Next7.EnvId, perimeterId: String, enableBuilds: Bool? = nil, enableFunctions: Bool? = nil) {
            self.envId = envId
            self.perimeterId = perimeterId
            self.enableBuilds = enableBuilds
            self.enableFunctions = enableFunctions
        }
    }
}

extension Vercel.Next7.EnvId.Choice {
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

extension Vercel.Next7.EnvId {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("preview"), .string("production")].contains(json) { return .choice(try Vercel.Next7.EnvId.Choice.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .choice(let value): try Vercel.Next7.EnvId.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Next7.EnvId {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case preview
        case production
        case other(String)
    }
}

extension Vercel.Next7 {
    public enum EnvId: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case choice(Vercel.Next7.EnvId.Choice)
        case other(JSON)
    }
}
