import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    public enum Source3: Hashable, Sendable, JSON.Coded {
        indirect case any(Vercel.Source3.`Any`)
        indirect case object(Vercel.Source3.Object)
        case other(JSON)
    }
}

extension Vercel.Source3.`Any` {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["externalResourceId"]) { return .externalResourceId(try Vercel.Source3.`Any`.ExternalResourceId.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["resourceId"]) { return .resourceId(try Vercel.Source3.`Any`.ResourceId.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["kind"]) { return .object(try Vercel.Source3.`Any`.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .externalResourceId(let value): try Vercel.Source3.`Any`.ExternalResourceId.coder.json(value)
                case .resourceId(let value): try Vercel.Source3.`Any`.ResourceId.coder.json(value)
                case .object(let value): try Vercel.Source3.`Any`.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Source3.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExternalResourceId: Hashable, Sendable, JSON.Coded {
        @Named("externalResourceId")
        public var externalResourceId: String
        public var kind: String?

        public init(externalResourceId: String, kind: String? = nil) {
            self.externalResourceId = externalResourceId
            self.kind = kind
        }
    }
}

extension Vercel.Source3.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceId: Hashable, Sendable, JSON.Coded {
        @Named("resourceId")
        public var resourceId: String
        public var kind: String?

        public init(resourceId: String, kind: String? = nil) {
            self.resourceId = resourceId
            self.kind = kind
        }
    }
}

extension Vercel.Source3.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var kind: String

        public init(kind: String) {
            self.kind = kind
        }
    }
}

extension Vercel.Source3 {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["kind"]) { return .object(try Vercel.Source3.Object.coder.parse(json: json)) }
                if json.isObject { return .any(try Vercel.Source3.`Any`.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .any(let value): try Vercel.Source3.`Any`.coder.json(value)
                case .object(let value): try Vercel.Source3.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Source3 {
    public enum `Any`: Hashable, Sendable, JSON.Coded {
        indirect case externalResourceId(Vercel.Source3.`Any`.ExternalResourceId)
        indirect case resourceId(Vercel.Source3.`Any`.ResourceId)
        indirect case object(Vercel.Source3.`Any`.Object)
        case other(JSON)
    }
}

extension Vercel.Source3 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var kind: String

        public init(kind: String) {
            self.kind = kind
        }
    }
}
