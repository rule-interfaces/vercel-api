public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Error2: Hashable, Sendable, JSON.Coded {
        public var code: Vercel.Error2.Code
        public var message: String

        public init(code: Vercel.Error2.Code, message: String) {
            self.code = code
            self.message = message
        }
    }
}

extension Vercel.Error2.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "conflict": .conflict
            case "internal_server_error": .internalServerError
            case "invalid_state": .invalidState
            case "not_found": .notFound
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .conflict: "conflict"
        case .internalServerError: "internal_server_error"
        case .invalidState: "invalid_state"
        case .notFound: "not_found"
        case .other(let value): value
        }
    }
}

extension Vercel.Error2 {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case conflict
        case internalServerError
        case invalidState
        case notFound
        case other(String)
    }
}
