public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_2

extension Vercel {
    public enum Creator4: Hashable, Sendable, JSON.Coded {
        indirect case user(Vercel.Creator4.User)
        indirect case project(Vercel.Creator4.Project)
        indirect case app(Vercel.Creator4.App)
        indirect case integration(Vercel.Creator4.Integration)
        indirect case system(Vercel.Creator4.System)
        case other(JSON)
    }
}

extension Vercel.Creator4.User.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Creator4.User {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Vercel.Creator4.Project.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Creator4.Project {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case project
    }
}

extension Vercel.Creator4.App.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Creator4.App {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case app
    }
}

extension Vercel.Creator4.Integration.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Creator4.Integration {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integration
    }
}

extension Vercel.Creator4.System.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Creator4.System {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case system
    }
}

extension Vercel.Creator4 {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("user") { return .user(try Vercel.Creator4.User.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("project") { return .project(try Vercel.Creator4.Project.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("app") { return .app(try Vercel.Creator4.App.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("integration") { return .integration(try Vercel.Creator4.Integration.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("system") { return .system(try Vercel.Creator4.System.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .user(let value): try Vercel.Creator4.User.coder.json(value)
                case .project(let value): try Vercel.Creator4.Project.coder.json(value)
                case .app(let value): try Vercel.Creator4.App.coder.json(value)
                case .integration(let value): try Vercel.Creator4.Integration.coder.json(value)
                case .system(let value): try Vercel.Creator4.System.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Creator4 {
    @Coded(keys: .snake)
    public struct User: Hashable, Sendable, JSON.Coded {
        public let type: Vercel.Creator4.User.TypeValue
        public var user: Vercel.Project3
        public var via: Vercel.Via?

        public init(user: Vercel.Project3, via: Vercel.Via? = nil) {
            self.user = user
            self.via = via
            self.type = .user
        }

        private init(type: Vercel.Creator4.User.TypeValue, user: Vercel.Project3, via: Vercel.Via?) {
            self.type = type
            self.user = user
            self.via = via
        }
    }
}

extension Vercel.Creator4 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Project: Hashable, Sendable, JSON.Coded {
        public var project: Vercel.Project3
        public let type: Vercel.Creator4.Project.TypeValue

        public init(project: Vercel.Project3) {
            self.project = project
            self.type = .project
        }

        private init(project: Vercel.Project3, type: Vercel.Creator4.Project.TypeValue) {
            self.project = project
            self.type = type
        }
    }
}

extension Vercel.Creator4 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct App: Hashable, Sendable, JSON.Coded {
        public var app: Vercel.App
        public let type: Vercel.Creator4.App.TypeValue

        public init(app: Vercel.App) {
            self.app = app
            self.type = .app
        }

        private init(app: Vercel.App, type: Vercel.Creator4.App.TypeValue) {
            self.app = app
            self.type = type
        }
    }
}

extension Vercel.Creator4 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Integration: Hashable, Sendable, JSON.Coded {
        public var integration: Vercel.Integration
        public let type: Vercel.Creator4.Integration.TypeValue

        public init(integration: Vercel.Integration) {
            self.integration = integration
            self.type = .integration
        }

        private init(integration: Vercel.Integration, type: Vercel.Creator4.Integration.TypeValue) {
            self.integration = integration
            self.type = type
        }
    }
}

extension Vercel.Creator4 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct System: Hashable, Sendable, JSON.Coded {
        public let type: Vercel.Creator4.System.TypeValue

        public init() {
            self.type = .system
        }

        private init(type: Vercel.Creator4.System.TypeValue) {
            self.type = type
        }
    }
}
