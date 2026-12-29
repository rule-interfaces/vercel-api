public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Source: Hashable, Sendable, JSON.Coded {
        public var event: String
        public var kind: Vercel.Source.Kind
        public var sampled: Bool?

        public init(event: String, kind: Vercel.Source.Kind, sampled: Bool? = nil) {
            self.event = event
            self.kind = kind
            self.sampled = sampled
        }
    }
}

extension Vercel.Source.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "raw": .raw
            case "aggregate": .aggregate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .raw: "raw"
        case .aggregate: "aggregate"
        case .other(let value): value
        }
    }
}

extension Vercel.Source {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case raw
        case aggregate
        case other(String)
    }
}
