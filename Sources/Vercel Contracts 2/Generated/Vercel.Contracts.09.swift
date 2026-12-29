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

extension VercelContracts2.V1.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Env: Env.Interface, Sendable {
        public protocol Interface {
            func get(idOrName: String, id: String, _ query: VercelContracts2.V1.Projects.Env.Request.GetQuery) async throws(Vercel.Failure) -> VercelContracts2.V1.Projects.Env.Reply.Get
            func delete(
                idOrName: String,
                _ query: VercelContracts2.V1.Projects.Env.Request.DeleteQuery,
                _ request: VercelContracts2.V1.Projects.Env.Request.Delete
            ) async throws(Vercel.Failure) -> VercelContracts2.V1.Projects.Env.Reply.Delete
        }
    }
}

extension VercelContracts2.V1.Projects.Env: HTTP.Interface {}

extension VercelContracts2.V1.Projects.Env.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.idOrName
        "env"
        \.id
        HTTP.Query.form(VercelContracts2.V1.Projects.Env.Request.GetQuery.self)
    }
}

extension VercelContracts2.V1.Projects.Env.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.idOrName
        "env"
        HTTP.Query.form(VercelContracts2.V1.Projects.Env.Request.DeleteQuery.self)
        HTTP.Body.json(VercelContracts2.V1.Projects.Env.Request.Delete.self)
    }
}

extension VercelContracts2.V1.Projects.Env {
    public enum Request {}
}

extension VercelContracts2.V1.Projects.Env.Request {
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

extension VercelContracts2.V1.Projects.Env.Request {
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

extension VercelContracts2.V1.Projects.Env.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var ids: [String]

        public init(ids: [String]) {
            self.ids = ids
        }
    }
}

extension VercelContracts2.V1.Projects.Env {
    public enum Reply {}
}

extension VercelContracts2.V1.Projects.Env.Reply {
    public enum Get: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts2.V1.Projects.Env.Reply.Get.Object)
        indirect case object2(VercelContracts2.V1.Projects.Env.Reply.Get.Object2)
        indirect case internalContentHint(VercelContracts2.V1.Projects.Env.Reply.Get.InternalContentHint)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Env.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var deleted: Double
        public var ids: [String]

        public init(deleted: Double, ids: [String]) {
            self.deleted = deleted
            self.ids = ids
        }
    }
}

extension VercelContracts2.V1.Projects.Env.Reply.Get.Object.Target.List {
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

extension VercelContracts2.V1.Projects.Env.Reply.Get.Object.Target.Choice {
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

extension VercelContracts2.V1.Projects.Env.Reply.Get.Object.Target {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("development"), .string("preview"), .string("production")].contains(json) {
                    return .choice(try VercelContracts2.V1.Projects.Env.Reply.Get.Object.Target.Choice.coder.parse(json: json))
                }
                if json.isArray { return .list(try JSON.Array(VercelContracts2.V1.Projects.Env.Reply.Get.Object.Target.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(VercelContracts2.V1.Projects.Env.Reply.Get.Object.Target.List.coder).json(value)
                case .choice(let value): try VercelContracts2.V1.Projects.Env.Reply.Get.Object.Target.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Env.Reply.Get.Object.Target {
    public enum List: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Env.Reply.Get.Object.Target {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Env.Reply.Get.Object.TypeValue {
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

extension VercelContracts2.V1.Projects.Env.Reply.Get.Object.Visibility {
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

extension VercelContracts2.V1.Projects.Env.Reply.Get.Object {
    public enum Target: Hashable, Sendable, JSON.Coded {
        indirect case list([VercelContracts2.V1.Projects.Env.Reply.Get.Object.Target.List])
        indirect case choice(VercelContracts2.V1.Projects.Env.Reply.Get.Object.Target.Choice)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Env.Reply.Get.Object {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case encrypted
        case plain
        case secret
        case sensitive
        case system
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Env.Reply.Get.Object {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case config
        case secret
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Env.Reply.Get.Object2.Target.List {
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

extension VercelContracts2.V1.Projects.Env.Reply.Get.Object2.Target.Choice {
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

extension VercelContracts2.V1.Projects.Env.Reply.Get.Object2.Target {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("development"), .string("preview"), .string("production")].contains(json) {
                    return .choice(try VercelContracts2.V1.Projects.Env.Reply.Get.Object2.Target.Choice.coder.parse(json: json))
                }
                if json.isArray { return .list(try JSON.Array(VercelContracts2.V1.Projects.Env.Reply.Get.Object2.Target.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(VercelContracts2.V1.Projects.Env.Reply.Get.Object2.Target.List.coder).json(value)
                case .choice(let value): try VercelContracts2.V1.Projects.Env.Reply.Get.Object2.Target.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Env.Reply.Get.Object2.Target {
    public enum List: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Env.Reply.Get.Object2.Target {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Env.Reply.Get.Object2.TypeValue {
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

extension VercelContracts2.V1.Projects.Env.Reply.Get.Object2.Visibility {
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

extension VercelContracts2.V1.Projects.Env.Reply.Get.Object2 {
    public enum Target: Hashable, Sendable, JSON.Coded {
        indirect case list([VercelContracts2.V1.Projects.Env.Reply.Get.Object2.Target.List])
        indirect case choice(VercelContracts2.V1.Projects.Env.Reply.Get.Object2.Target.Choice)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Env.Reply.Get.Object2 {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case encrypted
        case plain
        case secret
        case sensitive
        case system
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Env.Reply.Get.Object2 {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case config
        case secret
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Env.Reply.Get.InternalContentHint.Target.List {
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

extension VercelContracts2.V1.Projects.Env.Reply.Get.InternalContentHint.Target.Choice {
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

extension VercelContracts2.V1.Projects.Env.Reply.Get.InternalContentHint.Target {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("development"), .string("preview"), .string("production")].contains(json) {
                    return .choice(try VercelContracts2.V1.Projects.Env.Reply.Get.InternalContentHint.Target.Choice.coder.parse(json: json))
                }
                if json.isArray { return .list(try JSON.Array(VercelContracts2.V1.Projects.Env.Reply.Get.InternalContentHint.Target.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(VercelContracts2.V1.Projects.Env.Reply.Get.InternalContentHint.Target.List.coder).json(value)
                case .choice(let value): try VercelContracts2.V1.Projects.Env.Reply.Get.InternalContentHint.Target.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Env.Reply.Get.InternalContentHint.Target {
    public enum List: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Env.Reply.Get.InternalContentHint.Target {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Env.Reply.Get.InternalContentHint.TypeValue {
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

extension VercelContracts2.V1.Projects.Env.Reply.Get.InternalContentHint.Visibility {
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

extension VercelContracts2.V1.Projects.Env.Reply.Get.InternalContentHint {
    public enum Target: Hashable, Sendable, JSON.Coded {
        indirect case list([VercelContracts2.V1.Projects.Env.Reply.Get.InternalContentHint.Target.List])
        indirect case choice(VercelContracts2.V1.Projects.Env.Reply.Get.InternalContentHint.Target.Choice)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Env.Reply.Get.InternalContentHint {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case encrypted
        case plain
        case secret
        case sensitive
        case system
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Env.Reply.Get.InternalContentHint {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case config
        case secret
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Env.Reply.Get {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["decrypted", "key", "type", "value"]) { return .object2(try VercelContracts2.V1.Projects.Env.Reply.Get.Object2.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["decrypted", "key", "type"]) { return .object(try VercelContracts2.V1.Projects.Env.Reply.Get.Object.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["key", "type", "value"]) {
                    return .internalContentHint(try VercelContracts2.V1.Projects.Env.Reply.Get.InternalContentHint.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts2.V1.Projects.Env.Reply.Get.Object.coder.json(value)
                case .object2(let value): try VercelContracts2.V1.Projects.Env.Reply.Get.Object2.coder.json(value)
                case .internalContentHint(let value): try VercelContracts2.V1.Projects.Env.Reply.Get.InternalContentHint.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Env.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var decrypted: Bool
        public var key: String
        public var type: VercelContracts2.V1.Projects.Env.Reply.Get.Object.TypeValue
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
        @Named("edgeConfigId")
        public var edgeConfigId: String?
        @Named("edgeConfigTokenId")
        public var edgeConfigTokenId: String?
        @Named("gitBranch")
        public var gitBranch: String?
        public var id: String?
        @Named("sunsetSecretId")
        public var sunsetSecretId: String?
        public var target: VercelContracts2.V1.Projects.Env.Reply.Get.Object.Target?
        @Named("updatedAt")
        public var updatedAt: Double?
        @Named("updatedBy")
        public var updatedBy: String?
        public var visibility: VercelContracts2.V1.Projects.Env.Reply.Get.Object.Visibility?

        public init(
            decrypted: Bool,
            key: String,
            type: VercelContracts2.V1.Projects.Env.Reply.Get.Object.TypeValue,
            comment: String? = nil,
            configurationId: String? = nil,
            contentHint: Vercel.ContentHint? = nil,
            createdAt: Double? = nil,
            createdBy: String? = nil,
            customEnvironmentIds: [String]? = nil,
            edgeConfigId: String? = nil,
            edgeConfigTokenId: String? = nil,
            gitBranch: String? = nil,
            id: String? = nil,
            sunsetSecretId: String? = nil,
            target: VercelContracts2.V1.Projects.Env.Reply.Get.Object.Target? = nil,
            updatedAt: Double? = nil,
            updatedBy: String? = nil,
            visibility: VercelContracts2.V1.Projects.Env.Reply.Get.Object.Visibility? = nil
        ) {
            self.decrypted = decrypted
            self.key = key
            self.type = type
            self.comment = comment
            self.configurationId = configurationId
            self.contentHint = contentHint
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.customEnvironmentIds = customEnvironmentIds
            self.edgeConfigId = edgeConfigId
            self.edgeConfigTokenId = edgeConfigTokenId
            self.gitBranch = gitBranch
            self.id = id
            self.sunsetSecretId = sunsetSecretId
            self.target = target
            self.updatedAt = updatedAt
            self.updatedBy = updatedBy
            self.visibility = visibility
        }
    }
}

extension VercelContracts2.V1.Projects.Env.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object2: Hashable, Sendable, JSON.Coded {
        public var decrypted: Bool
        public var key: String
        public var type: VercelContracts2.V1.Projects.Env.Reply.Get.Object2.TypeValue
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
        @Named("edgeConfigId")
        public var edgeConfigId: String?
        @Named("edgeConfigTokenId")
        public var edgeConfigTokenId: String?
        @Named("gitBranch")
        public var gitBranch: String?
        public var id: String?
        @Named("sunsetSecretId")
        public var sunsetSecretId: String?
        public var target: VercelContracts2.V1.Projects.Env.Reply.Get.Object2.Target?
        @Named("updatedAt")
        public var updatedAt: Double?
        @Named("updatedBy")
        public var updatedBy: String?
        public var visibility: VercelContracts2.V1.Projects.Env.Reply.Get.Object2.Visibility?

        public init(
            decrypted: Bool,
            key: String,
            type: VercelContracts2.V1.Projects.Env.Reply.Get.Object2.TypeValue,
            value: String,
            comment: String? = nil,
            configurationId: String? = nil,
            contentHint: Vercel.ContentHint? = nil,
            createdAt: Double? = nil,
            createdBy: String? = nil,
            customEnvironmentIds: [String]? = nil,
            edgeConfigId: String? = nil,
            edgeConfigTokenId: String? = nil,
            gitBranch: String? = nil,
            id: String? = nil,
            sunsetSecretId: String? = nil,
            target: VercelContracts2.V1.Projects.Env.Reply.Get.Object2.Target? = nil,
            updatedAt: Double? = nil,
            updatedBy: String? = nil,
            visibility: VercelContracts2.V1.Projects.Env.Reply.Get.Object2.Visibility? = nil
        ) {
            self.decrypted = decrypted
            self.key = key
            self.type = type
            self.value = value
            self.comment = comment
            self.configurationId = configurationId
            self.contentHint = contentHint
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.customEnvironmentIds = customEnvironmentIds
            self.edgeConfigId = edgeConfigId
            self.edgeConfigTokenId = edgeConfigTokenId
            self.gitBranch = gitBranch
            self.id = id
            self.sunsetSecretId = sunsetSecretId
            self.target = target
            self.updatedAt = updatedAt
            self.updatedBy = updatedBy
            self.visibility = visibility
        }
    }
}

extension VercelContracts2.V1.Projects.Env.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InternalContentHint: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var type: VercelContracts2.V1.Projects.Env.Reply.Get.InternalContentHint.TypeValue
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
        public var target: VercelContracts2.V1.Projects.Env.Reply.Get.InternalContentHint.Target?
        @Named("updatedAt")
        public var updatedAt: Double?
        @Named("updatedBy")
        public var updatedBy: String?
        public var visibility: VercelContracts2.V1.Projects.Env.Reply.Get.InternalContentHint.Visibility?

        public init(
            key: String,
            type: VercelContracts2.V1.Projects.Env.Reply.Get.InternalContentHint.TypeValue,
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
            target: VercelContracts2.V1.Projects.Env.Reply.Get.InternalContentHint.Target? = nil,
            updatedAt: Double? = nil,
            updatedBy: String? = nil,
            visibility: VercelContracts2.V1.Projects.Env.Reply.Get.InternalContentHint.Visibility? = nil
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
        }
    }
}
