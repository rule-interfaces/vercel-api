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
public import Vercel_Types_4

extension VercelContracts5.V2.Connect {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Connectors: Connectors.Interface, Sendable {
        public protocol Interface {
            var projects: VercelContracts5.V2.Connect.Connectors.Projects { get }
            func list(_ query: VercelContracts5.V2.Connect.Connectors.Request.ListQuery) async throws(Vercel.Failure) -> Vercel.ConnectConnectorList
            func update(
                connector: String,
                _ query: VercelContracts5.V2.Connect.Connectors.Request.UpdateQuery,
                _ request: VercelContracts5.V2.Connect.Connectors.Request.Update
            ) async throws(Vercel.Failure) -> Vercel.ConnectConnectorUpdateResult
        }
    }
}

extension VercelContracts5.V2.Connect.Connectors: HTTP.Interface {}

extension VercelContracts5.V2.Connect.Connectors.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/connect/connectors"
        HTTP.Query.form(VercelContracts5.V2.Connect.Connectors.Request.ListQuery.self)
    }
}

extension VercelContracts5.V2.Connect.Connectors.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v2/connect/connectors"
        \.connector
        HTTP.Query.form(VercelContracts5.V2.Connect.Connectors.Request.UpdateQuery.self)
        HTTP.Body.json(VercelContracts5.V2.Connect.Connectors.Request.Update.self)
    }
}

extension VercelContracts5.V2.Connect.Connectors {
    public enum Request {}
}

extension VercelContracts5.V2.Connect.Connectors.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var cursor: String?
        @Named("projectId")
        public var projectId: String?
        public var search: String?
        public var type: String?
        public var service: String?
        public var sort: VercelContracts5.V2.Connect.Connectors.Request.ListQuery.Sort?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(
            limit: Int64? = nil,
            cursor: String? = nil,
            projectId: String? = nil,
            search: String? = nil,
            type: String? = nil,
            service: String? = nil,
            sort: VercelContracts5.V2.Connect.Connectors.Request.ListQuery.Sort? = nil,
            teamId: String? = nil,
            slug: String? = nil
        ) {
            self.limit = limit
            self.cursor = cursor
            self.projectId = projectId
            self.search = search
            self.type = type
            self.service = service
            self.sort = sort
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts5.V2.Connect.Connectors.Request {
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

extension VercelContracts5.V2.Connect.Connectors.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var triggers: Bool?
        @Named("triggerVerificationInput")
        public var triggerVerificationInput: JSON?
        @Named("triggerRegistrationInput")
        public var triggerRegistrationInput: JSON?
        public var events: [String]?
        @Named("mcpEventsUiVisibility")
        public var mcpEventsUiVisibility: VercelContracts5.V2.Connect.Connectors.Request.Update.McpEventsUiVisibility?
        public var data: Vercel.ConnectConnectorUpdateData?
        public var icon: String?
        @Named("backgroundColor")
        public var backgroundColor: String?
        @Named("accentColor")
        public var accentColor: String?
        public var uid: String?
        public var name: String?

        public init(
            triggers: Bool? = nil,
            triggerVerificationInput: JSON? = nil,
            triggerRegistrationInput: JSON? = nil,
            events: [String]? = nil,
            mcpEventsUiVisibility: VercelContracts5.V2.Connect.Connectors.Request.Update.McpEventsUiVisibility? = nil,
            data: Vercel.ConnectConnectorUpdateData? = nil,
            icon: String? = nil,
            backgroundColor: String? = nil,
            accentColor: String? = nil,
            uid: String? = nil,
            name: String? = nil
        ) {
            self.triggers = triggers
            self.triggerVerificationInput = triggerVerificationInput
            self.triggerRegistrationInput = triggerRegistrationInput
            self.events = events
            self.mcpEventsUiVisibility = mcpEventsUiVisibility
            self.data = data
            self.icon = icon
            self.backgroundColor = backgroundColor
            self.accentColor = accentColor
            self.uid = uid
            self.name = name
        }
    }
}

extension VercelContracts5.V2.Connect.Connectors.Request.ListQuery.Sort {
    public var description: String { rawValue }
}

extension VercelContracts5.V2.Connect.Connectors.Request.ListQuery {
    public enum Sort: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case name
        case createdAt
        case updatedAt
    }
}

extension VercelContracts5.V2.Connect.Connectors.Request.Update.McpEventsUiVisibility {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "show": .show
            case "hide": .hide
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .show: "show"
        case .hide: "hide"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V2.Connect.Connectors.Request.Update {
    public enum McpEventsUiVisibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case show
        case hide
        case other(String)
    }
}
