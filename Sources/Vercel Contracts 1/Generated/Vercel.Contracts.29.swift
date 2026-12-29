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
public import Vercel_Types_3

extension VercelContracts1.V1.Connect.Connectors {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TriggerDestinations: TriggerDestinations.Interface, Sendable {
        public protocol Interface {
            func update(
                connector: String,
                _ query: VercelContracts1.V1.Connect.Connectors.TriggerDestinations.Request.UpdateQuery,
                _ request: VercelContracts1.V1.Connect.Connectors.TriggerDestinations.Request.Update
            ) async throws(Vercel.Failure) -> Vercel.ConnectConnector
        }
    }
}

extension VercelContracts1.V1.Connect.Connectors.TriggerDestinations: HTTP.Interface {}

extension VercelContracts1.V1.Connect.Connectors.TriggerDestinations.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/connect/connectors"
        \.connector
        "trigger-destinations"
        HTTP.Query.form(VercelContracts1.V1.Connect.Connectors.TriggerDestinations.Request.UpdateQuery.self)
        HTTP.Body.json(VercelContracts1.V1.Connect.Connectors.TriggerDestinations.Request.Update.self)
    }
}

extension VercelContracts1.V1.Connect.Connectors.TriggerDestinations {
    public enum Request {}
}

extension VercelContracts1.V1.Connect.Connectors.TriggerDestinations.Request {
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

extension VercelContracts1.V1.Connect.Connectors.TriggerDestinations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var destinations: [Vercel.ConnectTriggerDestinationInput]

        public init(destinations: [Vercel.ConnectTriggerDestinationInput]) {
            self.destinations = destinations
        }
    }
}
