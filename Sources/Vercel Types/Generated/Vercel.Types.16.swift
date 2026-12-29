import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_3

extension Vercel {
    public enum NetworkPolicy: Hashable, Sendable, JSON.Coded {
        indirect case mode(Vercel.NetworkPolicy.Mode)
        indirect case allow(Vercel.NetworkPolicy.Allow)
        case other(JSON)
    }
}

extension Vercel.NetworkPolicy.Mode.ModeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow-all": .allowAll
            case "deny-all": .denyAll
            case "custom": .custom
            case "default-allow": .defaultAllow
            case "default-deny": .defaultDeny
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allowAll: "allow-all"
        case .denyAll: "deny-all"
        case .custom: "custom"
        case .defaultAllow: "default-allow"
        case .defaultDeny: "default-deny"
        case .other(let value): value
        }
    }
}

extension Vercel.NetworkPolicy.Mode {
    public enum ModeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allowAll
        case denyAll
        case custom
        case defaultAllow
        case defaultDeny
        case other(String)
    }
}

extension Vercel.NetworkPolicy.Allow.AllowValue {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                if json.isObject { return .object(try JSON.Dictionary(JSON.Array(Vercel.Allow.coder)).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .object(let value): try JSON.Dictionary(JSON.Array(Vercel.Allow.coder)).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.NetworkPolicy.Allow {
    public enum AllowValue: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case object([String: [Vercel.Allow]])
        case other(JSON)
    }
}

extension Vercel.NetworkPolicy {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["mode"]) { return .mode(try Vercel.NetworkPolicy.Mode.coder.parse(json: json)) }
                if json.isObject { return .allow(try Vercel.NetworkPolicy.Allow.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .mode(let value): try Vercel.NetworkPolicy.Mode.coder.json(value)
                case .allow(let value): try Vercel.NetworkPolicy.Allow.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.NetworkPolicy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mode: Hashable, Sendable, JSON.Coded {
        public var mode: Vercel.NetworkPolicy.Mode.ModeValue
        @Named("allowedDomains")
        public var allowedDomains: [String]?
        @Named("allowedCIDRs")
        public var allowedCidrs: [String]?
        @Named("deniedCIDRs")
        public var deniedCidrs: [String]?
        @Named("injectionRules")
        public var injectionRules: [Vercel.InjectionRules]?

        public init(
            mode: Vercel.NetworkPolicy.Mode.ModeValue,
            allowedDomains: [String]? = nil,
            allowedCidrs: [String]? = nil,
            deniedCidrs: [String]? = nil,
            injectionRules: [Vercel.InjectionRules]? = nil
        ) {
            self.mode = mode
            self.allowedDomains = allowedDomains
            self.allowedCidrs = allowedCidrs
            self.deniedCidrs = deniedCidrs
            self.injectionRules = injectionRules
        }
    }
}

extension Vercel.NetworkPolicy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Allow: Hashable, Sendable, JSON.Coded {
        public var allow: Vercel.NetworkPolicy.Allow.AllowValue?
        public var subnets: Vercel.Subnets?

        public init(allow: Vercel.NetworkPolicy.Allow.AllowValue? = nil, subnets: Vercel.Subnets? = nil) {
            self.allow = allow
            self.subnets = subnets
        }
    }
}
