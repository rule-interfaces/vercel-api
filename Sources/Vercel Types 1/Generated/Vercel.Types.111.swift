public import JSON
public import JSON_Macros

extension Vercel {
    public enum Destination: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case service(Vercel.Destination.Service)
        case other(JSON)
    }
}

extension Vercel.Destination {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["service"]) { return .service(try Vercel.Destination.Service.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .service(let value): try Vercel.Destination.Service.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Destination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Service: Hashable, Sendable, JSON.Coded {
        public var service: String
        public var path: String?
        public var type: String?

        public init(service: String, path: String? = nil, type: String? = nil) {
            self.service = service
            self.path = path
            self.type = type
        }
    }
}
