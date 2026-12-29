public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseHas: Hashable, Sendable, JSON.Coded {
        public var type: Vercel.ResponseHas.TypeValue
        public var key: String?
        public var value: Vercel.Value3?

        public init(type: Vercel.ResponseHas.TypeValue, key: String? = nil, value: Vercel.Value3? = nil) {
            self.type = type
            self.key = key
            self.value = value
        }
    }
}

extension Vercel.ResponseHas.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "response_header": .responseHeader
            case "response_status": .responseStatus
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .responseHeader: "response_header"
        case .responseStatus: "response_status"
        case .other(let value): value
        }
    }
}

extension Vercel.ResponseHas {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case responseHeader
        case responseStatus
        case other(String)
    }
}
