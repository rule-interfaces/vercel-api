import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OidcTokenConfig: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        @Named("issuerMode")
        public var issuerMode: Vercel.OidcTokenConfig.IssuerMode?

        public init(enabled: Bool? = nil, issuerMode: Vercel.OidcTokenConfig.IssuerMode? = nil) {
            self.enabled = enabled
            self.issuerMode = issuerMode
        }
    }
}

extension Vercel.OidcTokenConfig.IssuerMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "global": .global
            case "team": .team
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .global: "global"
        case .team: "team"
        case .other(let value): value
        }
    }
}

extension Vercel.OidcTokenConfig {
    public enum IssuerMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case global
        case team
        case other(String)
    }
}
