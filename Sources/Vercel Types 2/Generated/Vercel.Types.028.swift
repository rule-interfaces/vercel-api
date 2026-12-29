public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Notification2: Hashable, Sendable, JSON.Coded {
        public var level: Vercel.Notification2.Level
        public var title: String
        public var href: String?
        public var message: String?

        public init(level: Vercel.Notification2.Level, title: String, href: String? = nil, message: String? = nil) {
            self.level = level
            self.title = title
            self.href = href
            self.message = message
        }
    }
}

extension Vercel.Notification2.Level {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "error": .error
            case "info": .info
            case "warn": .warn
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .error: "error"
        case .info: "info"
        case .warn: "warn"
        case .other(let value): value
        }
    }
}

extension Vercel.Notification2 {
    public enum Level: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case error
        case info
        case warn
        case other(String)
    }
}
