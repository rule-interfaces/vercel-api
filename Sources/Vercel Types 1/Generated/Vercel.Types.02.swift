import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectProjectConnection: Hashable, Sendable, JSON.Coded {
        @Named("connectorId")
        public var connectorId: String
        @Named("createdAt")
        public var createdAt: Double
        @Named("enabledEnvironments")
        public var enabledEnvironments: [Vercel.ConnectProjectConnection.EnabledEnvironments]
        public var project: Vercel.ConnectProjectConnection.Project
        @Named("updatedAt")
        public var updatedAt: Double

        public init(
            connectorId: String,
            createdAt: Double,
            enabledEnvironments: [Vercel.ConnectProjectConnection.EnabledEnvironments],
            project: Vercel.ConnectProjectConnection.Project,
            updatedAt: Double
        ) {
            self.connectorId = connectorId
            self.createdAt = createdAt
            self.enabledEnvironments = enabledEnvironments
            self.project = project
            self.updatedAt = updatedAt
        }
    }
}

extension Vercel.ConnectProjectConnection.EnabledEnvironments.Choice {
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

extension Vercel.ConnectProjectConnection.EnabledEnvironments {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("development"), .string("preview"), .string("production")].contains(json) {
                    return .choice(try Vercel.ConnectProjectConnection.EnabledEnvironments.Choice.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .choice(let value): try Vercel.ConnectProjectConnection.EnabledEnvironments.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.ConnectProjectConnection.EnabledEnvironments {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension Vercel.ConnectProjectConnection.Project {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomEnvironments: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var slug: String

        public init(id: String, slug: String) {
            self.id = id
            self.slug = slug
        }
    }
}

extension Vercel.ConnectProjectConnection {
    public enum EnabledEnvironments: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case choice(Vercel.ConnectProjectConnection.EnabledEnvironments.Choice)
        case other(JSON)
    }
}

extension Vercel.ConnectProjectConnection {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Project: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        @Named("customEnvironments")
        public var customEnvironments: [Vercel.ConnectProjectConnection.Project.CustomEnvironments]?

        public init(id: String, name: String, customEnvironments: [Vercel.ConnectProjectConnection.Project.CustomEnvironments]? = nil) {
            self.id = id
            self.name = name
            self.customEnvironments = customEnvironments
        }
    }
}
