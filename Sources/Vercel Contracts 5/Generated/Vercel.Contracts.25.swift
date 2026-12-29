public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Vercel_Types
public import Vercel_Types_1
public import Vercel_Types_2

extension VercelContracts5.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Webhooks: Webhooks.Interface, Sendable {
        public protocol Interface {
            func list(_ query: VercelContracts5.V1.Webhooks.Request.ListQuery) async throws(Vercel.Failure) -> VercelContracts5.V1.Webhooks.Reply.List
            func create(
                _ query: VercelContracts5.V1.Webhooks.Request.CreateQuery,
                _ request: VercelContracts5.V1.Webhooks.Request.Create
            ) async throws(Vercel.Failure) -> VercelContracts5.V1.Webhooks.Reply.Create
            func get(id: String, _ query: VercelContracts5.V1.Webhooks.Request.GetQuery) async throws(Vercel.Failure) -> Vercel.GetWebhooksReply
            func delete(id: String, _ query: VercelContracts5.V1.Webhooks.Request.DeleteQuery) async throws(Vercel.Failure)
        }
    }
}

extension VercelContracts5.V1.Webhooks: HTTP.Interface {}

extension VercelContracts5.V1.Webhooks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/webhooks"
        HTTP.Query.form(VercelContracts5.V1.Webhooks.Request.ListQuery.self)
    }
}

extension VercelContracts5.V1.Webhooks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/webhooks"
        HTTP.Query.form(VercelContracts5.V1.Webhooks.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts5.V1.Webhooks.Request.Create.self)
    }
}

extension VercelContracts5.V1.Webhooks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/webhooks"
        \.id
        HTTP.Query.form(VercelContracts5.V1.Webhooks.Request.GetQuery.self)
    }
}

extension VercelContracts5.V1.Webhooks.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/webhooks"
        \.id
        HTTP.Query.form(VercelContracts5.V1.Webhooks.Request.DeleteQuery.self)
    }
}

extension VercelContracts5.V1.Webhooks {
    public enum Request {}
}

extension VercelContracts5.V1.Webhooks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("projectId")
        public var projectId: String?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(projectId: String? = nil, teamId: String? = nil, slug: String? = nil) {
            self.projectId = projectId
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts5.V1.Webhooks.Request {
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

extension VercelContracts5.V1.Webhooks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var events: [String]
        @Named("projectIds")
        public var projectIds: [String]?

        public init(url: Coder::Coder.Text<IETF.RFC.`3986`.URI>, events: [String], projectIds: [String]? = nil) {
            self.url = url
            self.events = events
            self.projectIds = projectIds
        }
    }
}

extension VercelContracts5.V1.Webhooks.Request {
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

extension VercelContracts5.V1.Webhooks.Request {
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

extension VercelContracts5.V1.Webhooks {
    public enum Reply {}
}

extension VercelContracts5.V1.Webhooks.Reply {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case objectList([VercelContracts5.V1.Webhooks.Reply.List.ObjectList])
        indirect case getWebhooksReplyList([Vercel.GetWebhooksReply])
        case other(JSON)
    }
}

extension VercelContracts5.V1.Webhooks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        public var events: [String]
        public var id: String
        @Named("ownerId")
        public var ownerId: String
        public var secret: String
        @Named("updatedAt")
        public var updatedAt: Double
        public var url: String
        @Named("alertRuleIds")
        public var alertRuleIds: [String]?
        @Named("projectIds")
        public var projectIds: [String]?

        public init(createdAt: Double, events: [String], id: String, ownerId: String, secret: String, updatedAt: Double, url: String, alertRuleIds: [String]? = nil, projectIds: [String]? = nil) {
            self.createdAt = createdAt
            self.events = events
            self.id = id
            self.ownerId = ownerId
            self.secret = secret
            self.updatedAt = updatedAt
            self.url = url
            self.alertRuleIds = alertRuleIds
            self.projectIds = projectIds
        }
    }
}

extension VercelContracts5.V1.Webhooks.Reply.List {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray {
                    do throws(JSON.Error) {
                        return .objectList(try JSON.Array(VercelContracts5.V1.Webhooks.Reply.List.ObjectList.coder).parse(json: json))
                    } catch {}
                }
                if json.isArray { return .getWebhooksReplyList(try JSON.Array(Vercel.GetWebhooksReply.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .objectList(let value): try JSON.Array(VercelContracts5.V1.Webhooks.Reply.List.ObjectList.coder).json(value)
                case .getWebhooksReplyList(let value): try JSON.Array(Vercel.GetWebhooksReply.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Webhooks.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectList: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        public var events: [String]
        public var id: String
        @Named("ownerId")
        public var ownerId: String
        @Named("updatedAt")
        public var updatedAt: Double
        public var url: String
        @Named("alertRuleIds")
        public var alertRuleIds: [String]?
        @Named("projectIds")
        public var projectIds: [String]?
        @Named("projectsMetadata")
        public var projectsMetadata: [Vercel.ProjectsMetadata]?

        public init(
            createdAt: Double,
            events: [String],
            id: String,
            ownerId: String,
            updatedAt: Double,
            url: String,
            alertRuleIds: [String]? = nil,
            projectIds: [String]? = nil,
            projectsMetadata: [Vercel.ProjectsMetadata]? = nil
        ) {
            self.createdAt = createdAt
            self.events = events
            self.id = id
            self.ownerId = ownerId
            self.updatedAt = updatedAt
            self.url = url
            self.alertRuleIds = alertRuleIds
            self.projectIds = projectIds
            self.projectsMetadata = projectsMetadata
        }
    }
}
