public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    public enum Notification: Hashable, Sendable, JSON.Coded {
        indirect case object(Vercel.Notification.Object)
        indirect case text(String)
        case other(JSON)
    }
}

extension Vercel.Notification.Object.Level {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "info": .info
            case "warn": .warn
            case "error": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .info: "info"
        case .warn: "warn"
        case .error: "error"
        case .other(let value): value
        }
    }
}

extension Vercel.Notification.Object {
    public enum Level: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case info
        case warn
        case error
        case other(String)
    }
}

extension Vercel.Notification {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["level", "title"]) { return .object(try Vercel.Notification.Object.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try Vercel.Notification.Object.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Notification {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var level: Vercel.Notification.Object.Level
        public var title: String
        public var message: String?
        public var href: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(level: Vercel.Notification.Object.Level, title: String, message: String? = nil, href: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.level = level
            self.title = title
            self.message = message
            self.href = href
        }
    }
}
