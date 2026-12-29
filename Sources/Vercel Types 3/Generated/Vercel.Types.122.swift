public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    public enum To: Hashable, Sendable, JSON.Coded {
        indirect case allCustom(Vercel.To.AllCustom)
        indirect case allCustom2(Vercel.To.AllCustom2)
        case other(JSON)
    }
}

extension Vercel.To.AllCustom2.Preset {
    public var description: String { rawValue }
}

extension Vercel.To.AllCustom2 {
    public enum Preset: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case allCustom = "all-custom"
    }
}

extension Vercel.To {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["preset"] == .string("all-custom") { return .allCustom2(try Vercel.To.AllCustom2.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["slugs"]) { return .allCustom(try Vercel.To.AllCustom.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .allCustom(let value): try Vercel.To.AllCustom.coder.json(value)
                case .allCustom2(let value): try Vercel.To.AllCustom2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.To {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllCustom: Hashable, Sendable, JSON.Coded {
        public var slugs: [String]
        public var preset: String?

        public init(slugs: [String], preset: String? = nil) {
            self.slugs = slugs
            self.preset = preset
        }
    }
}

extension Vercel.To {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllCustom2: Hashable, Sendable, JSON.Coded {
        public let preset: Vercel.To.AllCustom2.Preset
        public var slugs: [String]?

        public init(slugs: [String]? = nil) {
            self.slugs = slugs
            self.preset = .allCustom
        }

        private init(preset: Vercel.To.AllCustom2.Preset, slugs: [String]?) {
            self.preset = preset
            self.slugs = slugs
        }
    }
}
