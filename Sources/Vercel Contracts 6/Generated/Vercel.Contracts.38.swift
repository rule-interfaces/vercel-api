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

extension VercelContracts6.V10.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Env: Env.Interface, Sendable {
        public protocol Interface {
            func get(idOrName: String, _ query: VercelContracts6.V10.Projects.Env.Request.GetQuery) async throws(Vercel.Failure) -> VercelContracts6.V10.Projects.Env.Reply.Get
            func create(
                idOrName: String,
                _ query: VercelContracts6.V10.Projects.Env.Request.CreateQuery,
                _ request: VercelContracts6.V10.Projects.Env.Request.CreateBody
            ) async throws(Vercel.Failure) -> VercelContracts6.V10.Projects.Env.Reply.Create
        }
    }
}

extension VercelContracts6.V10.Projects.Env: HTTP.Interface {}

extension VercelContracts6.V10.Projects.Env.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v10/projects"
        \.idOrName
        "env"
        HTTP.Query.form(VercelContracts6.V10.Projects.Env.Request.GetQuery.self)
    }
}

extension VercelContracts6.V10.Projects.Env.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v10/projects"
        \.idOrName
        "env"
        HTTP.Query.form(VercelContracts6.V10.Projects.Env.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts6.V10.Projects.Env.Request.CreateBody.self)
    }
}

extension VercelContracts6.V10.Projects.Env {
    public enum Request {}
}

extension VercelContracts6.V10.Projects.Env.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("gitBranch")
        public var gitBranch: String?
        public var decrypt: VercelContracts6.V10.Projects.Env.Request.GetQuery.Decrypt?
        public var source: String?
        @Named("customEnvironmentId")
        public var customEnvironmentId: String?
        @Named("customEnvironmentSlug")
        public var customEnvironmentSlug: String?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(
            gitBranch: String? = nil,
            decrypt: VercelContracts6.V10.Projects.Env.Request.GetQuery.Decrypt? = nil,
            source: String? = nil,
            customEnvironmentId: String? = nil,
            customEnvironmentSlug: String? = nil,
            teamId: String? = nil,
            slug: String? = nil
        ) {
            self.gitBranch = gitBranch
            self.decrypt = decrypt
            self.source = source
            self.customEnvironmentId = customEnvironmentId
            self.customEnvironmentSlug = customEnvironmentSlug
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts6.V10.Projects.Env.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var upsert: String?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(upsert: String? = nil, teamId: String? = nil, slug: String? = nil) {
            self.upsert = upsert
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts6.V10.Projects.Env.Request {
    public enum CreateBody: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts6.V10.Projects.Env.Request.CreateBody.Object)
        indirect case list([VercelContracts6.V10.Projects.Env.Request.CreateBody.List])
        case other(JSON)
    }
}

extension VercelContracts6.V10.Projects.Env {
    public enum Reply {}
}

extension VercelContracts6.V10.Projects.Env.Reply {
    public enum Get: Hashable, Sendable, JSON.Coded {
        indirect case list([Vercel.FilterProjectEnvsReply])
        indirect case pagination(VercelContracts6.V10.Projects.Env.Reply.Get.Pagination)
        indirect case hiddenProductionEnvCount(VercelContracts6.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount)
        case other(JSON)
    }
}

extension VercelContracts6.V10.Projects.Env.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var failed: [Vercel.Failed]
        public var created: VercelContracts6.V10.Projects.Env.Reply.Create.Created?

        public init(failed: [Vercel.Failed], created: VercelContracts6.V10.Projects.Env.Reply.Create.Created? = nil) {
            self.failed = failed
            self.created = created
        }
    }
}

extension VercelContracts6.V10.Projects.Env.Request.GetQuery.Decrypt {
    public var description: String { rawValue }
}

extension VercelContracts6.V10.Projects.Env.Request.GetQuery {
    public enum Decrypt: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension VercelContracts6.V10.Projects.Env.Reply.Get {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["envs", "pagination"]) { return .pagination(try VercelContracts6.V10.Projects.Env.Reply.Get.Pagination.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["envs", "hiddenProductionEnvCount"]) {
                    return .hiddenProductionEnvCount(try VercelContracts6.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.coder.parse(json: json))
                }
                if json.isArray { return .list(try JSON.Array(Vercel.FilterProjectEnvsReply.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(Vercel.FilterProjectEnvsReply.coder).json(value)
                case .pagination(let value): try VercelContracts6.V10.Projects.Env.Reply.Get.Pagination.coder.json(value)
                case .hiddenProductionEnvCount(let value): try VercelContracts6.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V10.Projects.Env.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pagination: Hashable, Sendable, JSON.Coded {
        public var envs: [Vercel.FilterProjectEnvsReply]
        public var pagination: Vercel.Pagination

        public init(envs: [Vercel.FilterProjectEnvsReply], pagination: Vercel.Pagination) {
            self.envs = envs
            self.pagination = pagination
        }
    }
}

extension VercelContracts6.V10.Projects.Env.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HiddenProductionEnvCount: Hashable, Sendable, JSON.Coded {
        public var envs: [Vercel.FilterProjectEnvsReply]
        @Named("hiddenProductionEnvCount")
        public var hiddenProductionEnvCount: Double

        public init(envs: [Vercel.FilterProjectEnvsReply], hiddenProductionEnvCount: Double) {
            self.envs = envs
            self.hiddenProductionEnvCount = hiddenProductionEnvCount
        }
    }
}

extension VercelContracts6.V10.Projects.Env.Request.CreateBody.Object.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "system": .system
            case "encrypted": .encrypted
            case "plain": .plain
            case "sensitive": .sensitive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .system: "system"
        case .encrypted: "encrypted"
        case .plain: "plain"
        case .sensitive: "sensitive"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V10.Projects.Env.Request.CreateBody.Object.Target {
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

extension VercelContracts6.V10.Projects.Env.Request.CreateBody.Object {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case system
        case encrypted
        case plain
        case sensitive
        case other(String)
    }
}

extension VercelContracts6.V10.Projects.Env.Request.CreateBody.Object {
    public enum Target: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case production
        case preview
        case development
        case other(String)
    }
}

extension VercelContracts6.V10.Projects.Env.Request.CreateBody.List.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "system": .system
            case "encrypted": .encrypted
            case "plain": .plain
            case "sensitive": .sensitive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .system: "system"
        case .encrypted: "encrypted"
        case .plain: "plain"
        case .sensitive: "sensitive"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V10.Projects.Env.Request.CreateBody.List.Target {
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

extension VercelContracts6.V10.Projects.Env.Request.CreateBody.List {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case system
        case encrypted
        case plain
        case sensitive
        case other(String)
    }
}

extension VercelContracts6.V10.Projects.Env.Request.CreateBody.List {
    public enum Target: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case production
        case preview
        case development
        case other(String)
    }
}

extension VercelContracts6.V10.Projects.Env.Request.CreateBody {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["key", "value", "type"]) { return .object(try VercelContracts6.V10.Projects.Env.Request.CreateBody.Object.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(VercelContracts6.V10.Projects.Env.Request.CreateBody.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts6.V10.Projects.Env.Request.CreateBody.Object.coder.json(value)
                case .list(let value): try JSON.Array(VercelContracts6.V10.Projects.Env.Request.CreateBody.List.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V10.Projects.Env.Request.CreateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var value: String
        public var type: VercelContracts6.V10.Projects.Env.Request.CreateBody.Object.TypeValue
        public var target: [VercelContracts6.V10.Projects.Env.Request.CreateBody.Object.Target]?
        @Named("gitBranch")
        public var gitBranch: String?
        public var comment: String?
        @Named("customEnvironmentIds")
        public var customEnvironmentIds: [String]?

        public init(
            key: String,
            value: String,
            type: VercelContracts6.V10.Projects.Env.Request.CreateBody.Object.TypeValue,
            target: [VercelContracts6.V10.Projects.Env.Request.CreateBody.Object.Target]? = nil,
            gitBranch: String? = nil,
            comment: String? = nil,
            customEnvironmentIds: [String]? = nil
        ) {
            self.key = key
            self.value = value
            self.type = type
            self.target = target
            self.gitBranch = gitBranch
            self.comment = comment
            self.customEnvironmentIds = customEnvironmentIds
        }
    }
}

extension VercelContracts6.V10.Projects.Env.Request.CreateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var value: String
        public var type: VercelContracts6.V10.Projects.Env.Request.CreateBody.List.TypeValue
        public var target: [VercelContracts6.V10.Projects.Env.Request.CreateBody.List.Target]?
        @Named("gitBranch")
        public var gitBranch: String?
        public var comment: String?
        @Named("customEnvironmentIds")
        public var customEnvironmentIds: [String]?

        public init(
            key: String,
            value: String,
            type: VercelContracts6.V10.Projects.Env.Request.CreateBody.List.TypeValue,
            target: [VercelContracts6.V10.Projects.Env.Request.CreateBody.List.Target]? = nil,
            gitBranch: String? = nil,
            comment: String? = nil,
            customEnvironmentIds: [String]? = nil
        ) {
            self.key = key
            self.value = value
            self.type = type
            self.target = target
            self.gitBranch = gitBranch
            self.comment = comment
            self.customEnvironmentIds = customEnvironmentIds
        }
    }
}

extension VercelContracts6.V10.Projects.Env.Reply.Create.Created.Object.Target.List {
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

extension VercelContracts6.V10.Projects.Env.Reply.Create.Created.Object.Target.Choice {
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

extension VercelContracts6.V10.Projects.Env.Reply.Create.Created.Object.Target {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("development"), .string("preview"), .string("production")].contains(json) {
                    return .choice(try VercelContracts6.V10.Projects.Env.Reply.Create.Created.Object.Target.Choice.coder.parse(json: json))
                }
                if json.isArray { return .list(try JSON.Array(VercelContracts6.V10.Projects.Env.Reply.Create.Created.Object.Target.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(VercelContracts6.V10.Projects.Env.Reply.Create.Created.Object.Target.List.coder).json(value)
                case .choice(let value): try VercelContracts6.V10.Projects.Env.Reply.Create.Created.Object.Target.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V10.Projects.Env.Reply.Create.Created.Object.Target {
    public enum List: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts6.V10.Projects.Env.Reply.Create.Created.Object.Target {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts6.V10.Projects.Env.Reply.Create.Created.Object.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "encrypted": .encrypted
            case "plain": .plain
            case "secret": .secret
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
        case .secret: "secret"
        case .sensitive: "sensitive"
        case .system: "system"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V10.Projects.Env.Reply.Create.Created.Object.Visibility {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "config": .config
            case "secret": .secret
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .config: "config"
        case .secret: "secret"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V10.Projects.Env.Reply.Create.Created.Object {
    public enum Target: Hashable, Sendable, JSON.Coded {
        indirect case list([VercelContracts6.V10.Projects.Env.Reply.Create.Created.Object.Target.List])
        indirect case choice(VercelContracts6.V10.Projects.Env.Reply.Create.Created.Object.Target.Choice)
        case other(JSON)
    }
}

extension VercelContracts6.V10.Projects.Env.Reply.Create.Created.Object {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case encrypted
        case plain
        case secret
        case sensitive
        case system
        case other(String)
    }
}

extension VercelContracts6.V10.Projects.Env.Reply.Create.Created.Object {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case config
        case secret
        case other(String)
    }
}

extension VercelContracts6.V10.Projects.Env.Reply.Create.Created.List.Target.List {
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

extension VercelContracts6.V10.Projects.Env.Reply.Create.Created.List.Target.Choice {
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

extension VercelContracts6.V10.Projects.Env.Reply.Create.Created.List.Target {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("development"), .string("preview"), .string("production")].contains(json) {
                    return .choice(try VercelContracts6.V10.Projects.Env.Reply.Create.Created.List.Target.Choice.coder.parse(json: json))
                }
                if json.isArray { return .list(try JSON.Array(VercelContracts6.V10.Projects.Env.Reply.Create.Created.List.Target.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(VercelContracts6.V10.Projects.Env.Reply.Create.Created.List.Target.List.coder).json(value)
                case .choice(let value): try VercelContracts6.V10.Projects.Env.Reply.Create.Created.List.Target.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V10.Projects.Env.Reply.Create.Created.List.Target {
    public enum List: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts6.V10.Projects.Env.Reply.Create.Created.List.Target {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts6.V10.Projects.Env.Reply.Create.Created.List.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "encrypted": .encrypted
            case "plain": .plain
            case "secret": .secret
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
        case .secret: "secret"
        case .sensitive: "sensitive"
        case .system: "system"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V10.Projects.Env.Reply.Create.Created.List.Visibility {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "config": .config
            case "secret": .secret
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .config: "config"
        case .secret: "secret"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V10.Projects.Env.Reply.Create.Created.List {
    public enum Target: Hashable, Sendable, JSON.Coded {
        indirect case list([VercelContracts6.V10.Projects.Env.Reply.Create.Created.List.Target.List])
        indirect case choice(VercelContracts6.V10.Projects.Env.Reply.Create.Created.List.Target.Choice)
        case other(JSON)
    }
}

extension VercelContracts6.V10.Projects.Env.Reply.Create.Created.List {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case encrypted
        case plain
        case secret
        case sensitive
        case system
        case other(String)
    }
}

extension VercelContracts6.V10.Projects.Env.Reply.Create.Created.List {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case config
        case secret
        case other(String)
    }
}

extension VercelContracts6.V10.Projects.Env.Reply.Create.Created {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["key", "type", "value"]) { return .object(try VercelContracts6.V10.Projects.Env.Reply.Create.Created.Object.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(VercelContracts6.V10.Projects.Env.Reply.Create.Created.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts6.V10.Projects.Env.Reply.Create.Created.Object.coder.json(value)
                case .list(let value): try JSON.Array(VercelContracts6.V10.Projects.Env.Reply.Create.Created.List.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V10.Projects.Env.Reply.Create.Created {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var type: VercelContracts6.V10.Projects.Env.Reply.Create.Created.Object.TypeValue
        public var value: String
        public var comment: String?
        @Named("configurationId")
        public var configurationId: String?
        @Named("contentHint")
        public var contentHint: Vercel.ContentHint?
        @Named("createdAt")
        public var createdAt: Double?
        @Named("createdBy")
        public var createdBy: String?
        @Named("customEnvironmentIds")
        public var customEnvironmentIds: [String]?
        public var decrypted: Bool?
        @Named("edgeConfigId")
        public var edgeConfigId: String?
        @Named("edgeConfigTokenId")
        public var edgeConfigTokenId: String?
        @Named("gitBranch")
        public var gitBranch: String?
        public var id: String?
        @Named("internalContentHint")
        public var internalContentHint: Vercel.InternalContentHint?
        @Named("legacyValue")
        public var legacyValue: String?
        @Named("sunsetSecretId")
        public var sunsetSecretId: String?
        public var target: VercelContracts6.V10.Projects.Env.Reply.Create.Created.Object.Target?
        @Named("updatedAt")
        public var updatedAt: Double?
        @Named("updatedBy")
        public var updatedBy: String?
        public var visibility: VercelContracts6.V10.Projects.Env.Reply.Create.Created.Object.Visibility?
        @Named("vsmValue")
        public var vsmValue: String?
        public var system: Bool?

        public init(
            key: String,
            type: VercelContracts6.V10.Projects.Env.Reply.Create.Created.Object.TypeValue,
            value: String,
            comment: String? = nil,
            configurationId: String? = nil,
            contentHint: Vercel.ContentHint? = nil,
            createdAt: Double? = nil,
            createdBy: String? = nil,
            customEnvironmentIds: [String]? = nil,
            decrypted: Bool? = nil,
            edgeConfigId: String? = nil,
            edgeConfigTokenId: String? = nil,
            gitBranch: String? = nil,
            id: String? = nil,
            internalContentHint: Vercel.InternalContentHint? = nil,
            legacyValue: String? = nil,
            sunsetSecretId: String? = nil,
            target: VercelContracts6.V10.Projects.Env.Reply.Create.Created.Object.Target? = nil,
            updatedAt: Double? = nil,
            updatedBy: String? = nil,
            visibility: VercelContracts6.V10.Projects.Env.Reply.Create.Created.Object.Visibility? = nil,
            vsmValue: String? = nil,
            system: Bool? = nil
        ) {
            self.key = key
            self.type = type
            self.value = value
            self.comment = comment
            self.configurationId = configurationId
            self.contentHint = contentHint
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.customEnvironmentIds = customEnvironmentIds
            self.decrypted = decrypted
            self.edgeConfigId = edgeConfigId
            self.edgeConfigTokenId = edgeConfigTokenId
            self.gitBranch = gitBranch
            self.id = id
            self.internalContentHint = internalContentHint
            self.legacyValue = legacyValue
            self.sunsetSecretId = sunsetSecretId
            self.target = target
            self.updatedAt = updatedAt
            self.updatedBy = updatedBy
            self.visibility = visibility
            self.vsmValue = vsmValue
            self.system = system
        }
    }
}

extension VercelContracts6.V10.Projects.Env.Reply.Create.Created {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var type: VercelContracts6.V10.Projects.Env.Reply.Create.Created.List.TypeValue
        public var value: String
        public var comment: String?
        @Named("configurationId")
        public var configurationId: String?
        @Named("contentHint")
        public var contentHint: Vercel.ContentHint?
        @Named("createdAt")
        public var createdAt: Double?
        @Named("createdBy")
        public var createdBy: String?
        @Named("customEnvironmentIds")
        public var customEnvironmentIds: [String]?
        public var decrypted: Bool?
        @Named("edgeConfigId")
        public var edgeConfigId: String?
        @Named("edgeConfigTokenId")
        public var edgeConfigTokenId: String?
        @Named("gitBranch")
        public var gitBranch: String?
        public var id: String?
        @Named("internalContentHint")
        public var internalContentHint: Vercel.InternalContentHint?
        @Named("legacyValue")
        public var legacyValue: String?
        @Named("sunsetSecretId")
        public var sunsetSecretId: String?
        public var target: VercelContracts6.V10.Projects.Env.Reply.Create.Created.List.Target?
        @Named("updatedAt")
        public var updatedAt: Double?
        @Named("updatedBy")
        public var updatedBy: String?
        public var visibility: VercelContracts6.V10.Projects.Env.Reply.Create.Created.List.Visibility?
        @Named("vsmValue")
        public var vsmValue: String?
        public var system: Bool?

        public init(
            key: String,
            type: VercelContracts6.V10.Projects.Env.Reply.Create.Created.List.TypeValue,
            value: String,
            comment: String? = nil,
            configurationId: String? = nil,
            contentHint: Vercel.ContentHint? = nil,
            createdAt: Double? = nil,
            createdBy: String? = nil,
            customEnvironmentIds: [String]? = nil,
            decrypted: Bool? = nil,
            edgeConfigId: String? = nil,
            edgeConfigTokenId: String? = nil,
            gitBranch: String? = nil,
            id: String? = nil,
            internalContentHint: Vercel.InternalContentHint? = nil,
            legacyValue: String? = nil,
            sunsetSecretId: String? = nil,
            target: VercelContracts6.V10.Projects.Env.Reply.Create.Created.List.Target? = nil,
            updatedAt: Double? = nil,
            updatedBy: String? = nil,
            visibility: VercelContracts6.V10.Projects.Env.Reply.Create.Created.List.Visibility? = nil,
            vsmValue: String? = nil,
            system: Bool? = nil
        ) {
            self.key = key
            self.type = type
            self.value = value
            self.comment = comment
            self.configurationId = configurationId
            self.contentHint = contentHint
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.customEnvironmentIds = customEnvironmentIds
            self.decrypted = decrypted
            self.edgeConfigId = edgeConfigId
            self.edgeConfigTokenId = edgeConfigTokenId
            self.gitBranch = gitBranch
            self.id = id
            self.internalContentHint = internalContentHint
            self.legacyValue = legacyValue
            self.sunsetSecretId = sunsetSecretId
            self.target = target
            self.updatedAt = updatedAt
            self.updatedBy = updatedBy
            self.visibility = visibility
            self.vsmValue = vsmValue
            self.system = system
        }
    }
}

extension VercelContracts6.V10.Projects.Env.Reply.Create {
    public enum Created: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts6.V10.Projects.Env.Reply.Create.Created.Object)
        indirect case list([VercelContracts6.V10.Projects.Env.Reply.Create.Created.List])
        case other(JSON)
    }
}
