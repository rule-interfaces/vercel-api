import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Shortcuts: Hashable, Sendable, JSON.Coded {
        public var type: Vercel.Shortcuts.TypeValue
        public var name: String
        @Named("callbackId")
        public var callbackId: String
        public var description: String

        public init(type: Vercel.Shortcuts.TypeValue, name: String, callbackId: String, description: String) {
            self.type = type
            self.name = name
            self.callbackId = callbackId
            self.description = description
        }
    }
}

extension Vercel.Shortcuts.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "global": .global
            case "message": .message
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .global: "global"
        case .message: "message"
        case .other(let value): value
        }
    }
}

extension Vercel.Shortcuts {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case global
        case message
        case other(String)
    }
}
