public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    public enum Flags: Hashable, Sendable, JSON.Coded {
        indirect case object(Vercel.Flags.Object)
        indirect case list([JSON])
        case other(JSON)
    }
}

extension Vercel.Flags.Object.Definitions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Options: Hashable, Sendable, JSON.Coded {
        public var label: String?
        public var value: Vercel.FlagJSONValue?

        public init(label: String? = nil, value: Vercel.FlagJSONValue? = nil) {
            self.label = label
            self.value = value
        }
    }
}

extension Vercel.Flags.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Definitions: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var options: [Vercel.Flags.Object.Definitions.Options]?
        public var url: String?

        public init(description: String? = nil, options: [Vercel.Flags.Object.Definitions.Options]? = nil, url: String? = nil) {
            self.description = description
            self.options = options
            self.url = url
        }
    }
}

extension Vercel.Flags {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["definitions"]) { return .object(try Vercel.Flags.Object.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(JSON.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try Vercel.Flags.Object.coder.json(value)
                case .list(let value): try JSON.Array(JSON.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Flags {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var definitions: [String: Vercel.Flags.Object.Definitions]

        public init(definitions: [String: Vercel.Flags.Object.Definitions]) {
            self.definitions = definitions
        }
    }
}
