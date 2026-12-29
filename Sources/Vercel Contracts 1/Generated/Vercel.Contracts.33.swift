import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Vercel_Types
public import Vercel_Types_3

extension VercelContracts1.V1.Connect.Connectors {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Projects: Projects.Interface, Sendable {
        public protocol Interface {
            var environments: VercelContracts1.V1.Connect.Connectors.Projects.Environments { get }
            func get(connector: String, projectId: String, _ query: VercelContracts1.V1.Connect.Connectors.Projects.Request.GetQuery) async throws(Vercel.Failure) -> Vercel.ConnectProjectConnection
            func update(
                connector: String,
                projectId: String,
                _ query: VercelContracts1.V1.Connect.Connectors.Projects.Request.UpdateQuery,
                _ request: VercelContracts1.V1.Connect.Connectors.Projects.Request.Update
            ) async throws(Vercel.Failure) -> Vercel.ConnectProjectConnection
            func delete(connector: String, projectId: String, _ query: VercelContracts1.V1.Connect.Connectors.Projects.Request.DeleteQuery) async throws(Vercel.Failure)
        }
    }
}

extension VercelContracts1.V1.Connect.Connectors.Projects: HTTP.Interface {}

extension VercelContracts1.V1.Connect.Connectors.Projects.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/connect/connectors"
        \.connector
        "projects"
        \.projectId
        HTTP.Query.form(VercelContracts1.V1.Connect.Connectors.Projects.Request.GetQuery.self)
    }
}

extension VercelContracts1.V1.Connect.Connectors.Projects.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/connect/connectors"
        \.connector
        "projects"
        \.projectId
        HTTP.Query.form(VercelContracts1.V1.Connect.Connectors.Projects.Request.UpdateQuery.self)
        HTTP.Body.json(VercelContracts1.V1.Connect.Connectors.Projects.Request.Update.self)
    }
}

extension VercelContracts1.V1.Connect.Connectors.Projects.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/connect/connectors"
        \.connector
        "projects"
        \.projectId
        HTTP.Query.form(VercelContracts1.V1.Connect.Connectors.Projects.Request.DeleteQuery.self)
    }
}

extension VercelContracts1.V1.Connect.Connectors.Projects {
    public enum Request {}
}

extension VercelContracts1.V1.Connect.Connectors.Projects.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts1.V1.Connect.Connectors.Projects.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts1.V1.Connect.Connectors.Projects.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var environments: [VercelContracts1.V1.Connect.Connectors.Projects.Request.Update.Environments]

        public init(environments: [VercelContracts1.V1.Connect.Connectors.Projects.Request.Update.Environments]) {
            self.environments = environments
        }
    }
}

extension VercelContracts1.V1.Connect.Connectors.Projects.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts1.V1.Connect.Connectors.Projects.Request.Update.Environments.Choice {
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

extension VercelContracts1.V1.Connect.Connectors.Projects.Request.Update.Environments {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("development"), .string("preview"), .string("production")].contains(json) {
                    return .choice(try VercelContracts1.V1.Connect.Connectors.Projects.Request.Update.Environments.Choice.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try VercelContracts1.V1.Connect.Connectors.Projects.Request.Update.Environments.Choice.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Connect.Connectors.Projects.Request.Update.Environments {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts1.V1.Connect.Connectors.Projects.Request.Update {
    public enum Environments: Hashable, Sendable, JSON.Coded {
        indirect case choice(VercelContracts1.V1.Connect.Connectors.Projects.Request.Update.Environments.Choice)
        indirect case text(String)
        case other(JSON)
    }
}
