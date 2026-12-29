public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    public enum InternalRoutes: Hashable, Sendable, JSON.Coded {
        indirect case status(Vercel.InternalRoutes.Status)
        indirect case has(Vercel.InternalRoutes.Has)
        case other(JSON)
    }
}

extension Vercel.InternalRoutes.Has.HasValue.Header.Key {
    public var description: String { rawValue }
}

extension Vercel.InternalRoutes.Has.HasValue.Header.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.InternalRoutes.Has.HasValue.Header {
    public enum Key: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case xVercelIpCountry = "x-vercel-ip-country"
    }
}

extension Vercel.InternalRoutes.Has.HasValue.Header {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case header
    }
}

extension Vercel.InternalRoutes.Has.HasValue.Host.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.InternalRoutes.Has.HasValue.Host {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case host
    }
}

extension Vercel.InternalRoutes.Has.HasValue {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["key"] == .string("x-vercel-ip-country") && json["type"] == .string("header") {
                    return .header(try Vercel.InternalRoutes.Has.HasValue.Header.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("host") { return .host(try Vercel.InternalRoutes.Has.HasValue.Host.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .header(let value): try Vercel.InternalRoutes.Has.HasValue.Header.coder.json(value)
                case .host(let value): try Vercel.InternalRoutes.Has.HasValue.Host.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.InternalRoutes.Has.HasValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Header: Hashable, Sendable, JSON.Coded {
        public let key: Vercel.InternalRoutes.Has.HasValue.Header.Key
        public let type: Vercel.InternalRoutes.Has.HasValue.Header.TypeValue
        public var value: Vercel.Value2

        public init(value: Vercel.Value2) {
            self.value = value
            self.key = .xVercelIpCountry
            self.type = .header
        }

        private init(key: Vercel.InternalRoutes.Has.HasValue.Header.Key, type: Vercel.InternalRoutes.Has.HasValue.Header.TypeValue, value: Vercel.Value2) {
            self.key = key
            self.type = type
            self.value = value
        }
    }
}

extension Vercel.InternalRoutes.Has.HasValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Host: Hashable, Sendable, JSON.Coded {
        public let type: Vercel.InternalRoutes.Has.HasValue.Host.TypeValue
        public var value: Vercel.Value2

        public init(value: Vercel.Value2) {
            self.value = value
            self.type = .host
        }

        private init(type: Vercel.InternalRoutes.Has.HasValue.Host.TypeValue, value: Vercel.Value2) {
            self.type = type
            self.value = value
        }
    }
}

extension Vercel.InternalRoutes.Has.Mitigate.Action {
    public var description: String { rawValue }
}

extension Vercel.InternalRoutes.Has.Mitigate {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case blockLegalCwc = "block_legal_cwc"
    }
}

extension Vercel.InternalRoutes.Has {
    public enum HasValue: Hashable, Sendable, JSON.Coded {
        indirect case header(Vercel.InternalRoutes.Has.HasValue.Header)
        indirect case host(Vercel.InternalRoutes.Has.HasValue.Host)
        case other(JSON)
    }
}

extension Vercel.InternalRoutes.Has {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mitigate: Hashable, Sendable, JSON.Coded {
        public let action: Vercel.InternalRoutes.Has.Mitigate.Action

        public init() {
            self.action = .blockLegalCwc
        }

        private init(action: Vercel.InternalRoutes.Has.Mitigate.Action) {
            self.action = action
        }
    }
}

extension Vercel.InternalRoutes {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["src", "status"]) { return .status(try Vercel.InternalRoutes.Status.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["has", "mitigate"]) { return .has(try Vercel.InternalRoutes.Has.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .status(let value): try Vercel.InternalRoutes.Status.coder.json(value)
                case .has(let value): try Vercel.InternalRoutes.Has.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.InternalRoutes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Status: Hashable, Sendable, JSON.Coded {
        public var src: String
        public var status: Double
        public var expiry: Double?

        public init(src: String, status: Double, expiry: Double? = nil) {
            self.src = src
            self.status = status
            self.expiry = expiry
        }
    }
}

extension Vercel.InternalRoutes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Has: Hashable, Sendable, JSON.Coded {
        public var has: [Vercel.InternalRoutes.Has.HasValue]
        public var mitigate: Vercel.InternalRoutes.Has.Mitigate
        public var src: String?

        public init(has: [Vercel.InternalRoutes.Has.HasValue], mitigate: Vercel.InternalRoutes.Has.Mitigate, src: String? = nil) {
            self.has = has
            self.mitigate = mitigate
            self.src = src
        }
    }
}
