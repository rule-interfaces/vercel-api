import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Vercel_Types

extension VercelContracts3.V1.Integrations.Installations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Resources: Resources.Interface, Sendable {
        public protocol Interface {
            func create(
                integrationConfigurationId: String,
                resourceId: String,
                _ query: VercelContracts3.V1.Integrations.Installations.Resources.Request.CreateQuery,
                _ request: VercelContracts3.V1.Integrations.Installations.Resources.Request.Create
            ) async throws(Vercel.Failure)
        }
    }
}

extension VercelContracts3.V1.Integrations.Installations.Resources: HTTP.Interface {}

extension VercelContracts3.V1.Integrations.Installations.Resources.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/integrations/installations"
        \.integrationConfigurationId
        "resources"
        \.resourceId
        "connections"
        HTTP.Query.form(VercelContracts3.V1.Integrations.Installations.Resources.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts3.V1.Integrations.Installations.Resources.Request.Create.self)
    }
}

extension VercelContracts3.V1.Integrations.Installations.Resources {
    public enum Request {}
}

extension VercelContracts3.V1.Integrations.Installations.Resources.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts3.V1.Integrations.Installations.Resources.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("projectId")
        public var projectId: String
        @Named("envVarPrefix")
        public var envVarPrefix: String?
        @Named("envVarEnvironments")
        public var envVarEnvironments: [VercelContracts3.V1.Integrations.Installations.Resources.Request.Create.EnvVarEnvironments]?
        @Named("makeEnvVarsSensitive")
        public var makeEnvVarsSensitive: Bool?

        public init(
            projectId: String,
            envVarPrefix: String? = nil,
            envVarEnvironments: [VercelContracts3.V1.Integrations.Installations.Resources.Request.Create.EnvVarEnvironments]? = nil,
            makeEnvVarsSensitive: Bool? = nil
        ) {
            self.projectId = projectId
            self.envVarPrefix = envVarPrefix
            self.envVarEnvironments = envVarEnvironments
            self.makeEnvVarsSensitive = makeEnvVarsSensitive
        }
    }
}

extension VercelContracts3.V1.Integrations.Installations.Resources.Request.Create.EnvVarEnvironments.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "production": .production
            case "preview": .preview
            case "development": .development
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .production: "production"
        case .preview: "preview"
        case .development: "development"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Integrations.Installations.Resources.Request.Create.EnvVarEnvironments {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("production"), .string("preview"), .string("development")].contains(json) {
                    return .choice(try VercelContracts3.V1.Integrations.Installations.Resources.Request.Create.EnvVarEnvironments.Choice.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try VercelContracts3.V1.Integrations.Installations.Resources.Request.Create.EnvVarEnvironments.Choice.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts3.V1.Integrations.Installations.Resources.Request.Create.EnvVarEnvironments {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case production
        case preview
        case development
        case other(String)
    }
}

extension VercelContracts3.V1.Integrations.Installations.Resources.Request.Create {
    public enum EnvVarEnvironments: Hashable, Sendable, JSON.Coded {
        indirect case choice(VercelContracts3.V1.Integrations.Installations.Resources.Request.Create.EnvVarEnvironments.Choice)
        indirect case text(String)
        case other(JSON)
    }
}
