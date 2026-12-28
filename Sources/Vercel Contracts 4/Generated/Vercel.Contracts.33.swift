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
public import Vercel_Types_1
public import Vercel_Types_2

extension VercelContracts4.V1.Connect {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Connectors: Connectors.Interface, Sendable {
        public protocol Interface {
            var triggerDestinations: VercelContracts4.V1.Connect.Connectors.TriggerDestinations { get }
            var managed: VercelContracts4.V1.Connect.Connectors.Managed { get }
            var projects: VercelContracts4.V1.Connect.Connectors.Projects { get }
            func get(connector: String, _ query: VercelContracts4.V1.Connect.Connectors.Request.GetQuery) async throws(Vercel.Failure) -> Vercel.ConnectConnector
            func delete(connector: String, _ query: VercelContracts4.V1.Connect.Connectors.Request.DeleteQuery) async throws(Vercel.Failure)
            func create(
                _ query: VercelContracts4.V1.Connect.Connectors.Request.CreateQuery,
                _ request: VercelContracts4.V1.Connect.Connectors.Request.Create
            ) async throws(Vercel.Failure) -> Vercel.ConnectConnectorCreateResult
        }
    }
}

extension VercelContracts4.V1.Connect.Connectors: HTTP.Interface {}

extension VercelContracts4.V1.Connect.Connectors.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/connect/connectors"
        \.connector
        HTTP.Query.form(VercelContracts4.V1.Connect.Connectors.Request.GetQuery.self)
    }
}

extension VercelContracts4.V1.Connect.Connectors.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/connect/connectors"
        \.connector
        HTTP.Query.form(VercelContracts4.V1.Connect.Connectors.Request.DeleteQuery.self)
    }
}

extension VercelContracts4.V1.Connect.Connectors.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/connect/connectors"
        HTTP.Query.form(VercelContracts4.V1.Connect.Connectors.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts4.V1.Connect.Connectors.Request.Create.self)
    }
}

extension VercelContracts4.V1.Connect.Connectors {
    public enum Request {}
}

extension VercelContracts4.V1.Connect.Connectors.Request {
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

extension VercelContracts4.V1.Connect.Connectors.Request {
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

extension VercelContracts4.V1.Connect.Connectors.Request {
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

extension VercelContracts4.V1.Connect.Connectors.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Vercel.ConnectConnectorCreateData
        public var icon: String?
        @Named("backgroundColor")
        public var backgroundColor: String?
        @Named("accentColor")
        public var accentColor: String?
        public var type: String?
        public var service: String?
        @Named("connectionMethod")
        public var connectionMethod: String?
        public var params: [String: String]?
        public var target: String?
        public var uid: String?
        public var name: String?
        @Named("projectId")
        public var projectId: String?
        public var environments: [VercelContracts4.V1.Connect.Connectors.Request.Create.Environments]?
        public var triggers: Bool?
        @Named("triggerType")
        public var triggerType: String?
        @Named("triggerVerificationInput")
        public var triggerVerificationInput: JSON?
        @Named("triggerRegistrationInput")
        public var triggerRegistrationInput: JSON?
        @Named("triggerDestination")
        public var triggerDestination: VercelContracts4.V1.Connect.Connectors.Request.Create.TriggerDestination?
        public var events: [String]?

        public init(
            data: Vercel.ConnectConnectorCreateData,
            icon: String? = nil,
            backgroundColor: String? = nil,
            accentColor: String? = nil,
            type: String? = nil,
            service: String? = nil,
            connectionMethod: String? = nil,
            params: [String: String]? = nil,
            target: String? = nil,
            uid: String? = nil,
            name: String? = nil,
            projectId: String? = nil,
            environments: [VercelContracts4.V1.Connect.Connectors.Request.Create.Environments]? = nil,
            triggers: Bool? = nil,
            triggerType: String? = nil,
            triggerVerificationInput: JSON? = nil,
            triggerRegistrationInput: JSON? = nil,
            triggerDestination: VercelContracts4.V1.Connect.Connectors.Request.Create.TriggerDestination? = nil,
            events: [String]? = nil
        ) {
            self.data = data
            self.icon = icon
            self.backgroundColor = backgroundColor
            self.accentColor = accentColor
            self.type = type
            self.service = service
            self.connectionMethod = connectionMethod
            self.params = params
            self.target = target
            self.uid = uid
            self.name = name
            self.projectId = projectId
            self.environments = environments
            self.triggers = triggers
            self.triggerType = triggerType
            self.triggerVerificationInput = triggerVerificationInput
            self.triggerRegistrationInput = triggerRegistrationInput
            self.triggerDestination = triggerDestination
            self.events = events
        }
    }
}

extension VercelContracts4.V1.Connect.Connectors.Request.Create.Environments.Choice {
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

extension VercelContracts4.V1.Connect.Connectors.Request.Create.Environments {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("development"), .string("preview"), .string("production")].contains(json) {
                    return .choice(try VercelContracts4.V1.Connect.Connectors.Request.Create.Environments.Choice.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try VercelContracts4.V1.Connect.Connectors.Request.Create.Environments.Choice.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts4.V1.Connect.Connectors.Request.Create.Environments {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts4.V1.Connect.Connectors.Request.Create.TriggerDestination {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["branch"]) { return .branch(try VercelContracts4.V1.Connect.Connectors.Request.Create.TriggerDestination.Branch.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["customEnvironmentId"]) {
                    return .customEnvironment(try VercelContracts4.V1.Connect.Connectors.Request.Create.TriggerDestination.CustomEnvironment.coder.parse(json: json))
                }
                if json.isObject { return .defaultDeployment(try VercelContracts4.V1.Connect.Connectors.Request.Create.TriggerDestination.DefaultDeployment.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .defaultDeployment(let value): try VercelContracts4.V1.Connect.Connectors.Request.Create.TriggerDestination.DefaultDeployment.coder.json(value)
                case .branch(let value): try VercelContracts4.V1.Connect.Connectors.Request.Create.TriggerDestination.Branch.coder.json(value)
                case .customEnvironment(let value): try VercelContracts4.V1.Connect.Connectors.Request.Create.TriggerDestination.CustomEnvironment.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts4.V1.Connect.Connectors.Request.Create.TriggerDestination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DefaultDeployment: Hashable, Sendable, JSON.Coded {
        @Named("projectId")
        public var projectId: String?
        public var path: String?

        public init(projectId: String? = nil, path: String? = nil) {
            self.projectId = projectId
            self.path = path
        }
    }
}

extension VercelContracts4.V1.Connect.Connectors.Request.Create.TriggerDestination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Branch: Hashable, Sendable, JSON.Coded {
        public var branch: String
        @Named("projectId")
        public var projectId: String?
        public var path: String?

        public init(branch: String, projectId: String? = nil, path: String? = nil) {
            self.branch = branch
            self.projectId = projectId
            self.path = path
        }
    }
}

extension VercelContracts4.V1.Connect.Connectors.Request.Create.TriggerDestination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomEnvironment: Hashable, Sendable, JSON.Coded {
        @Named("customEnvironmentId")
        public var customEnvironmentId: String
        @Named("projectId")
        public var projectId: String?
        public var path: String?

        public init(customEnvironmentId: String, projectId: String? = nil, path: String? = nil) {
            self.customEnvironmentId = customEnvironmentId
            self.projectId = projectId
            self.path = path
        }
    }
}

extension VercelContracts4.V1.Connect.Connectors.Request.Create {
    public enum Environments: Hashable, Sendable, JSON.Coded {
        indirect case choice(VercelContracts4.V1.Connect.Connectors.Request.Create.Environments.Choice)
        indirect case text(String)
        case other(JSON)
    }
}

extension VercelContracts4.V1.Connect.Connectors.Request.Create {
    public enum TriggerDestination: Hashable, Sendable, JSON.Coded {
        indirect case defaultDeployment(VercelContracts4.V1.Connect.Connectors.Request.Create.TriggerDestination.DefaultDeployment)
        indirect case branch(VercelContracts4.V1.Connect.Connectors.Request.Create.TriggerDestination.Branch)
        indirect case customEnvironment(VercelContracts4.V1.Connect.Connectors.Request.Create.TriggerDestination.CustomEnvironment)
        case other(JSON)
    }
}
