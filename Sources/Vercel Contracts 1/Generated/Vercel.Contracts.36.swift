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

extension VercelContracts1.V1.Connect {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Authorize: Authorize.Interface, Sendable {
        public protocol Interface {
            func update(
                connector: String,
                _ query: VercelContracts1.V1.Connect.Authorize.Request.UpdateQuery,
                _ request: VercelContracts1.V1.Connect.Authorize.Request.Update
            ) async throws(Vercel.Failure) -> VercelContracts1.V1.Connect.Authorize.Reply.Update
        }
    }
}

extension VercelContracts1.V1.Connect.Authorize: HTTP.Interface {}

extension VercelContracts1.V1.Connect.Authorize.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/connect/authorize"
        \.connector
        HTTP.Query.form(VercelContracts1.V1.Connect.Authorize.Request.UpdateQuery.self)
        HTTP.Body.json(VercelContracts1.V1.Connect.Authorize.Request.Update.self)
    }
}

extension VercelContracts1.V1.Connect.Authorize {
    public enum Request {}
}

extension VercelContracts1.V1.Connect.Authorize.Request {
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

extension VercelContracts1.V1.Connect.Authorize.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var subject: Vercel.Subject?
        @Named("installationId")
        public var installationId: String?
        public var audience: [String]?
        public var scopes: [String]?
        public var resources: [String]?
        @Named("authorizationDetails")
        public var authorizationDetails: [Vercel.AuthorizationDetails]?
        @Named("validityBufferMs")
        public var validityBufferMs: Double?
        @Named("returnUrl")
        public var returnUrl: String?
        public var webhook: String?
        public var prompt: String?
        @Named("deviceCode")
        public var deviceCode: Bool?
        @Named("expiresInMs")
        public var expiresInMs: Double?
        @Named("additionalParams")
        public var additionalParams: [String: String]?

        public init(
            subject: Vercel.Subject? = nil,
            installationId: String? = nil,
            audience: [String]? = nil,
            scopes: [String]? = nil,
            resources: [String]? = nil,
            authorizationDetails: [Vercel.AuthorizationDetails]? = nil,
            validityBufferMs: Double? = nil,
            returnUrl: String? = nil,
            webhook: String? = nil,
            prompt: String? = nil,
            deviceCode: Bool? = nil,
            expiresInMs: Double? = nil,
            additionalParams: [String: String]? = nil
        ) {
            self.subject = subject
            self.installationId = installationId
            self.audience = audience
            self.scopes = scopes
            self.resources = resources
            self.authorizationDetails = authorizationDetails
            self.validityBufferMs = validityBufferMs
            self.returnUrl = returnUrl
            self.webhook = webhook
            self.prompt = prompt
            self.deviceCode = deviceCode
            self.expiresInMs = expiresInMs
            self.additionalParams = additionalParams
        }
    }
}

extension VercelContracts1.V1.Connect.Authorize {
    public enum Reply {}
}

extension VercelContracts1.V1.Connect.Authorize.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var connector: VercelContracts1.V1.Connect.Authorize.Reply.Update.Connector
        @Named("expiresAt")
        public var expiresAt: Double
        public var request: String
        public var url: String
        public var verifier: String
        @Named("deviceCode")
        public var deviceCode: String?

        public init(connector: VercelContracts1.V1.Connect.Authorize.Reply.Update.Connector, expiresAt: Double, request: String, url: String, verifier: String, deviceCode: String? = nil) {
            self.connector = connector
            self.expiresAt = expiresAt
            self.request = request
            self.url = url
            self.verifier = verifier
            self.deviceCode = deviceCode
        }
    }
}

extension VercelContracts1.V1.Connect.Authorize.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Connector: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String
        public var id: String
        public var name: String
        public var type: String
        public var uid: String
        public var service: String?
        @Named("serviceName")
        public var serviceName: String?

        public init(displayName: String, id: String, name: String, type: String, uid: String, service: String? = nil, serviceName: String? = nil) {
            self.displayName = displayName
            self.id = id
            self.name = name
            self.type = type
            self.uid = uid
            self.service = service
            self.serviceName = serviceName
        }
    }
}
