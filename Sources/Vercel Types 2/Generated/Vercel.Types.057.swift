import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Providers: Hashable, Sendable, JSON.Coded {
        public var scope: Vercel.Providers.Scope?
        @Named("geoRegion")
        public var geoRegion: String?

        public init(scope: Vercel.Providers.Scope? = nil, geoRegion: String? = nil) {
            self.scope = scope
            self.geoRegion = geoRegion
        }
    }
}

extension Vercel.Providers.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "zone": .zone
            case "global": .global
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .zone: "zone"
        case .global: "global"
        case .other(let value): value
        }
    }
}

extension Vercel.Providers {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case zone
        case global
        case other(String)
    }
}
