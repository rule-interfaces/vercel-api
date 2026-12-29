public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BotIdRoutes2: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var method: Vercel.BotIdRoutes2.Method
        public var path: String

        public init(id: String, method: Vercel.BotIdRoutes2.Method, path: String) {
            self.id = id
            self.method = method
            self.path = path
        }
    }
}

extension Vercel.BotIdRoutes2.Method {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "*": .empty
            case "DELETE": .delete
            case "GET": .get
            case "HEAD": .head
            case "OPTIONS": .options
            case "PATCH": .patch
            case "POST": .post
            case "PUT": .put
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .empty: "*"
        case .delete: "DELETE"
        case .get: "GET"
        case .head: "HEAD"
        case .options: "OPTIONS"
        case .patch: "PATCH"
        case .post: "POST"
        case .put: "PUT"
        case .other(let value): value
        }
    }
}

extension Vercel.BotIdRoutes2 {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case empty
        case delete
        case get
        case head
        case options
        case patch
        case post
        case put
        case other(String)
    }
}
