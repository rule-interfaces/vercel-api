public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    public enum Via: Hashable, Sendable, JSON.Coded {
        indirect case app(Vercel.Via.App)
        indirect case integration(Vercel.Via.Integration)
        case other(JSON)
    }
}

extension Vercel.Via.App.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Via.App {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case app
    }
}

extension Vercel.Via.Integration.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Via.Integration {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integration
    }
}

extension Vercel.Via {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("app") { return .app(try Vercel.Via.App.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("integration") { return .integration(try Vercel.Via.Integration.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .app(let value): try Vercel.Via.App.coder.json(value)
                case .integration(let value): try Vercel.Via.Integration.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Via {
    @Coded(keys: .snake, nulls: .omitted)
    public struct App: Hashable, Sendable, JSON.Coded {
        public var app: Vercel.App
        public let type: Vercel.Via.App.TypeValue

        public init(app: Vercel.App) {
            self.app = app
            self.type = .app
        }

        private init(app: Vercel.App, type: Vercel.Via.App.TypeValue) {
            self.app = app
            self.type = type
        }
    }
}

extension Vercel.Via {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Integration: Hashable, Sendable, JSON.Coded {
        public var integration: Vercel.Integration
        public let type: Vercel.Via.Integration.TypeValue

        public init(integration: Vercel.Integration) {
            self.integration = integration
            self.type = .integration
        }

        private init(integration: Vercel.Integration, type: Vercel.Via.Integration.TypeValue) {
            self.integration = integration
            self.type = type
        }
    }
}
