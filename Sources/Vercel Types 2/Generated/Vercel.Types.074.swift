import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OidcTokenConfig2: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        @Named("issuerMode")
        public var issuerMode: Vercel.OidcTokenConfig2.IssuerMode?

        public init(enabled: Bool? = nil, issuerMode: Vercel.OidcTokenConfig2.IssuerMode? = nil) {
            self.enabled = enabled
            self.issuerMode = issuerMode
        }
    }
}

extension Vercel.OidcTokenConfig2.IssuerMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "team": .team
            case "global": .global
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .team: "team"
        case .global: "global"
        case .other(let value): value
        }
    }
}

extension Vercel.OidcTokenConfig2 {
    public enum IssuerMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case team
        case global
        case other(String)
    }
}
