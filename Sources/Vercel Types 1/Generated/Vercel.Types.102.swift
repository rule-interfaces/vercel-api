public import JSON
public import JSON_Macros

extension Vercel {
    public enum CreatedBy: Hashable, Sendable, JSON.Coded {
        indirect case app(Vercel.CreatedBy.App)
        indirect case user(Vercel.CreatedBy.User)
        indirect case project(Vercel.CreatedBy.Project)
        case other(JSON)
    }
}

extension Vercel.CreatedBy.App.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.CreatedBy.App {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case app
    }
}

extension Vercel.CreatedBy.User.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.CreatedBy.User {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Vercel.CreatedBy.Project.Environment.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "development": .development
            case "preview": .preview
            case "production": .production
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .development: "development"
        case .preview: "preview"
        case .production: "production"
        case .other(let value): value
        }
    }
}

extension Vercel.CreatedBy.Project.Environment {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("development"), .string("preview"), .string("production")].contains(json) {
                    return .choice(try Vercel.CreatedBy.Project.Environment.Choice.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .choice(let value): try Vercel.CreatedBy.Project.Environment.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.CreatedBy.Project.Environment {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension Vercel.CreatedBy.Project.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.CreatedBy.Project {
    public enum Environment: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case choice(Vercel.CreatedBy.Project.Environment.Choice)
        case other(JSON)
    }
}

extension Vercel.CreatedBy.Project {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case project
    }
}

extension Vercel.CreatedBy {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("project") { return .project(try Vercel.CreatedBy.Project.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("app") { return .app(try Vercel.CreatedBy.App.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("user") { return .user(try Vercel.CreatedBy.User.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .app(let value): try Vercel.CreatedBy.App.coder.json(value)
                case .user(let value): try Vercel.CreatedBy.User.coder.json(value)
                case .project(let value): try Vercel.CreatedBy.Project.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.CreatedBy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct App: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Vercel.CreatedBy.App.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .app
        }

        private init(id: String, type: Vercel.CreatedBy.App.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Vercel.CreatedBy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Vercel.CreatedBy.User.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .user
        }

        private init(id: String, type: Vercel.CreatedBy.User.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Vercel.CreatedBy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Project: Hashable, Sendable, JSON.Coded {
        public var environment: Vercel.CreatedBy.Project.Environment
        public var id: String
        public let type: Vercel.CreatedBy.Project.TypeValue

        public init(environment: Vercel.CreatedBy.Project.Environment, id: String) {
            self.environment = environment
            self.id = id
            self.type = .project
        }

        private init(environment: Vercel.CreatedBy.Project.Environment, id: String, type: Vercel.CreatedBy.Project.TypeValue) {
            self.environment = environment
            self.id = id
            self.type = type
        }
    }
}
