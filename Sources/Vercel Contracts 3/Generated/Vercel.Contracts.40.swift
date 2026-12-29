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

extension VercelContracts3.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Teams: Teams.Interface, Sendable {
        public protocol Interface {
            var featureFlags: VercelContracts3.V1.Teams.FeatureFlags { get }
            var request: VercelContracts3.V1.Teams.Request { get }
            var members: VercelContracts3.V1.Teams.Members { get }
            var invites: VercelContracts3.V1.Teams.Invites { get }
            var microfrontends: VercelContracts3.V1.Teams.Microfrontends { get }
            func create(_ request: VercelContracts3.V1.Teams.RequestValues.Create) async throws(Vercel.Failure) -> Vercel.CustomEnvironments
            func update(
                teamId: String,
                _ query: VercelContracts3.V1.Teams.RequestValues.UpdateQuery,
                _ request: VercelContracts3.V1.Teams.RequestValues.Update
            ) async throws(Vercel.Failure) -> Vercel.PutProjectDaemonInstancesReply
            func delete(
                teamId: String,
                _ query: VercelContracts3.V1.Teams.RequestValues.DeleteQuery,
                _ request: VercelContracts3.V1.Teams.RequestValues.Delete
            ) async throws(Vercel.Failure) -> VercelContracts3.V1.Teams.Reply.Delete
        }
    }
}

extension VercelContracts3.V1.Teams: HTTP.Interface {}

extension VercelContracts3.V1.Teams.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/teams"
        HTTP.Body.json(VercelContracts3.V1.Teams.RequestValues.Create.self)
    }
}

extension VercelContracts3.V1.Teams.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/teams"
        \.teamId
        "dsync-roles"
        HTTP.Query.form(VercelContracts3.V1.Teams.RequestValues.UpdateQuery.self)
        HTTP.Body.json(VercelContracts3.V1.Teams.RequestValues.Update.self)
    }
}

extension VercelContracts3.V1.Teams.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/teams"
        \.teamId
        HTTP.Query.form(VercelContracts3.V1.Teams.RequestValues.DeleteQuery.self)
        HTTP.Body.json(VercelContracts3.V1.Teams.RequestValues.Delete.self)
    }
}

extension VercelContracts3.V1.Teams {
    public enum RequestValues {}
}

extension VercelContracts3.V1.Teams.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var slug: String
        public var name: String?
        public var attribution: VercelContracts3.V1.Teams.RequestValues.Create.Attribution?

        public init(slug: String, name: String? = nil, attribution: VercelContracts3.V1.Teams.RequestValues.Create.Attribution? = nil) {
            self.slug = slug
            self.name = name
            self.attribution = attribution
        }
    }
}

extension VercelContracts3.V1.Teams.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var slug: String?

        public init(slug: String? = nil) {
            self.slug = slug
        }
    }
}

extension VercelContracts3.V1.Teams.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var roles: [String: Vercel.Roles]

        public init(roles: [String: Vercel.Roles]) {
            self.roles = roles
        }
    }
}

extension VercelContracts3.V1.Teams.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("newDefaultTeamId")
        public var newDefaultTeamId: String?
        public var slug: String?

        public init(newDefaultTeamId: String? = nil, slug: String? = nil) {
            self.newDefaultTeamId = newDefaultTeamId
            self.slug = slug
        }
    }
}

extension VercelContracts3.V1.Teams.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var reasons: [Vercel.Reasons]?

        public init(reasons: [Vercel.Reasons]? = nil) {
            self.reasons = reasons
        }
    }
}

extension VercelContracts3.V1.Teams {
    public enum Reply {}
}

extension VercelContracts3.V1.Teams.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("newDefaultTeamIdError")
        public var newDefaultTeamIdError: Bool?

        public init(id: String, newDefaultTeamIdError: Bool? = nil) {
            self.id = id
            self.newDefaultTeamIdError = newDefaultTeamIdError
        }
    }
}

extension VercelContracts3.V1.Teams.RequestValues.Create.Attribution {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Utm: Hashable, Sendable, JSON.Coded {
        @Named("utmSource")
        public var utmSource: String?
        @Named("utmMedium")
        public var utmMedium: String?
        @Named("utmCampaign")
        public var utmCampaign: String?
        @Named("utmTerm")
        public var utmTerm: String?

        public init(utmSource: String? = nil, utmMedium: String? = nil, utmCampaign: String? = nil, utmTerm: String? = nil) {
            self.utmSource = utmSource
            self.utmMedium = utmMedium
            self.utmCampaign = utmCampaign
            self.utmTerm = utmTerm
        }
    }
}

extension VercelContracts3.V1.Teams.RequestValues.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Attribution: Hashable, Sendable, JSON.Coded {
        @Named("sessionReferrer")
        public var sessionReferrer: String?
        @Named("landingPage")
        public var landingPage: String?
        @Named("pageBeforeConversionPage")
        public var pageBeforeConversionPage: String?
        public var utm: VercelContracts3.V1.Teams.RequestValues.Create.Attribution.Utm?

        public init(sessionReferrer: String? = nil, landingPage: String? = nil, pageBeforeConversionPage: String? = nil, utm: VercelContracts3.V1.Teams.RequestValues.Create.Attribution.Utm? = nil) {
            self.sessionReferrer = sessionReferrer
            self.landingPage = landingPage
            self.pageBeforeConversionPage = pageBeforeConversionPage
            self.utm = utm
        }
    }
}
