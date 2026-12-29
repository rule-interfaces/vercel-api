public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Next16: Hashable, Sendable, JSON.Coded {
        public var mode: Vercel.Next16.Mode

        public init(mode: Vercel.Next16.Mode) {
            self.mode = mode
        }
    }
}

extension Vercel.Next16.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "optional": .optional
            case "required": .required
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .optional: "optional"
        case .required: "required"
        case .other(let value): value
        }
    }
}

extension Vercel.Next16 {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case optional
        case required
        case other(String)
    }
}
