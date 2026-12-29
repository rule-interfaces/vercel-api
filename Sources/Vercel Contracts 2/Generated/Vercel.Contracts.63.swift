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
public import Vercel_Types_3
public import Vercel_Types_4

extension VercelContracts2.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Drains: Drains.Interface, Sendable {
        public protocol Interface {
            var test: VercelContracts2.V1.Drains.Test { get }
            func list(_ query: VercelContracts2.V1.Drains.Request.ListQuery) async throws(Vercel.Failure) -> VercelContracts2.V1.Drains.Reply.List
            func create(_ query: VercelContracts2.V1.Drains.Request.CreateQuery, _ request: VercelContracts2.V1.Drains.Request.Create) async throws(Vercel.Failure) -> Vercel.CreateDrainReply
            func get(id: String, _ query: VercelContracts2.V1.Drains.Request.GetQuery) async throws(Vercel.Failure) -> Vercel.Drains
            func update(
                id: String,
                _ query: VercelContracts2.V1.Drains.Request.UpdateQuery,
                _ request: VercelContracts2.V1.Drains.Request.Update
            ) async throws(Vercel.Failure) -> Vercel.CreateDrainReply
            func delete(id: String, _ query: VercelContracts2.V1.Drains.Request.DeleteQuery) async throws(Vercel.Failure)
        }
    }
}

extension VercelContracts2.V1.Drains: HTTP.Interface {}

extension VercelContracts2.V1.Drains.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/drains"
        HTTP.Query.form(VercelContracts2.V1.Drains.Request.ListQuery.self)
    }
}

extension VercelContracts2.V1.Drains.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/drains"
        HTTP.Query.form(VercelContracts2.V1.Drains.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts2.V1.Drains.Request.Create.self)
    }
}

extension VercelContracts2.V1.Drains.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/drains"
        \.id
        HTTP.Query.form(VercelContracts2.V1.Drains.Request.GetQuery.self)
    }
}

extension VercelContracts2.V1.Drains.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/drains"
        \.id
        HTTP.Query.form(VercelContracts2.V1.Drains.Request.UpdateQuery.self)
        HTTP.Body.json(VercelContracts2.V1.Drains.Request.Update.self)
    }
}

extension VercelContracts2.V1.Drains.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/drains"
        \.id
        HTTP.Query.form(VercelContracts2.V1.Drains.Request.DeleteQuery.self)
    }
}

extension VercelContracts2.V1.Drains {
    public enum Request {}
}

extension VercelContracts2.V1.Drains.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("projectId")
        public var projectId: String?
        @Named("includeMetadata")
        public var includeMetadata: Bool?
        @Named("includeDeliveryStats")
        public var includeDeliveryStats: Bool?
        @Named("includeSecrets")
        public var includeSecrets: Bool?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(projectId: String? = nil, includeMetadata: Bool? = nil, includeDeliveryStats: Bool? = nil, includeSecrets: Bool? = nil, teamId: String? = nil, slug: String? = nil) {
            self.projectId = projectId
            self.includeMetadata = includeMetadata
            self.includeDeliveryStats = includeDeliveryStats
            self.includeSecrets = includeSecrets
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts2.V1.Drains.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("includeSecrets")
        public var includeSecrets: Bool?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(includeSecrets: Bool? = nil, teamId: String? = nil, slug: String? = nil) {
            self.includeSecrets = includeSecrets
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts2.V1.Drains.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var projects: VercelContracts2.V1.Drains.Request.Create.Projects
        public var schemas: [String: Vercel.Schemas2]
        @Named("projectIds")
        public var projectIds: [String]?
        public var filter: VercelContracts2.V1.Drains.Request.Create.Filter?
        public var delivery: Vercel.Delivery2?
        public var sampling: [Vercel.Sampling2]?
        public var transforms: [Vercel.Project3]?
        public var source: Vercel.Source3?
        @Named("enableAutoPause")
        public var enableAutoPause: Bool?

        public init(
            name: String,
            projects: VercelContracts2.V1.Drains.Request.Create.Projects,
            schemas: [String: Vercel.Schemas2],
            projectIds: [String]? = nil,
            filter: VercelContracts2.V1.Drains.Request.Create.Filter? = nil,
            delivery: Vercel.Delivery2? = nil,
            sampling: [Vercel.Sampling2]? = nil,
            transforms: [Vercel.Project3]? = nil,
            source: Vercel.Source3? = nil,
            enableAutoPause: Bool? = nil
        ) {
            self.name = name
            self.projects = projects
            self.schemas = schemas
            self.projectIds = projectIds
            self.filter = filter
            self.delivery = delivery
            self.sampling = sampling
            self.transforms = transforms
            self.source = source
            self.enableAutoPause = enableAutoPause
        }
    }
}

extension VercelContracts2.V1.Drains.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("includeMetadata")
        public var includeMetadata: Bool?
        @Named("includeDeliveryStats")
        public var includeDeliveryStats: Bool?
        @Named("includeSecrets")
        public var includeSecrets: Bool?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(includeMetadata: Bool? = nil, includeDeliveryStats: Bool? = nil, includeSecrets: Bool? = nil, teamId: String? = nil, slug: String? = nil) {
            self.includeMetadata = includeMetadata
            self.includeDeliveryStats = includeDeliveryStats
            self.includeSecrets = includeSecrets
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts2.V1.Drains.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("includeSecrets")
        public var includeSecrets: Bool?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(includeSecrets: Bool? = nil, teamId: String? = nil, slug: String? = nil) {
            self.includeSecrets = includeSecrets
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts2.V1.Drains.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var projects: VercelContracts2.V1.Drains.Request.Update.Projects?
        @Named("projectIds")
        public var projectIds: [String]?
        public var filter: VercelContracts2.V1.Drains.Request.Update.Filter?
        public var schemas: [String: Vercel.Schemas2]?
        public var delivery: Vercel.Delivery2?
        public var sampling: [Vercel.Sampling2]?
        public var transforms: [Vercel.Project3]?
        public var status: VercelContracts2.V1.Drains.Request.Update.Status?
        public var source: Vercel.Source3?
        @Named("enableAutoPause")
        public var enableAutoPause: Bool?

        public init(
            name: String? = nil,
            projects: VercelContracts2.V1.Drains.Request.Update.Projects? = nil,
            projectIds: [String]? = nil,
            filter: VercelContracts2.V1.Drains.Request.Update.Filter? = nil,
            schemas: [String: Vercel.Schemas2]? = nil,
            delivery: Vercel.Delivery2? = nil,
            sampling: [Vercel.Sampling2]? = nil,
            transforms: [Vercel.Project3]? = nil,
            status: VercelContracts2.V1.Drains.Request.Update.Status? = nil,
            source: Vercel.Source3? = nil,
            enableAutoPause: Bool? = nil
        ) {
            self.name = name
            self.projects = projects
            self.projectIds = projectIds
            self.filter = filter
            self.schemas = schemas
            self.delivery = delivery
            self.sampling = sampling
            self.transforms = transforms
            self.status = status
            self.source = source
            self.enableAutoPause = enableAutoPause
        }
    }
}

extension VercelContracts2.V1.Drains.Request {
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

extension VercelContracts2.V1.Drains {
    public enum Reply {}
}

extension VercelContracts2.V1.Drains.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var drains: VercelContracts2.V1.Drains.Reply.List.Drains

        public init(drains: VercelContracts2.V1.Drains.Reply.List.Drains) {
            self.drains = drains
        }
    }
}

extension VercelContracts2.V1.Drains.Reply.List.Drains.ObjectList.DisabledReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "account-plan-downgrade": .accountPlanDowngrade
            case "auto-paused-delivery-errors": .autoPausedDeliveryErrors
            case "disabled-by-admin": .disabledByAdmin
            case "disabled-by-owner": .disabledByOwner
            case "feature-not-available": .featureNotAvailable
            case "limits-exceeded": .limitsExceeded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accountPlanDowngrade: "account-plan-downgrade"
        case .autoPausedDeliveryErrors: "auto-paused-delivery-errors"
        case .disabledByAdmin: "disabled-by-admin"
        case .disabledByOwner: "disabled-by-owner"
        case .featureNotAvailable: "feature-not-available"
        case .limitsExceeded: "limits-exceeded"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Drains.Reply.List.Drains.ObjectList.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "disabled": .disabled
            case "enabled": .enabled
            case "errored": .errored
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "disabled"
        case .enabled: "enabled"
        case .errored: "errored"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Drains.Reply.List.Drains.ObjectList {
    public enum DisabledReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accountPlanDowngrade
        case autoPausedDeliveryErrors
        case disabledByAdmin
        case disabledByOwner
        case featureNotAvailable
        case limitsExceeded
        case other(String)
    }
}

extension VercelContracts2.V1.Drains.Reply.List.Drains.ObjectList {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case enabled
        case errored
        case other(String)
    }
}

extension VercelContracts2.V1.Drains.Reply.List.Drains {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray {
                    do throws(JSON.Error) {
                        return .drainsList(try JSON.Array(Vercel.Drains.coder).parse(json: json))
                    } catch {}
                }
                if json.isArray { return .objectList(try JSON.Array(VercelContracts2.V1.Drains.Reply.List.Drains.ObjectList.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .drainsList(let value): try JSON.Array(Vercel.Drains.coder).json(value)
                case .objectList(let value): try JSON.Array(VercelContracts2.V1.Drains.Reply.List.Drains.ObjectList.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Drains.Reply.List.Drains {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectList: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        public var delivery: Vercel.Delivery
        public var id: String
        public var name: String
        @Named("ownerId")
        public var ownerId: String
        public var schemas: Vercel.Schemas
        public var source: Vercel.Source2
        @Named("updatedAt")
        public var updatedAt: Double
        @Named("disabledAt")
        public var disabledAt: Double?
        @Named("disabledBy")
        public var disabledBy: String?
        @Named("disabledReason")
        public var disabledReason: VercelContracts2.V1.Drains.Reply.List.Drains.ObjectList.DisabledReason?
        @Named("firstErrorTimestamp")
        public var firstErrorTimestamp: Double?
        @Named("projectIds")
        public var projectIds: [String]?
        public var sampling: [Vercel.Sampling]?
        public var status: VercelContracts2.V1.Drains.Reply.List.Drains.ObjectList.Status?
        @Named("teamId")
        public var teamId: String?
        @Named("deliveryStats")
        public var deliveryStats: Vercel.DeliveryStats?
        @Named("enableAutoPause")
        public var enableAutoPause: Bool?
        @Named("filterV2")
        public var filterV2: Vercel.FilterV2?
        @Named("integrationConfigurationUri")
        public var integrationConfigurationUri: String?
        @Named("integrationIcon")
        public var integrationIcon: String?
        @Named("integrationWebsite")
        public var integrationWebsite: String?
        @Named("projectAccess")
        public var projectAccess: Vercel.ProjectAccess?

        public init(
            createdAt: Double,
            delivery: Vercel.Delivery,
            id: String,
            name: String,
            ownerId: String,
            schemas: Vercel.Schemas,
            source: Vercel.Source2,
            updatedAt: Double,
            disabledAt: Double? = nil,
            disabledBy: String? = nil,
            disabledReason: VercelContracts2.V1.Drains.Reply.List.Drains.ObjectList.DisabledReason? = nil,
            firstErrorTimestamp: Double? = nil,
            projectIds: [String]? = nil,
            sampling: [Vercel.Sampling]? = nil,
            status: VercelContracts2.V1.Drains.Reply.List.Drains.ObjectList.Status? = nil,
            teamId: String? = nil,
            deliveryStats: Vercel.DeliveryStats? = nil,
            enableAutoPause: Bool? = nil,
            filterV2: Vercel.FilterV2? = nil,
            integrationConfigurationUri: String? = nil,
            integrationIcon: String? = nil,
            integrationWebsite: String? = nil,
            projectAccess: Vercel.ProjectAccess? = nil
        ) {
            self.createdAt = createdAt
            self.delivery = delivery
            self.id = id
            self.name = name
            self.ownerId = ownerId
            self.schemas = schemas
            self.source = source
            self.updatedAt = updatedAt
            self.disabledAt = disabledAt
            self.disabledBy = disabledBy
            self.disabledReason = disabledReason
            self.firstErrorTimestamp = firstErrorTimestamp
            self.projectIds = projectIds
            self.sampling = sampling
            self.status = status
            self.teamId = teamId
            self.deliveryStats = deliveryStats
            self.enableAutoPause = enableAutoPause
            self.filterV2 = filterV2
            self.integrationConfigurationUri = integrationConfigurationUri
            self.integrationIcon = integrationIcon
            self.integrationWebsite = integrationWebsite
            self.projectAccess = projectAccess
        }
    }
}

extension VercelContracts2.V1.Drains.Reply.List {
    public enum Drains: Hashable, Sendable, JSON.Coded {
        indirect case drainsList([Vercel.Drains])
        indirect case objectList([VercelContracts2.V1.Drains.Reply.List.Drains.ObjectList])
        case other(JSON)
    }
}

extension VercelContracts2.V1.Drains.Request.Create.Projects {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "some": .some
            case "all": .all
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .some: "some"
        case .all: "all"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Drains.Request.Create {
    public enum Projects: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case some
        case all
        case other(String)
    }
}

extension VercelContracts2.V1.Drains.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filter: Hashable, Sendable, JSON.Coded {
        public var version: String
        public var filter: Vercel.Filter

        public init(version: String, filter: Vercel.Filter) {
            self.version = version
            self.filter = filter
        }
    }
}

extension VercelContracts2.V1.Drains.Request.Update.Projects {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "some": .some
            case "all": .all
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .some: "some"
        case .all: "all"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Drains.Request.Update.Filter {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["version", "filter"]) { return .object(try VercelContracts2.V1.Drains.Request.Update.Filter.Object.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts2.V1.Drains.Request.Update.Filter.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Drains.Request.Update.Filter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var version: String
        public var filter: Vercel.Filter

        public init(version: String, filter: Vercel.Filter) {
            self.version = version
            self.filter = filter
        }
    }
}

extension VercelContracts2.V1.Drains.Request.Update.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Drains.Request.Update {
    public enum Projects: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case some
        case all
        case other(String)
    }
}

extension VercelContracts2.V1.Drains.Request.Update {
    public enum Filter: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts2.V1.Drains.Request.Update.Filter.Object)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Drains.Request.Update {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}
