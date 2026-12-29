public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Vercel_Types
public import Vercel_Types_1
public import Vercel_Types_2
public import Vercel_Types_3

extension VercelContracts3.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Env: Env.Interface, Sendable {
        public protocol Interface {
            var unlink: VercelContracts3.V1.Env.Unlink { get }
            func list(_ query: VercelContracts3.V1.Env.Request.ListQuery) async throws(Vercel.Failure) -> VercelContracts3.V1.Env.Reply.List
            func create(_ query: VercelContracts3.V1.Env.Request.CreateQuery, _ request: VercelContracts3.V1.Env.Request.Create) async throws(Vercel.Failure) -> VercelContracts3.V1.Env.Reply.Create
            func update(_ query: VercelContracts3.V1.Env.Request.UpdateQuery, _ request: VercelContracts3.V1.Env.Request.Update) async throws(Vercel.Failure) -> VercelContracts3.V1.Env.Reply.Update
            func delete(_ query: VercelContracts3.V1.Env.Request.DeleteQuery, _ request: VercelContracts3.V1.Env.Request.Delete) async throws(Vercel.Failure) -> VercelContracts3.V1.Env.Reply.Delete
            func get(id: String, _ query: VercelContracts3.V1.Env.Request.GetQuery) async throws(Vercel.Failure) -> Vercel.NewEnvVar
        }
    }
}

extension VercelContracts3.V1.Env: HTTP.Interface {}

extension VercelContracts3.V1.Env.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/env"
        HTTP.Query.form(VercelContracts3.V1.Env.Request.ListQuery.self)
    }
}

extension VercelContracts3.V1.Env.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/env"
        HTTP.Query.form(VercelContracts3.V1.Env.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts3.V1.Env.Request.Create.self)
    }
}

extension VercelContracts3.V1.Env.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/env"
        HTTP.Query.form(VercelContracts3.V1.Env.Request.UpdateQuery.self)
        HTTP.Body.json(VercelContracts3.V1.Env.Request.Update.self)
    }
}

extension VercelContracts3.V1.Env.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/env"
        HTTP.Query.form(VercelContracts3.V1.Env.Request.DeleteQuery.self)
        HTTP.Body.json(VercelContracts3.V1.Env.Request.Delete.self)
    }
}

extension VercelContracts3.V1.Env.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/env"
        \.id
        HTTP.Query.form(VercelContracts3.V1.Env.Request.GetQuery.self)
    }
}

extension VercelContracts3.V1.Env {
    public enum Request {}
}

extension VercelContracts3.V1.Env.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var search: String?
        @Named("projectId")
        public var projectId: String?
        public var ids: String?
        public var excludeIds: String?
        @Named("exclude-ids")
        public var excludeIds2: String?
        @Named("exclude_projectId")
        public var excludeProjectId: String?
        @Named("exclude-projectId")
        public var excludeProjectId2: String?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(
            search: String? = nil,
            projectId: String? = nil,
            ids: String? = nil,
            excludeIds: String? = nil,
            excludeIds2: String? = nil,
            excludeProjectId: String? = nil,
            excludeProjectId2: String? = nil,
            teamId: String? = nil,
            slug: String? = nil
        ) {
            self.search = search
            self.projectId = projectId
            self.ids = ids
            self.excludeIds = excludeIds
            self.excludeIds2 = excludeIds2
            self.excludeProjectId = excludeProjectId
            self.excludeProjectId2 = excludeProjectId2
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts3.V1.Env.Request {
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

extension VercelContracts3.V1.Env.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var evs: [VercelContracts3.V1.Env.Request.Create.Evs]
        public var type: VercelContracts3.V1.Env.Request.Create.TypeValue?
        public var target: [VercelContracts3.V1.Env.Request.Create.Target]?
        @Named("projectId")
        public var projectId: [String]?

        public init(
            evs: [VercelContracts3.V1.Env.Request.Create.Evs],
            type: VercelContracts3.V1.Env.Request.Create.TypeValue? = nil,
            target: [VercelContracts3.V1.Env.Request.Create.Target]? = nil,
            projectId: [String]? = nil
        ) {
            self.evs = evs
            self.type = type
            self.target = target
            self.projectId = projectId
        }
    }
}

extension VercelContracts3.V1.Env.Request {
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

extension VercelContracts3.V1.Env.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var updates: [String: VercelContracts3.V1.Env.Request.Update.Updates]

        public init(updates: [String: VercelContracts3.V1.Env.Request.Update.Updates]) {
            self.updates = updates
        }
    }
}

extension VercelContracts3.V1.Env.Request {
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

extension VercelContracts3.V1.Env.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var ids: [String]

        public init(ids: [String]) {
            self.ids = ids
        }
    }
}

extension VercelContracts3.V1.Env.Request {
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

extension VercelContracts3.V1.Env {
    public enum Reply {}
}

extension VercelContracts3.V1.Env.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [VercelContracts3.V1.Env.Reply.List.Data]
        public var pagination: Vercel.Pagination

        public init(data: [VercelContracts3.V1.Env.Reply.List.Data], pagination: Vercel.Pagination) {
            self.data = data
            self.pagination = pagination
        }
    }
}

extension VercelContracts3.V1.Env.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var created: [Vercel.NewEnvVar]
        public var failed: [Vercel.Failed]

        public init(created: [Vercel.NewEnvVar], failed: [Vercel.Failed]) {
            self.created = created
            self.failed = failed
        }
    }
}

extension VercelContracts3.V1.Env.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var failed: [Vercel.Failed]
        public var updated: [Vercel.NewEnvVar]

        public init(failed: [Vercel.Failed], updated: [Vercel.NewEnvVar]) {
            self.failed = failed
            self.updated = updated
        }
    }
}

extension VercelContracts3.V1.Env.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var deleted: [String]
        public var failed: [Vercel.Failed]

        public init(deleted: [String], failed: [Vercel.Failed]) {
            self.deleted = deleted
            self.failed = failed
        }
    }
}

extension VercelContracts3.V1.Env.Reply.List.Data.SecurityIssues {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "flags-secret-needs-split": .flagsSecretNeedsSplit
            case "readable-secret": .readableSecret
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .flagsSecretNeedsSplit: "flags-secret-needs-split"
        case .readableSecret: "readable-secret"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Env.Reply.List.Data.Target {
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

extension VercelContracts3.V1.Env.Reply.List.Data.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "encrypted": .encrypted
            case "plain": .plain
            case "sensitive": .sensitive
            case "system": .system
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .encrypted: "encrypted"
        case .plain: "plain"
        case .sensitive: "sensitive"
        case .system: "system"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Env.Reply.List.Data {
    public enum SecurityIssues: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case flagsSecretNeedsSplit
        case readableSecret
        case other(String)
    }
}

extension VercelContracts3.V1.Env.Reply.List.Data {
    public enum Target: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts3.V1.Env.Reply.List.Data {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case encrypted
        case plain
        case sensitive
        case system
        case other(String)
    }
}

extension VercelContracts3.V1.Env.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var decrypted: Bool
        public var id: String
        public var key: String
        @Named("securityIssues")
        public var securityIssues: [VercelContracts3.V1.Env.Reply.List.Data.SecurityIssues]
        @Named("applyToAllCustomEnvironments")
        public var applyToAllCustomEnvironments: Bool?
        public var comment: String?
        @Named("createdAt")
        public var createdAt: Double?
        @Named("createdBy")
        public var createdBy: String?
        @Named("customEnvironmentIds")
        public var customEnvironmentIds: [String]?
        @Named("deletedAt")
        public var deletedAt: Double?
        @Named("deletedBy")
        public var deletedBy: String?
        @Named("lastEditedByDisplayName")
        public var lastEditedByDisplayName: String?
        @Named("lastEditedByPrincipal")
        public var lastEditedByPrincipal: Vercel.LastEditedByPrincipal?
        @Named("ownerId")
        public var ownerId: String?
        @Named("projectId")
        public var projectId: [String]?
        public var target: [VercelContracts3.V1.Env.Reply.List.Data.Target]?
        public var type: VercelContracts3.V1.Env.Reply.List.Data.TypeValue?
        @Named("updatedAt")
        public var updatedAt: Double?
        @Named("updatedBy")
        public var updatedBy: String?
        public var value: String?

        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            decrypted: Bool,
            id: String,
            key: String,
            securityIssues: [VercelContracts3.V1.Env.Reply.List.Data.SecurityIssues],
            applyToAllCustomEnvironments: Bool? = nil,
            comment: String? = nil,
            createdAt: Double? = nil,
            createdBy: String? = nil,
            customEnvironmentIds: [String]? = nil,
            deletedAt: Double? = nil,
            deletedBy: String? = nil,
            lastEditedByDisplayName: String? = nil,
            lastEditedByPrincipal: Vercel.LastEditedByPrincipal? = nil,
            ownerId: String? = nil,
            projectId: [String]? = nil,
            target: [VercelContracts3.V1.Env.Reply.List.Data.Target]? = nil,
            type: VercelContracts3.V1.Env.Reply.List.Data.TypeValue? = nil,
            updatedAt: Double? = nil,
            updatedBy: String? = nil,
            value: String? = nil
        ) {
            self.created = created
            self.decrypted = decrypted
            self.id = id
            self.key = key
            self.securityIssues = securityIssues
            self.applyToAllCustomEnvironments = applyToAllCustomEnvironments
            self.comment = comment
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.customEnvironmentIds = customEnvironmentIds
            self.deletedAt = deletedAt
            self.deletedBy = deletedBy
            self.lastEditedByDisplayName = lastEditedByDisplayName
            self.lastEditedByPrincipal = lastEditedByPrincipal
            self.ownerId = ownerId
            self.projectId = projectId
            self.target = target
            self.type = type
            self.updatedAt = updatedAt
            self.updatedBy = updatedBy
            self.value = value
        }
    }
}

extension VercelContracts3.V1.Env.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "encrypted": .encrypted
            case "sensitive": .sensitive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .encrypted: "encrypted"
        case .sensitive: "sensitive"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Env.Request.Create.Target {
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

extension VercelContracts3.V1.Env.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Evs: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var value: String
        public var comment: String?

        public init(key: String, value: String, comment: String? = nil) {
            self.key = key
            self.value = value
            self.comment = comment
        }
    }
}

extension VercelContracts3.V1.Env.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case encrypted
        case sensitive
        case other(String)
    }
}

extension VercelContracts3.V1.Env.Request.Create {
    public enum Target: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case production
        case preview
        case development
        case other(String)
    }
}

extension VercelContracts3.V1.Env.Request.Update.Updates.Target {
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

extension VercelContracts3.V1.Env.Request.Update.Updates.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "encrypted": .encrypted
            case "sensitive": .sensitive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .encrypted: "encrypted"
        case .sensitive: "sensitive"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Env.Request.Update.Updates {
    public enum Target: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case production
        case preview
        case development
        case other(String)
    }
}

extension VercelContracts3.V1.Env.Request.Update.Updates {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectIdUpdates: Hashable, Sendable, JSON.Coded {
        public var link: [String]?
        public var unlink: [String]?

        public init(link: [String]? = nil, unlink: [String]? = nil) {
            self.link = link
            self.unlink = unlink
        }
    }
}

extension VercelContracts3.V1.Env.Request.Update.Updates {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case encrypted
        case sensitive
        case other(String)
    }
}

extension VercelContracts3.V1.Env.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Updates: Hashable, Sendable, JSON.Coded {
        public var key: String?
        public var value: String?
        public var target: [VercelContracts3.V1.Env.Request.Update.Updates.Target]?
        @Named("projectId")
        public var projectId: [String]?
        @Named("projectIdUpdates")
        public var projectIdUpdates: VercelContracts3.V1.Env.Request.Update.Updates.ProjectIdUpdates?
        public var type: VercelContracts3.V1.Env.Request.Update.Updates.TypeValue?
        public var comment: String?

        public init(
            key: String? = nil,
            value: String? = nil,
            target: [VercelContracts3.V1.Env.Request.Update.Updates.Target]? = nil,
            projectId: [String]? = nil,
            projectIdUpdates: VercelContracts3.V1.Env.Request.Update.Updates.ProjectIdUpdates? = nil,
            type: VercelContracts3.V1.Env.Request.Update.Updates.TypeValue? = nil,
            comment: String? = nil
        ) {
            self.key = key
            self.value = value
            self.target = target
            self.projectId = projectId
            self.projectIdUpdates = projectIdUpdates
            self.type = type
            self.comment = comment
        }
    }
}
