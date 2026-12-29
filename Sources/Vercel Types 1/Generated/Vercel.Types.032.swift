import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Failed: Hashable, Sendable, JSON.Coded {
        public var error: Vercel.Failed.Error

        public init(error: Vercel.Failed.Error) {
            self.error = error
        }
    }
}

extension Vercel.Failed.Error.Target.List {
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

extension Vercel.Failed.Error.Target.Choice {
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

extension Vercel.Failed.Error.Target {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("development"), .string("preview"), .string("production")].contains(json) {
                    return .choice(try Vercel.Failed.Error.Target.Choice.coder.parse(json: json))
                }
                if json.isArray { return .list(try JSON.Array(Vercel.Failed.Error.Target.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(Vercel.Failed.Error.Target.List.coder).json(value)
                case .choice(let value): try Vercel.Failed.Error.Target.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Failed.Error.Target {
    public enum List: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension Vercel.Failed.Error.Target {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension Vercel.Failed.Error.Value.List {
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

extension Vercel.Failed.Error.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Vercel.Failed.Error.Value.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(Vercel.Failed.Error.Value.List.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Failed.Error.Value {
    public enum List: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension Vercel.Failed.Error {
    public enum Target: Hashable, Sendable, JSON.Coded {
        indirect case list([Vercel.Failed.Error.Target.List])
        indirect case choice(Vercel.Failed.Error.Target.Choice)
        case other(JSON)
    }
}

extension Vercel.Failed.Error {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([Vercel.Failed.Error.Value.List])
        case other(JSON)
    }
}

extension Vercel.Failed {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Error: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var message: String
        public var action: String?
        @Named("envVarId")
        public var envVarId: String?
        @Named("envVarKey")
        public var envVarKey: String?
        @Named("gitBranch")
        public var gitBranch: String?
        public var key: String?
        public var link: String?
        public var project: String?
        public var target: Vercel.Failed.Error.Target?
        public var value: Vercel.Failed.Error.Value?

        public init(
            code: String,
            message: String,
            action: String? = nil,
            envVarId: String? = nil,
            envVarKey: String? = nil,
            gitBranch: String? = nil,
            key: String? = nil,
            link: String? = nil,
            project: String? = nil,
            target: Vercel.Failed.Error.Target? = nil,
            value: Vercel.Failed.Error.Value? = nil
        ) {
            self.code = code
            self.message = message
            self.action = action
            self.envVarId = envVarId
            self.envVarKey = envVarKey
            self.gitBranch = gitBranch
            self.key = key
            self.link = link
            self.project = project
            self.target = target
            self.value = value
        }
    }
}
