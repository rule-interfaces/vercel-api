import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    public enum Source2: Hashable, Sendable, JSON.Coded {
        indirect case selfServed(Vercel.Source2.SelfServed)
        indirect case integration(Vercel.Source2.Integration)
        case other(JSON)
    }
}

extension Vercel.Source2.SelfServed.DefaultFor {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eve-tracing": .eveTracing
            case "nextjs-tracing": .nextjsTracing
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eveTracing: "eve-tracing"
        case .nextjsTracing: "nextjs-tracing"
        case .other(let value): value
        }
    }
}

extension Vercel.Source2.SelfServed.Kind {
    public var description: String { rawValue }
}

extension Vercel.Source2.SelfServed {
    public enum DefaultFor: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eveTracing
        case nextjsTracing
        case other(String)
    }
}

extension Vercel.Source2.SelfServed {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case selfServed = "self-served"
    }
}

extension Vercel.Source2.Integration.Kind {
    public var description: String { rawValue }
}

extension Vercel.Source2.Integration {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integration
    }
}

extension Vercel.Source2 {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("integration") { return .integration(try Vercel.Source2.Integration.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("self-served") { return .selfServed(try Vercel.Source2.SelfServed.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .selfServed(let value): try Vercel.Source2.SelfServed.coder.json(value)
                case .integration(let value): try Vercel.Source2.Integration.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Source2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SelfServed: Hashable, Sendable, JSON.Coded {
        public let kind: Vercel.Source2.SelfServed.Kind
        @Named("defaultFor")
        public var defaultFor: Vercel.Source2.SelfServed.DefaultFor?

        public init(defaultFor: Vercel.Source2.SelfServed.DefaultFor? = nil) {
            self.defaultFor = defaultFor
            self.kind = .selfServed
        }

        private init(kind: Vercel.Source2.SelfServed.Kind, defaultFor: Vercel.Source2.SelfServed.DefaultFor?) {
            self.kind = kind
            self.defaultFor = defaultFor
        }
    }
}

extension Vercel.Source2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Integration: Hashable, Sendable, JSON.Coded {
        @Named("integrationConfigurationId")
        public var integrationConfigurationId: String
        @Named("integrationId")
        public var integrationId: String
        public let kind: Vercel.Source2.Integration.Kind
        @Named("externalResourceId")
        public var externalResourceId: String?
        @Named("resourceId")
        public var resourceId: String?

        public init(integrationConfigurationId: String, integrationId: String, externalResourceId: String? = nil, resourceId: String? = nil) {
            self.integrationConfigurationId = integrationConfigurationId
            self.integrationId = integrationId
            self.externalResourceId = externalResourceId
            self.resourceId = resourceId
            self.kind = .integration
        }

        private init(integrationConfigurationId: String, integrationId: String, kind: Vercel.Source2.Integration.Kind, externalResourceId: String?, resourceId: String?) {
            self.integrationConfigurationId = integrationConfigurationId
            self.integrationId = integrationId
            self.kind = kind
            self.externalResourceId = externalResourceId
            self.resourceId = resourceId
        }
    }
}
