import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_2

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceRegion: Hashable, Sendable, JSON.Coded {
        public var scope: Vercel.InferenceRegion.Scope?
        @Named("geoRegion")
        public var geoRegion: String?
        public var providers: [String: Vercel.Providers?]?

        public init(scope: Vercel.InferenceRegion.Scope? = nil, geoRegion: String? = nil, providers: [String: Vercel.Providers?]? = nil) {
            self.scope = scope
            self.geoRegion = geoRegion
            self.providers = providers
        }
    }
}

extension Vercel.InferenceRegion.Scope {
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

extension Vercel.InferenceRegion {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case zone
        case global
        case other(String)
    }
}
