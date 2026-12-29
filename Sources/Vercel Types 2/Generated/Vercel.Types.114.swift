import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Next17: Hashable, Sendable, JSON.Coded {
        @Named("dsyncMode")
        public var dsyncMode: Vercel.Next17.DsyncMode

        public init(dsyncMode: Vercel.Next17.DsyncMode) {
            self.dsyncMode = dsyncMode
        }
    }
}

extension Vercel.Next17.DsyncMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "organization": .organization
            case "team": .team
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .organization: "organization"
        case .team: "team"
        case .other(let value): value
        }
    }
}

extension Vercel.Next17 {
    public enum DsyncMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case organization
        case team
        case other(String)
    }
}
