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

extension VercelContracts6.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Teams: Teams.Interface, Sendable {
        public protocol Interface {
            var featureFlags: VercelContracts6.V1.Teams.FeatureFlags { get }
            var request: VercelContracts6.V1.Teams.Request { get }
            var members: VercelContracts6.V1.Teams.Members { get }
            var invites: VercelContracts6.V1.Teams.Invites { get }
            var microfrontends: VercelContracts6.V1.Teams.Microfrontends { get }
            func create(_ request: VercelContracts6.V1.Teams.RequestValues.Create) async throws(Vercel.Failure) -> VercelContracts6.V1.Teams.Reply.Create
            func update(
                teamId: String,
                _ query: VercelContracts6.V1.Teams.RequestValues.UpdateQuery,
                _ request: VercelContracts6.V1.Teams.RequestValues.Update
            ) async throws(Vercel.Failure) -> VercelContracts6.V1.Teams.Reply.Update
            func delete(
                teamId: String,
                _ query: VercelContracts6.V1.Teams.RequestValues.DeleteQuery,
                _ request: VercelContracts6.V1.Teams.RequestValues.Delete
            ) async throws(Vercel.Failure) -> VercelContracts6.V1.Teams.Reply.Delete
        }
    }
}

extension VercelContracts6.V1.Teams: HTTP.Interface {}

extension VercelContracts6.V1.Teams.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/teams"
        HTTP.Body.json(VercelContracts6.V1.Teams.RequestValues.Create.self)
    }
}

extension VercelContracts6.V1.Teams.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/teams"
        \.teamId
        "dsync-roles"
        HTTP.Query.form(VercelContracts6.V1.Teams.RequestValues.UpdateQuery.self)
        HTTP.Body.json(VercelContracts6.V1.Teams.RequestValues.Update.self)
    }
}

extension VercelContracts6.V1.Teams.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/teams"
        \.teamId
        HTTP.Query.form(VercelContracts6.V1.Teams.RequestValues.DeleteQuery.self)
        HTTP.Body.json(VercelContracts6.V1.Teams.RequestValues.Delete.self)
    }
}

extension VercelContracts6.V1.Teams {
    public enum RequestValues {}
}

extension VercelContracts6.V1.Teams.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var slug: String
        public var name: String?
        public var attribution: VercelContracts6.V1.Teams.RequestValues.Create.Attribution?

        public init(slug: String, name: String? = nil, attribution: VercelContracts6.V1.Teams.RequestValues.Create.Attribution? = nil) {
            self.slug = slug
            self.name = name
            self.attribution = attribution
        }
    }
}

extension VercelContracts6.V1.Teams.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var slug: String?

        public init(slug: String? = nil) {
            self.slug = slug
        }
    }
}

extension VercelContracts6.V1.Teams.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var roles: [String: VercelContracts6.V1.Teams.RequestValues.Update.Roles]

        public init(roles: [String: VercelContracts6.V1.Teams.RequestValues.Update.Roles]) {
            self.roles = roles
        }
    }
}

extension VercelContracts6.V1.Teams.RequestValues {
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

extension VercelContracts6.V1.Teams.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var reasons: [VercelContracts6.V1.Teams.RequestValues.Delete.Reasons]?

        public init(reasons: [VercelContracts6.V1.Teams.RequestValues.Delete.Reasons]? = nil) {
            self.reasons = reasons
        }
    }
}

extension VercelContracts6.V1.Teams {
    public enum Reply {}
}

extension VercelContracts6.V1.Teams.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var slug: String

        public init(id: String, slug: String) {
            self.id = id
            self.slug = slug
        }
    }
}

extension VercelContracts6.V1.Teams.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var ok: Bool

        public init(ok: Bool) {
            self.ok = ok
        }
    }
}

extension VercelContracts6.V1.Teams.Reply {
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

extension VercelContracts6.V1.Teams.RequestValues.Create.Attribution {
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

extension VercelContracts6.V1.Teams.RequestValues.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Attribution: Hashable, Sendable, JSON.Coded {
        @Named("sessionReferrer")
        public var sessionReferrer: String?
        @Named("landingPage")
        public var landingPage: String?
        @Named("pageBeforeConversionPage")
        public var pageBeforeConversionPage: String?
        public var utm: VercelContracts6.V1.Teams.RequestValues.Create.Attribution.Utm?

        public init(sessionReferrer: String? = nil, landingPage: String? = nil, pageBeforeConversionPage: String? = nil, utm: VercelContracts6.V1.Teams.RequestValues.Create.Attribution.Utm? = nil) {
            self.sessionReferrer = sessionReferrer
            self.landingPage = landingPage
            self.pageBeforeConversionPage = pageBeforeConversionPage
            self.utm = utm
        }
    }
}

extension VercelContracts6.V1.Teams.RequestValues.Update.Roles.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OWNER": .owner
            case "MEMBER": .member
            case "DEVELOPER": .developer
            case "SECURITY": .security
            case "BILLING": .billing
            case "VIEWER": .viewer
            case "VIEWER_FOR_PLUS": .viewerForPlus
            case "CONTRIBUTOR": .contributor
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .owner: "OWNER"
        case .member: "MEMBER"
        case .developer: "DEVELOPER"
        case .security: "SECURITY"
        case .billing: "BILLING"
        case .viewer: "VIEWER"
        case .viewerForPlus: "VIEWER_FOR_PLUS"
        case .contributor: "CONTRIBUTOR"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Teams.RequestValues.Update.Roles {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString
                    && [
                        .string("OWNER"),
                        .string("MEMBER"),
                        .string("DEVELOPER"),
                        .string("SECURITY"),
                        .string("BILLING"),
                        .string("VIEWER"),
                        .string("VIEWER_FOR_PLUS"),
                        .string("CONTRIBUTOR"),
                    ].contains(json)
                {
                    return .choice(try VercelContracts6.V1.Teams.RequestValues.Update.Roles.Choice.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["accessGroupId"]) { return .object(try VercelContracts6.V1.Teams.RequestValues.Update.Roles.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try VercelContracts6.V1.Teams.RequestValues.Update.Roles.Choice.coder.json(value)
                case .object(let value): try VercelContracts6.V1.Teams.RequestValues.Update.Roles.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Teams.RequestValues.Update.Roles {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case owner
        case member
        case developer
        case security
        case billing
        case viewer
        case viewerForPlus
        case contributor
        case other(String)
    }
}

extension VercelContracts6.V1.Teams.RequestValues.Update.Roles {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        @Named("accessGroupId")
        public var accessGroupId: String

        public init(accessGroupId: String) {
            self.accessGroupId = accessGroupId
        }
    }
}

extension VercelContracts6.V1.Teams.RequestValues.Update {
    public enum Roles: Hashable, Sendable, JSON.Coded {
        indirect case choice(VercelContracts6.V1.Teams.RequestValues.Update.Roles.Choice)
        indirect case object(VercelContracts6.V1.Teams.RequestValues.Update.Roles.Object)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Teams.RequestValues.Delete {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reasons: Hashable, Sendable, JSON.Coded {
        public var slug: String
        public var description: String

        public init(slug: String, description: String) {
            self.slug = slug
            self.description = description
        }
    }
}
