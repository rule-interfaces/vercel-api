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
public import Vercel_Types_2

extension VercelContracts6.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Env: Env.Interface, Sendable {
        public protocol Interface {
            var unlink: VercelContracts6.V1.Env.Unlink { get }
            func list(_ query: VercelContracts6.V1.Env.Request.ListQuery) async throws(Vercel.Failure) -> VercelContracts6.V1.Env.Reply.List
            func create(_ query: VercelContracts6.V1.Env.Request.CreateQuery, _ request: VercelContracts6.V1.Env.Request.Create) async throws(Vercel.Failure) -> VercelContracts6.V1.Env.Reply.Create
            func update(_ query: VercelContracts6.V1.Env.Request.UpdateQuery, _ request: VercelContracts6.V1.Env.Request.Update) async throws(Vercel.Failure) -> VercelContracts6.V1.Env.Reply.Update
            func delete(_ query: VercelContracts6.V1.Env.Request.DeleteQuery, _ request: VercelContracts6.V1.Env.Request.Delete) async throws(Vercel.Failure) -> VercelContracts6.V1.Env.Reply.Delete
            func get(id: String, _ query: VercelContracts6.V1.Env.Request.GetQuery) async throws(Vercel.Failure) -> VercelContracts6.V1.Env.Reply.Get
        }
    }
}

extension VercelContracts6.V1.Env: HTTP.Interface {}

extension VercelContracts6.V1.Env.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/env"
        HTTP.Query.form(VercelContracts6.V1.Env.Request.ListQuery.self)
    }
}

extension VercelContracts6.V1.Env.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/env"
        HTTP.Query.form(VercelContracts6.V1.Env.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts6.V1.Env.Request.Create.self)
    }
}

extension VercelContracts6.V1.Env.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/env"
        HTTP.Query.form(VercelContracts6.V1.Env.Request.UpdateQuery.self)
        HTTP.Body.json(VercelContracts6.V1.Env.Request.Update.self)
    }
}

extension VercelContracts6.V1.Env.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/env"
        HTTP.Query.form(VercelContracts6.V1.Env.Request.DeleteQuery.self)
        HTTP.Body.json(VercelContracts6.V1.Env.Request.Delete.self)
    }
}

extension VercelContracts6.V1.Env.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/env"
        \.id
        HTTP.Query.form(VercelContracts6.V1.Env.Request.GetQuery.self)
    }
}

extension VercelContracts6.V1.Env {
    public enum Request {}
}

extension VercelContracts6.V1.Env.Request {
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

extension VercelContracts6.V1.Env.Request {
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

extension VercelContracts6.V1.Env.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var evs: [VercelContracts6.V1.Env.Request.Create.Evs]
        public var type: VercelContracts6.V1.Env.Request.Create.TypeValue?
        public var target: [VercelContracts6.V1.Env.Request.Create.Target]?
        @Named("projectId")
        public var projectId: [String]?

        public init(
            evs: [VercelContracts6.V1.Env.Request.Create.Evs],
            type: VercelContracts6.V1.Env.Request.Create.TypeValue? = nil,
            target: [VercelContracts6.V1.Env.Request.Create.Target]? = nil,
            projectId: [String]? = nil
        ) {
            self.evs = evs
            self.type = type
            self.target = target
            self.projectId = projectId
        }
    }
}

extension VercelContracts6.V1.Env.Request {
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

extension VercelContracts6.V1.Env.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var updates: [String: VercelContracts6.V1.Env.Request.Update.Updates]

        public init(updates: [String: VercelContracts6.V1.Env.Request.Update.Updates]) {
            self.updates = updates
        }
    }
}

extension VercelContracts6.V1.Env.Request {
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

extension VercelContracts6.V1.Env.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var ids: [String]

        public init(ids: [String]) {
            self.ids = ids
        }
    }
}

extension VercelContracts6.V1.Env.Request {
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

extension VercelContracts6.V1.Env {
    public enum Reply {}
}

extension VercelContracts6.V1.Env.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [VercelContracts6.V1.Env.Reply.List.Data]
        public var pagination: Vercel.Pagination

        public init(data: [VercelContracts6.V1.Env.Reply.List.Data], pagination: Vercel.Pagination) {
            self.data = data
            self.pagination = pagination
        }
    }
}

extension VercelContracts6.V1.Env.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var created: [VercelContracts6.V1.Env.Reply.Create.Created]
        public var failed: [VercelContracts6.V1.Env.Reply.Create.Failed]

        public init(created: [VercelContracts6.V1.Env.Reply.Create.Created], failed: [VercelContracts6.V1.Env.Reply.Create.Failed]) {
            self.created = created
            self.failed = failed
        }
    }
}

extension VercelContracts6.V1.Env.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var failed: [VercelContracts6.V1.Env.Reply.Update.Failed]
        public var updated: [VercelContracts6.V1.Env.Reply.Update.Updated]

        public init(failed: [VercelContracts6.V1.Env.Reply.Update.Failed], updated: [VercelContracts6.V1.Env.Reply.Update.Updated]) {
            self.failed = failed
            self.updated = updated
        }
    }
}

extension VercelContracts6.V1.Env.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var deleted: [String]
        public var failed: [VercelContracts6.V1.Env.Reply.Delete.Failed]

        public init(deleted: [String], failed: [VercelContracts6.V1.Env.Reply.Delete.Failed]) {
            self.deleted = deleted
            self.failed = failed
        }
    }
}

extension VercelContracts6.V1.Env.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("applyToAllCustomEnvironments")
        public var applyToAllCustomEnvironments: Bool?
        public var comment: String?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("createdAt")
        public var createdAt: Double?
        @Named("createdBy")
        public var createdBy: String?
        @Named("customEnvironmentIds")
        public var customEnvironmentIds: [String]?
        public var decrypted: Bool?
        @Named("deletedAt")
        public var deletedAt: Double?
        @Named("deletedBy")
        public var deletedBy: String?
        public var id: String?
        public var key: String?
        @Named("lastEditedByDisplayName")
        public var lastEditedByDisplayName: String?
        @Named("lastEditedByPrincipal")
        public var lastEditedByPrincipal: VercelContracts6.V1.Env.Reply.Get.LastEditedByPrincipal?
        @Named("ownerId")
        public var ownerId: String?
        @Named("projectId")
        public var projectId: [String]?
        public var target: [VercelContracts6.V1.Env.Reply.Get.Target]?
        public var type: VercelContracts6.V1.Env.Reply.Get.TypeValue?
        @Named("updatedAt")
        public var updatedAt: Double?
        @Named("updatedBy")
        public var updatedBy: String?
        public var value: String?

        public init(
            applyToAllCustomEnvironments: Bool? = nil,
            comment: String? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdAt: Double? = nil,
            createdBy: String? = nil,
            customEnvironmentIds: [String]? = nil,
            decrypted: Bool? = nil,
            deletedAt: Double? = nil,
            deletedBy: String? = nil,
            id: String? = nil,
            key: String? = nil,
            lastEditedByDisplayName: String? = nil,
            lastEditedByPrincipal: VercelContracts6.V1.Env.Reply.Get.LastEditedByPrincipal? = nil,
            ownerId: String? = nil,
            projectId: [String]? = nil,
            target: [VercelContracts6.V1.Env.Reply.Get.Target]? = nil,
            type: VercelContracts6.V1.Env.Reply.Get.TypeValue? = nil,
            updatedAt: Double? = nil,
            updatedBy: String? = nil,
            value: String? = nil
        ) {
            self.applyToAllCustomEnvironments = applyToAllCustomEnvironments
            self.comment = comment
            self.created = created
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.customEnvironmentIds = customEnvironmentIds
            self.decrypted = decrypted
            self.deletedAt = deletedAt
            self.deletedBy = deletedBy
            self.id = id
            self.key = key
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

extension VercelContracts6.V1.Env.Reply.List.Data.LastEditedByPrincipal.User.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts6.V1.Env.Reply.List.Data.LastEditedByPrincipal.User {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension VercelContracts6.V1.Env.Reply.List.Data.LastEditedByPrincipal.App.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts6.V1.Env.Reply.List.Data.LastEditedByPrincipal.App {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case app
    }
}

extension VercelContracts6.V1.Env.Reply.List.Data.LastEditedByPrincipal {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("user") { return .user(try VercelContracts6.V1.Env.Reply.List.Data.LastEditedByPrincipal.User.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("app") { return .app(try VercelContracts6.V1.Env.Reply.List.Data.LastEditedByPrincipal.App.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .user(let value): try VercelContracts6.V1.Env.Reply.List.Data.LastEditedByPrincipal.User.coder.json(value)
                case .app(let value): try VercelContracts6.V1.Env.Reply.List.Data.LastEditedByPrincipal.App.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Env.Reply.List.Data.LastEditedByPrincipal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: VercelContracts6.V1.Env.Reply.List.Data.LastEditedByPrincipal.User.TypeValue
        public var username: String
        public var avatar: String?
        public var name: String?

        public init(id: String, username: String, avatar: String? = nil, name: String? = nil) {
            self.id = id
            self.username = username
            self.avatar = avatar
            self.name = name
            self.type = .user
        }

        private init(id: String, type: VercelContracts6.V1.Env.Reply.List.Data.LastEditedByPrincipal.User.TypeValue, username: String, avatar: String?, name: String?) {
            self.id = id
            self.type = type
            self.username = username
            self.avatar = avatar
            self.name = name
        }
    }
}

extension VercelContracts6.V1.Env.Reply.List.Data.LastEditedByPrincipal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct App: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public let type: VercelContracts6.V1.Env.Reply.List.Data.LastEditedByPrincipal.App.TypeValue
        public var avatar: String?

        public init(id: String, name: String, avatar: String? = nil) {
            self.id = id
            self.name = name
            self.avatar = avatar
            self.type = .app
        }

        private init(id: String, name: String, type: VercelContracts6.V1.Env.Reply.List.Data.LastEditedByPrincipal.App.TypeValue, avatar: String?) {
            self.id = id
            self.name = name
            self.type = type
            self.avatar = avatar
        }
    }
}

extension VercelContracts6.V1.Env.Reply.List.Data.SecurityIssues {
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

extension VercelContracts6.V1.Env.Reply.List.Data.Target {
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

extension VercelContracts6.V1.Env.Reply.List.Data.TypeValue {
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

extension VercelContracts6.V1.Env.Reply.List.Data {
    public enum LastEditedByPrincipal: Hashable, Sendable, JSON.Coded {
        indirect case user(VercelContracts6.V1.Env.Reply.List.Data.LastEditedByPrincipal.User)
        indirect case app(VercelContracts6.V1.Env.Reply.List.Data.LastEditedByPrincipal.App)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Env.Reply.List.Data {
    public enum SecurityIssues: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case flagsSecretNeedsSplit
        case readableSecret
        case other(String)
    }
}

extension VercelContracts6.V1.Env.Reply.List.Data {
    public enum Target: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts6.V1.Env.Reply.List.Data {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case encrypted
        case plain
        case sensitive
        case system
        case other(String)
    }
}

extension VercelContracts6.V1.Env.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var decrypted: Bool
        public var id: String
        public var key: String
        @Named("securityIssues")
        public var securityIssues: [VercelContracts6.V1.Env.Reply.List.Data.SecurityIssues]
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
        public var lastEditedByPrincipal: VercelContracts6.V1.Env.Reply.List.Data.LastEditedByPrincipal?
        @Named("ownerId")
        public var ownerId: String?
        @Named("projectId")
        public var projectId: [String]?
        public var target: [VercelContracts6.V1.Env.Reply.List.Data.Target]?
        public var type: VercelContracts6.V1.Env.Reply.List.Data.TypeValue?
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
            securityIssues: [VercelContracts6.V1.Env.Reply.List.Data.SecurityIssues],
            applyToAllCustomEnvironments: Bool? = nil,
            comment: String? = nil,
            createdAt: Double? = nil,
            createdBy: String? = nil,
            customEnvironmentIds: [String]? = nil,
            deletedAt: Double? = nil,
            deletedBy: String? = nil,
            lastEditedByDisplayName: String? = nil,
            lastEditedByPrincipal: VercelContracts6.V1.Env.Reply.List.Data.LastEditedByPrincipal? = nil,
            ownerId: String? = nil,
            projectId: [String]? = nil,
            target: [VercelContracts6.V1.Env.Reply.List.Data.Target]? = nil,
            type: VercelContracts6.V1.Env.Reply.List.Data.TypeValue? = nil,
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

extension VercelContracts6.V1.Env.Request.Create.TypeValue {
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

extension VercelContracts6.V1.Env.Request.Create.Target {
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

extension VercelContracts6.V1.Env.Request.Create {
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

extension VercelContracts6.V1.Env.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case encrypted
        case sensitive
        case other(String)
    }
}

extension VercelContracts6.V1.Env.Request.Create {
    public enum Target: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case production
        case preview
        case development
        case other(String)
    }
}

extension VercelContracts6.V1.Env.Reply.Create.Created.LastEditedByPrincipal.User.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts6.V1.Env.Reply.Create.Created.LastEditedByPrincipal.User {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension VercelContracts6.V1.Env.Reply.Create.Created.LastEditedByPrincipal.App.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts6.V1.Env.Reply.Create.Created.LastEditedByPrincipal.App {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case app
    }
}

extension VercelContracts6.V1.Env.Reply.Create.Created.LastEditedByPrincipal {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("user") { return .user(try VercelContracts6.V1.Env.Reply.Create.Created.LastEditedByPrincipal.User.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("app") { return .app(try VercelContracts6.V1.Env.Reply.Create.Created.LastEditedByPrincipal.App.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .user(let value): try VercelContracts6.V1.Env.Reply.Create.Created.LastEditedByPrincipal.User.coder.json(value)
                case .app(let value): try VercelContracts6.V1.Env.Reply.Create.Created.LastEditedByPrincipal.App.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Env.Reply.Create.Created.LastEditedByPrincipal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: VercelContracts6.V1.Env.Reply.Create.Created.LastEditedByPrincipal.User.TypeValue
        public var username: String
        public var avatar: String?
        public var name: String?

        public init(id: String, username: String, avatar: String? = nil, name: String? = nil) {
            self.id = id
            self.username = username
            self.avatar = avatar
            self.name = name
            self.type = .user
        }

        private init(id: String, type: VercelContracts6.V1.Env.Reply.Create.Created.LastEditedByPrincipal.User.TypeValue, username: String, avatar: String?, name: String?) {
            self.id = id
            self.type = type
            self.username = username
            self.avatar = avatar
            self.name = name
        }
    }
}

extension VercelContracts6.V1.Env.Reply.Create.Created.LastEditedByPrincipal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct App: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public let type: VercelContracts6.V1.Env.Reply.Create.Created.LastEditedByPrincipal.App.TypeValue
        public var avatar: String?

        public init(id: String, name: String, avatar: String? = nil) {
            self.id = id
            self.name = name
            self.avatar = avatar
            self.type = .app
        }

        private init(id: String, name: String, type: VercelContracts6.V1.Env.Reply.Create.Created.LastEditedByPrincipal.App.TypeValue, avatar: String?) {
            self.id = id
            self.name = name
            self.type = type
            self.avatar = avatar
        }
    }
}

extension VercelContracts6.V1.Env.Reply.Create.Created.Target {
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

extension VercelContracts6.V1.Env.Reply.Create.Created.TypeValue {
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

extension VercelContracts6.V1.Env.Reply.Create.Created {
    public enum LastEditedByPrincipal: Hashable, Sendable, JSON.Coded {
        indirect case user(VercelContracts6.V1.Env.Reply.Create.Created.LastEditedByPrincipal.User)
        indirect case app(VercelContracts6.V1.Env.Reply.Create.Created.LastEditedByPrincipal.App)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Env.Reply.Create.Created {
    public enum Target: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts6.V1.Env.Reply.Create.Created {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case encrypted
        case plain
        case sensitive
        case system
        case other(String)
    }
}

extension VercelContracts6.V1.Env.Reply.Create.Failed.Error.Target.List {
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

extension VercelContracts6.V1.Env.Reply.Create.Failed.Error.Target.Choice {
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

extension VercelContracts6.V1.Env.Reply.Create.Failed.Error.Target {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("development"), .string("preview"), .string("production")].contains(json) {
                    return .choice(try VercelContracts6.V1.Env.Reply.Create.Failed.Error.Target.Choice.coder.parse(json: json))
                }
                if json.isArray { return .list(try JSON.Array(VercelContracts6.V1.Env.Reply.Create.Failed.Error.Target.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(VercelContracts6.V1.Env.Reply.Create.Failed.Error.Target.List.coder).json(value)
                case .choice(let value): try VercelContracts6.V1.Env.Reply.Create.Failed.Error.Target.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Env.Reply.Create.Failed.Error.Target {
    public enum List: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts6.V1.Env.Reply.Create.Failed.Error.Target {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts6.V1.Env.Reply.Create.Failed.Error.Value.List {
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

extension VercelContracts6.V1.Env.Reply.Create.Failed.Error.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(VercelContracts6.V1.Env.Reply.Create.Failed.Error.Value.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(VercelContracts6.V1.Env.Reply.Create.Failed.Error.Value.List.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Env.Reply.Create.Failed.Error.Value {
    public enum List: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts6.V1.Env.Reply.Create.Failed.Error {
    public enum Target: Hashable, Sendable, JSON.Coded {
        indirect case list([VercelContracts6.V1.Env.Reply.Create.Failed.Error.Target.List])
        indirect case choice(VercelContracts6.V1.Env.Reply.Create.Failed.Error.Target.Choice)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Env.Reply.Create.Failed.Error {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([VercelContracts6.V1.Env.Reply.Create.Failed.Error.Value.List])
        case other(JSON)
    }
}

extension VercelContracts6.V1.Env.Reply.Create.Failed {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Error: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var message: String
        public var action: String?
        @Named("envVarId")
        public var envVarId: String?
        @Named("envVarKey")
        public var envVarKey: String?
        @Named("gitBranch")
        public var gitBranch: String?
        public var key: String?
        public var link: String?
        public var project: String?
        public var target: VercelContracts6.V1.Env.Reply.Create.Failed.Error.Target?
        public var value: VercelContracts6.V1.Env.Reply.Create.Failed.Error.Value?

        public init(
            code: String,
            message: String,
            action: String? = nil,
            envVarId: String? = nil,
            envVarKey: String? = nil,
            gitBranch: String? = nil,
            key: String? = nil,
            link: String? = nil,
            project: String? = nil,
            target: VercelContracts6.V1.Env.Reply.Create.Failed.Error.Target? = nil,
            value: VercelContracts6.V1.Env.Reply.Create.Failed.Error.Value? = nil
        ) {
            self.code = code
            self.message = message
            self.action = action
            self.envVarId = envVarId
            self.envVarKey = envVarKey
            self.gitBranch = gitBranch
            self.key = key
            self.link = link
            self.project = project
            self.target = target
            self.value = value
        }
    }
}

extension VercelContracts6.V1.Env.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Created: Hashable, Sendable, JSON.Coded {
        @Named("applyToAllCustomEnvironments")
        public var applyToAllCustomEnvironments: Bool?
        public var comment: String?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("createdAt")
        public var createdAt: Double?
        @Named("createdBy")
        public var createdBy: String?
        @Named("customEnvironmentIds")
        public var customEnvironmentIds: [String]?
        public var decrypted: Bool?
        @Named("deletedAt")
        public var deletedAt: Double?
        @Named("deletedBy")
        public var deletedBy: String?
        public var id: String?
        public var key: String?
        @Named("lastEditedByDisplayName")
        public var lastEditedByDisplayName: String?
        @Named("lastEditedByPrincipal")
        public var lastEditedByPrincipal: VercelContracts6.V1.Env.Reply.Create.Created.LastEditedByPrincipal?
        @Named("ownerId")
        public var ownerId: String?
        @Named("projectId")
        public var projectId: [String]?
        public var target: [VercelContracts6.V1.Env.Reply.Create.Created.Target]?
        public var type: VercelContracts6.V1.Env.Reply.Create.Created.TypeValue?
        @Named("updatedAt")
        public var updatedAt: Double?
        @Named("updatedBy")
        public var updatedBy: String?
        public var value: String?

        public init(
            applyToAllCustomEnvironments: Bool? = nil,
            comment: String? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdAt: Double? = nil,
            createdBy: String? = nil,
            customEnvironmentIds: [String]? = nil,
            decrypted: Bool? = nil,
            deletedAt: Double? = nil,
            deletedBy: String? = nil,
            id: String? = nil,
            key: String? = nil,
            lastEditedByDisplayName: String? = nil,
            lastEditedByPrincipal: VercelContracts6.V1.Env.Reply.Create.Created.LastEditedByPrincipal? = nil,
            ownerId: String? = nil,
            projectId: [String]? = nil,
            target: [VercelContracts6.V1.Env.Reply.Create.Created.Target]? = nil,
            type: VercelContracts6.V1.Env.Reply.Create.Created.TypeValue? = nil,
            updatedAt: Double? = nil,
            updatedBy: String? = nil,
            value: String? = nil
        ) {
            self.applyToAllCustomEnvironments = applyToAllCustomEnvironments
            self.comment = comment
            self.created = created
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.customEnvironmentIds = customEnvironmentIds
            self.decrypted = decrypted
            self.deletedAt = deletedAt
            self.deletedBy = deletedBy
            self.id = id
            self.key = key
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

extension VercelContracts6.V1.Env.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Failed: Hashable, Sendable, JSON.Coded {
        public var error: VercelContracts6.V1.Env.Reply.Create.Failed.Error

        public init(error: VercelContracts6.V1.Env.Reply.Create.Failed.Error) {
            self.error = error
        }
    }
}

extension VercelContracts6.V1.Env.Request.Update.Updates.Target {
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

extension VercelContracts6.V1.Env.Request.Update.Updates.TypeValue {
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

extension VercelContracts6.V1.Env.Request.Update.Updates {
    public enum Target: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case production
        case preview
        case development
        case other(String)
    }
}

extension VercelContracts6.V1.Env.Request.Update.Updates {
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

extension VercelContracts6.V1.Env.Request.Update.Updates {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case encrypted
        case sensitive
        case other(String)
    }
}

extension VercelContracts6.V1.Env.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Updates: Hashable, Sendable, JSON.Coded {
        public var key: String?
        public var value: String?
        public var target: [VercelContracts6.V1.Env.Request.Update.Updates.Target]?
        @Named("projectId")
        public var projectId: [String]?
        @Named("projectIdUpdates")
        public var projectIdUpdates: VercelContracts6.V1.Env.Request.Update.Updates.ProjectIdUpdates?
        public var type: VercelContracts6.V1.Env.Request.Update.Updates.TypeValue?
        public var comment: String?

        public init(
            key: String? = nil,
            value: String? = nil,
            target: [VercelContracts6.V1.Env.Request.Update.Updates.Target]? = nil,
            projectId: [String]? = nil,
            projectIdUpdates: VercelContracts6.V1.Env.Request.Update.Updates.ProjectIdUpdates? = nil,
            type: VercelContracts6.V1.Env.Request.Update.Updates.TypeValue? = nil,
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

extension VercelContracts6.V1.Env.Reply.Update.Failed.Error.Target.List {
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

extension VercelContracts6.V1.Env.Reply.Update.Failed.Error.Target.Choice {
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

extension VercelContracts6.V1.Env.Reply.Update.Failed.Error.Target {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("development"), .string("preview"), .string("production")].contains(json) {
                    return .choice(try VercelContracts6.V1.Env.Reply.Update.Failed.Error.Target.Choice.coder.parse(json: json))
                }
                if json.isArray { return .list(try JSON.Array(VercelContracts6.V1.Env.Reply.Update.Failed.Error.Target.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(VercelContracts6.V1.Env.Reply.Update.Failed.Error.Target.List.coder).json(value)
                case .choice(let value): try VercelContracts6.V1.Env.Reply.Update.Failed.Error.Target.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Env.Reply.Update.Failed.Error.Target {
    public enum List: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts6.V1.Env.Reply.Update.Failed.Error.Target {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts6.V1.Env.Reply.Update.Failed.Error.Value.List {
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

extension VercelContracts6.V1.Env.Reply.Update.Failed.Error.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(VercelContracts6.V1.Env.Reply.Update.Failed.Error.Value.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(VercelContracts6.V1.Env.Reply.Update.Failed.Error.Value.List.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Env.Reply.Update.Failed.Error.Value {
    public enum List: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts6.V1.Env.Reply.Update.Failed.Error {
    public enum Target: Hashable, Sendable, JSON.Coded {
        indirect case list([VercelContracts6.V1.Env.Reply.Update.Failed.Error.Target.List])
        indirect case choice(VercelContracts6.V1.Env.Reply.Update.Failed.Error.Target.Choice)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Env.Reply.Update.Failed.Error {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([VercelContracts6.V1.Env.Reply.Update.Failed.Error.Value.List])
        case other(JSON)
    }
}

extension VercelContracts6.V1.Env.Reply.Update.Failed {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Error: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var message: String
        public var action: String?
        @Named("envVarId")
        public var envVarId: String?
        @Named("envVarKey")
        public var envVarKey: String?
        @Named("gitBranch")
        public var gitBranch: String?
        public var key: String?
        public var link: String?
        public var project: String?
        public var target: VercelContracts6.V1.Env.Reply.Update.Failed.Error.Target?
        public var value: VercelContracts6.V1.Env.Reply.Update.Failed.Error.Value?

        public init(
            code: String,
            message: String,
            action: String? = nil,
            envVarId: String? = nil,
            envVarKey: String? = nil,
            gitBranch: String? = nil,
            key: String? = nil,
            link: String? = nil,
            project: String? = nil,
            target: VercelContracts6.V1.Env.Reply.Update.Failed.Error.Target? = nil,
            value: VercelContracts6.V1.Env.Reply.Update.Failed.Error.Value? = nil
        ) {
            self.code = code
            self.message = message
            self.action = action
            self.envVarId = envVarId
            self.envVarKey = envVarKey
            self.gitBranch = gitBranch
            self.key = key
            self.link = link
            self.project = project
            self.target = target
            self.value = value
        }
    }
}

extension VercelContracts6.V1.Env.Reply.Update.Updated.LastEditedByPrincipal.User.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts6.V1.Env.Reply.Update.Updated.LastEditedByPrincipal.User {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension VercelContracts6.V1.Env.Reply.Update.Updated.LastEditedByPrincipal.App.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts6.V1.Env.Reply.Update.Updated.LastEditedByPrincipal.App {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case app
    }
}

extension VercelContracts6.V1.Env.Reply.Update.Updated.LastEditedByPrincipal {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("user") { return .user(try VercelContracts6.V1.Env.Reply.Update.Updated.LastEditedByPrincipal.User.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("app") { return .app(try VercelContracts6.V1.Env.Reply.Update.Updated.LastEditedByPrincipal.App.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .user(let value): try VercelContracts6.V1.Env.Reply.Update.Updated.LastEditedByPrincipal.User.coder.json(value)
                case .app(let value): try VercelContracts6.V1.Env.Reply.Update.Updated.LastEditedByPrincipal.App.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Env.Reply.Update.Updated.LastEditedByPrincipal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: VercelContracts6.V1.Env.Reply.Update.Updated.LastEditedByPrincipal.User.TypeValue
        public var username: String
        public var avatar: String?
        public var name: String?

        public init(id: String, username: String, avatar: String? = nil, name: String? = nil) {
            self.id = id
            self.username = username
            self.avatar = avatar
            self.name = name
            self.type = .user
        }

        private init(id: String, type: VercelContracts6.V1.Env.Reply.Update.Updated.LastEditedByPrincipal.User.TypeValue, username: String, avatar: String?, name: String?) {
            self.id = id
            self.type = type
            self.username = username
            self.avatar = avatar
            self.name = name
        }
    }
}

extension VercelContracts6.V1.Env.Reply.Update.Updated.LastEditedByPrincipal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct App: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public let type: VercelContracts6.V1.Env.Reply.Update.Updated.LastEditedByPrincipal.App.TypeValue
        public var avatar: String?

        public init(id: String, name: String, avatar: String? = nil) {
            self.id = id
            self.name = name
            self.avatar = avatar
            self.type = .app
        }

        private init(id: String, name: String, type: VercelContracts6.V1.Env.Reply.Update.Updated.LastEditedByPrincipal.App.TypeValue, avatar: String?) {
            self.id = id
            self.name = name
            self.type = type
            self.avatar = avatar
        }
    }
}

extension VercelContracts6.V1.Env.Reply.Update.Updated.Target {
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

extension VercelContracts6.V1.Env.Reply.Update.Updated.TypeValue {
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

extension VercelContracts6.V1.Env.Reply.Update.Updated {
    public enum LastEditedByPrincipal: Hashable, Sendable, JSON.Coded {
        indirect case user(VercelContracts6.V1.Env.Reply.Update.Updated.LastEditedByPrincipal.User)
        indirect case app(VercelContracts6.V1.Env.Reply.Update.Updated.LastEditedByPrincipal.App)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Env.Reply.Update.Updated {
    public enum Target: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts6.V1.Env.Reply.Update.Updated {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case encrypted
        case plain
        case sensitive
        case system
        case other(String)
    }
}

extension VercelContracts6.V1.Env.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Failed: Hashable, Sendable, JSON.Coded {
        public var error: VercelContracts6.V1.Env.Reply.Update.Failed.Error

        public init(error: VercelContracts6.V1.Env.Reply.Update.Failed.Error) {
            self.error = error
        }
    }
}

extension VercelContracts6.V1.Env.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Updated: Hashable, Sendable, JSON.Coded {
        @Named("applyToAllCustomEnvironments")
        public var applyToAllCustomEnvironments: Bool?
        public var comment: String?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("createdAt")
        public var createdAt: Double?
        @Named("createdBy")
        public var createdBy: String?
        @Named("customEnvironmentIds")
        public var customEnvironmentIds: [String]?
        public var decrypted: Bool?
        @Named("deletedAt")
        public var deletedAt: Double?
        @Named("deletedBy")
        public var deletedBy: String?
        public var id: String?
        public var key: String?
        @Named("lastEditedByDisplayName")
        public var lastEditedByDisplayName: String?
        @Named("lastEditedByPrincipal")
        public var lastEditedByPrincipal: VercelContracts6.V1.Env.Reply.Update.Updated.LastEditedByPrincipal?
        @Named("ownerId")
        public var ownerId: String?
        @Named("projectId")
        public var projectId: [String]?
        public var target: [VercelContracts6.V1.Env.Reply.Update.Updated.Target]?
        public var type: VercelContracts6.V1.Env.Reply.Update.Updated.TypeValue?
        @Named("updatedAt")
        public var updatedAt: Double?
        @Named("updatedBy")
        public var updatedBy: String?
        public var value: String?

        public init(
            applyToAllCustomEnvironments: Bool? = nil,
            comment: String? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdAt: Double? = nil,
            createdBy: String? = nil,
            customEnvironmentIds: [String]? = nil,
            decrypted: Bool? = nil,
            deletedAt: Double? = nil,
            deletedBy: String? = nil,
            id: String? = nil,
            key: String? = nil,
            lastEditedByDisplayName: String? = nil,
            lastEditedByPrincipal: VercelContracts6.V1.Env.Reply.Update.Updated.LastEditedByPrincipal? = nil,
            ownerId: String? = nil,
            projectId: [String]? = nil,
            target: [VercelContracts6.V1.Env.Reply.Update.Updated.Target]? = nil,
            type: VercelContracts6.V1.Env.Reply.Update.Updated.TypeValue? = nil,
            updatedAt: Double? = nil,
            updatedBy: String? = nil,
            value: String? = nil
        ) {
            self.applyToAllCustomEnvironments = applyToAllCustomEnvironments
            self.comment = comment
            self.created = created
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.customEnvironmentIds = customEnvironmentIds
            self.decrypted = decrypted
            self.deletedAt = deletedAt
            self.deletedBy = deletedBy
            self.id = id
            self.key = key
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

extension VercelContracts6.V1.Env.Reply.Delete.Failed.Error.Target.List {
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

extension VercelContracts6.V1.Env.Reply.Delete.Failed.Error.Target.Choice {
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

extension VercelContracts6.V1.Env.Reply.Delete.Failed.Error.Target {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("development"), .string("preview"), .string("production")].contains(json) {
                    return .choice(try VercelContracts6.V1.Env.Reply.Delete.Failed.Error.Target.Choice.coder.parse(json: json))
                }
                if json.isArray { return .list(try JSON.Array(VercelContracts6.V1.Env.Reply.Delete.Failed.Error.Target.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(VercelContracts6.V1.Env.Reply.Delete.Failed.Error.Target.List.coder).json(value)
                case .choice(let value): try VercelContracts6.V1.Env.Reply.Delete.Failed.Error.Target.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Env.Reply.Delete.Failed.Error.Target {
    public enum List: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts6.V1.Env.Reply.Delete.Failed.Error.Target {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts6.V1.Env.Reply.Delete.Failed.Error.Value.List {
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

extension VercelContracts6.V1.Env.Reply.Delete.Failed.Error.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(VercelContracts6.V1.Env.Reply.Delete.Failed.Error.Value.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(VercelContracts6.V1.Env.Reply.Delete.Failed.Error.Value.List.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Env.Reply.Delete.Failed.Error.Value {
    public enum List: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts6.V1.Env.Reply.Delete.Failed.Error {
    public enum Target: Hashable, Sendable, JSON.Coded {
        indirect case list([VercelContracts6.V1.Env.Reply.Delete.Failed.Error.Target.List])
        indirect case choice(VercelContracts6.V1.Env.Reply.Delete.Failed.Error.Target.Choice)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Env.Reply.Delete.Failed.Error {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([VercelContracts6.V1.Env.Reply.Delete.Failed.Error.Value.List])
        case other(JSON)
    }
}

extension VercelContracts6.V1.Env.Reply.Delete.Failed {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Error: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var message: String
        public var action: String?
        @Named("envVarId")
        public var envVarId: String?
        @Named("envVarKey")
        public var envVarKey: String?
        @Named("gitBranch")
        public var gitBranch: String?
        public var key: String?
        public var link: String?
        public var project: String?
        public var target: VercelContracts6.V1.Env.Reply.Delete.Failed.Error.Target?
        public var value: VercelContracts6.V1.Env.Reply.Delete.Failed.Error.Value?

        public init(
            code: String,
            message: String,
            action: String? = nil,
            envVarId: String? = nil,
            envVarKey: String? = nil,
            gitBranch: String? = nil,
            key: String? = nil,
            link: String? = nil,
            project: String? = nil,
            target: VercelContracts6.V1.Env.Reply.Delete.Failed.Error.Target? = nil,
            value: VercelContracts6.V1.Env.Reply.Delete.Failed.Error.Value? = nil
        ) {
            self.code = code
            self.message = message
            self.action = action
            self.envVarId = envVarId
            self.envVarKey = envVarKey
            self.gitBranch = gitBranch
            self.key = key
            self.link = link
            self.project = project
            self.target = target
            self.value = value
        }
    }
}

extension VercelContracts6.V1.Env.Reply.Delete {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Failed: Hashable, Sendable, JSON.Coded {
        public var error: VercelContracts6.V1.Env.Reply.Delete.Failed.Error

        public init(error: VercelContracts6.V1.Env.Reply.Delete.Failed.Error) {
            self.error = error
        }
    }
}

extension VercelContracts6.V1.Env.Reply.Get.LastEditedByPrincipal.User.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts6.V1.Env.Reply.Get.LastEditedByPrincipal.User {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension VercelContracts6.V1.Env.Reply.Get.LastEditedByPrincipal.App.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts6.V1.Env.Reply.Get.LastEditedByPrincipal.App {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case app
    }
}

extension VercelContracts6.V1.Env.Reply.Get.LastEditedByPrincipal {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("user") { return .user(try VercelContracts6.V1.Env.Reply.Get.LastEditedByPrincipal.User.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("app") { return .app(try VercelContracts6.V1.Env.Reply.Get.LastEditedByPrincipal.App.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .user(let value): try VercelContracts6.V1.Env.Reply.Get.LastEditedByPrincipal.User.coder.json(value)
                case .app(let value): try VercelContracts6.V1.Env.Reply.Get.LastEditedByPrincipal.App.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Env.Reply.Get.LastEditedByPrincipal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: VercelContracts6.V1.Env.Reply.Get.LastEditedByPrincipal.User.TypeValue
        public var username: String
        public var avatar: String?
        public var name: String?

        public init(id: String, username: String, avatar: String? = nil, name: String? = nil) {
            self.id = id
            self.username = username
            self.avatar = avatar
            self.name = name
            self.type = .user
        }

        private init(id: String, type: VercelContracts6.V1.Env.Reply.Get.LastEditedByPrincipal.User.TypeValue, username: String, avatar: String?, name: String?) {
            self.id = id
            self.type = type
            self.username = username
            self.avatar = avatar
            self.name = name
        }
    }
}

extension VercelContracts6.V1.Env.Reply.Get.LastEditedByPrincipal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct App: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public let type: VercelContracts6.V1.Env.Reply.Get.LastEditedByPrincipal.App.TypeValue
        public var avatar: String?

        public init(id: String, name: String, avatar: String? = nil) {
            self.id = id
            self.name = name
            self.avatar = avatar
            self.type = .app
        }

        private init(id: String, name: String, type: VercelContracts6.V1.Env.Reply.Get.LastEditedByPrincipal.App.TypeValue, avatar: String?) {
            self.id = id
            self.name = name
            self.type = type
            self.avatar = avatar
        }
    }
}

extension VercelContracts6.V1.Env.Reply.Get.Target {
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

extension VercelContracts6.V1.Env.Reply.Get.TypeValue {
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

extension VercelContracts6.V1.Env.Reply.Get {
    public enum LastEditedByPrincipal: Hashable, Sendable, JSON.Coded {
        indirect case user(VercelContracts6.V1.Env.Reply.Get.LastEditedByPrincipal.User)
        indirect case app(VercelContracts6.V1.Env.Reply.Get.LastEditedByPrincipal.App)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Env.Reply.Get {
    public enum Target: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts6.V1.Env.Reply.Get {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case encrypted
        case plain
        case sensitive
        case system
        case other(String)
    }
}
