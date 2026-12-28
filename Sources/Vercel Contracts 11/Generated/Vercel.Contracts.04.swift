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

extension VercelContracts11.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            func list(_ query: VercelContracts11.V3.Events.Request.ListQuery) async throws(Vercel.Failure) -> VercelContracts11.V3.Events.Reply.List
        }
    }
}

extension VercelContracts11.V3.Events: HTTP.Interface {}

extension VercelContracts11.V3.Events.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/events"
        HTTP.Query.form(VercelContracts11.V3.Events.Request.ListQuery.self)
    }
}

extension VercelContracts11.V3.Events {
    public enum Request {}
}

extension VercelContracts11.V3.Events.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Double?
        public var since: String?
        public var until: String?
        public var types: String?
        @Named("userId")
        public var userId: String?
        @Named("principalId")
        public var principalId: String?
        @Named("projectIds")
        public var projectIds: String?
        @Named("entityId")
        public var entityId: String?
        @Named("withPayload")
        public var withPayload: String?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(
            limit: Double? = nil,
            since: String? = nil,
            until: String? = nil,
            types: String? = nil,
            userId: String? = nil,
            principalId: String? = nil,
            projectIds: String? = nil,
            entityId: String? = nil,
            withPayload: String? = nil,
            teamId: String? = nil,
            slug: String? = nil
        ) {
            self.limit = limit
            self.since = since
            self.until = until
            self.types = types
            self.userId = userId
            self.principalId = principalId
            self.projectIds = projectIds
            self.entityId = entityId
            self.withPayload = withPayload
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts11.V3.Events {
    public enum Reply {}
}

extension VercelContracts11.V3.Events.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var events: [Vercel.UserEvent]

        public init(events: [Vercel.UserEvent]) {
            self.events = events
        }
    }
}
