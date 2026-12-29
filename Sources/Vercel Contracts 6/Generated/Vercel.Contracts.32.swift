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

extension VercelContracts6.V9.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Env: Env.Interface, Sendable {
        public protocol Interface {
            func update(
                idOrName: String,
                id: String,
                _ query: VercelContracts6.V9.Projects.Env.Request.UpdateQuery,
                _ request: VercelContracts6.V9.Projects.Env.Request.Update
            ) async throws(Vercel.Failure) -> VercelContracts6.V9.Projects.Env.Reply.Update?
            func delete(idOrName: String, id: String, _ query: VercelContracts6.V9.Projects.Env.Request.DeleteQuery) async throws(Vercel.Failure) -> VercelContracts6.V9.Projects.Env.Reply.Delete
        }
    }
}

extension VercelContracts6.V9.Projects.Env: HTTP.Interface {}

extension VercelContracts6.V9.Projects.Env.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v9/projects"
        \.idOrName
        "env"
        \.id
        HTTP.Query.form(VercelContracts6.V9.Projects.Env.Request.UpdateQuery.self)
        HTTP.Body.json(VercelContracts6.V9.Projects.Env.Request.Update.self)
    }
}

extension VercelContracts6.V9.Projects.Env.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v9/projects"
        \.idOrName
        "env"
        \.id
        HTTP.Query.form(VercelContracts6.V9.Projects.Env.Request.DeleteQuery.self)
    }
}

extension VercelContracts6.V9.Projects.Env {
    public enum Request {}
}

extension VercelContracts6.V9.Projects.Env.Request {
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

extension VercelContracts6.V9.Projects.Env.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var key: String?
        public var target: [VercelContracts6.V9.Projects.Env.Request.Update.Target]?
        @Named("gitBranch")
        public var gitBranch: String?
        public var type: VercelContracts6.V9.Projects.Env.Request.Update.TypeValue?
        public var value: String?
        @Named("customEnvironmentIds")
        public var customEnvironmentIds: [String]?
        public var comment: String?

        public init(
            key: String? = nil,
            target: [VercelContracts6.V9.Projects.Env.Request.Update.Target]? = nil,
            gitBranch: String? = nil,
            type: VercelContracts6.V9.Projects.Env.Request.Update.TypeValue? = nil,
            value: String? = nil,
            customEnvironmentIds: [String]? = nil,
            comment: String? = nil
        ) {
            self.key = key
            self.target = target
            self.gitBranch = gitBranch
            self.type = type
            self.value = value
            self.customEnvironmentIds = customEnvironmentIds
            self.comment = comment
        }
    }
}

extension VercelContracts6.V9.Projects.Env.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("customEnvironmentId")
        public var customEnvironmentId: String?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(customEnvironmentId: String? = nil, teamId: String? = nil, slug: String? = nil) {
            self.customEnvironmentId = customEnvironmentId
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts6.V9.Projects.Env {
    public enum Reply {}
}

extension VercelContracts6.V9.Projects.Env.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var type: VercelContracts6.V9.Projects.Env.Reply.Update.TypeValue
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
        public var target: VercelContracts6.V9.Projects.Env.Reply.Update.Target?
        @Named("updatedAt")
        public var updatedAt: Double?
        @Named("updatedBy")
        public var updatedBy: String?
        public var visibility: VercelContracts6.V9.Projects.Env.Reply.Update.Visibility?

        public init(
            key: String,
            type: VercelContracts6.V9.Projects.Env.Reply.Update.TypeValue,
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
            target: VercelContracts6.V9.Projects.Env.Reply.Update.Target? = nil,
            updatedAt: Double? = nil,
            updatedBy: String? = nil,
            visibility: VercelContracts6.V9.Projects.Env.Reply.Update.Visibility? = nil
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

extension VercelContracts6.V9.Projects.Env.Reply {
    public enum Delete: Hashable, Sendable, JSON.Coded {
        indirect case list([VercelContracts6.V9.Projects.Env.Reply.Delete.List])
        indirect case system(VercelContracts6.V9.Projects.Env.Reply.Delete.System)
        indirect case object(VercelContracts6.V9.Projects.Env.Reply.Delete.Object)
        case other(JSON)
    }
}

extension VercelContracts6.V9.Projects.Env.Request.Update.Target {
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

extension VercelContracts6.V9.Projects.Env.Request.Update.TypeValue {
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

extension VercelContracts6.V9.Projects.Env.Request.Update {
    public enum Target: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case production
        case preview
        case development
        case other(String)
    }
}

extension VercelContracts6.V9.Projects.Env.Request.Update {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case system
        case encrypted
        case plain
        case sensitive
        case other(String)
    }
}

extension VercelContracts6.V9.Projects.Env.Reply.Update.Target.List {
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

extension VercelContracts6.V9.Projects.Env.Reply.Update.Target.Choice {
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

extension VercelContracts6.V9.Projects.Env.Reply.Update.Target {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("development"), .string("preview"), .string("production")].contains(json) {
                    return .choice(try VercelContracts6.V9.Projects.Env.Reply.Update.Target.Choice.coder.parse(json: json))
                }
                if json.isArray { return .list(try JSON.Array(VercelContracts6.V9.Projects.Env.Reply.Update.Target.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(VercelContracts6.V9.Projects.Env.Reply.Update.Target.List.coder).json(value)
                case .choice(let value): try VercelContracts6.V9.Projects.Env.Reply.Update.Target.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V9.Projects.Env.Reply.Update.Target {
    public enum List: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts6.V9.Projects.Env.Reply.Update.Target {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts6.V9.Projects.Env.Reply.Update.TypeValue {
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

extension VercelContracts6.V9.Projects.Env.Reply.Update.Visibility {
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

extension VercelContracts6.V9.Projects.Env.Reply.Update {
    public enum Target: Hashable, Sendable, JSON.Coded {
        indirect case list([VercelContracts6.V9.Projects.Env.Reply.Update.Target.List])
        indirect case choice(VercelContracts6.V9.Projects.Env.Reply.Update.Target.Choice)
        case other(JSON)
    }
}

extension VercelContracts6.V9.Projects.Env.Reply.Update {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case encrypted
        case plain
        case secret
        case sensitive
        case system
        case other(String)
    }
}

extension VercelContracts6.V9.Projects.Env.Reply.Update {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case config
        case secret
        case other(String)
    }
}

extension VercelContracts6.V9.Projects.Env.Reply.Delete.List.Target.List {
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

extension VercelContracts6.V9.Projects.Env.Reply.Delete.List.Target.Choice {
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

extension VercelContracts6.V9.Projects.Env.Reply.Delete.List.Target {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("development"), .string("preview"), .string("production")].contains(json) {
                    return .choice(try VercelContracts6.V9.Projects.Env.Reply.Delete.List.Target.Choice.coder.parse(json: json))
                }
                if json.isArray { return .list(try JSON.Array(VercelContracts6.V9.Projects.Env.Reply.Delete.List.Target.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(VercelContracts6.V9.Projects.Env.Reply.Delete.List.Target.List.coder).json(value)
                case .choice(let value): try VercelContracts6.V9.Projects.Env.Reply.Delete.List.Target.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V9.Projects.Env.Reply.Delete.List.Target {
    public enum List: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts6.V9.Projects.Env.Reply.Delete.List.Target {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts6.V9.Projects.Env.Reply.Delete.List.TypeValue {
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

extension VercelContracts6.V9.Projects.Env.Reply.Delete.List.Visibility {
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

extension VercelContracts6.V9.Projects.Env.Reply.Delete.List {
    public enum Target: Hashable, Sendable, JSON.Coded {
        indirect case list([VercelContracts6.V9.Projects.Env.Reply.Delete.List.Target.List])
        indirect case choice(VercelContracts6.V9.Projects.Env.Reply.Delete.List.Target.Choice)
        case other(JSON)
    }
}

extension VercelContracts6.V9.Projects.Env.Reply.Delete.List {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case encrypted
        case plain
        case secret
        case sensitive
        case system
        case other(String)
    }
}

extension VercelContracts6.V9.Projects.Env.Reply.Delete.List {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case config
        case secret
        case other(String)
    }
}

extension VercelContracts6.V9.Projects.Env.Reply.Delete.System.Target.List {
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

extension VercelContracts6.V9.Projects.Env.Reply.Delete.System.Target.Choice {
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

extension VercelContracts6.V9.Projects.Env.Reply.Delete.System.Target {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("development"), .string("preview"), .string("production")].contains(json) {
                    return .choice(try VercelContracts6.V9.Projects.Env.Reply.Delete.System.Target.Choice.coder.parse(json: json))
                }
                if json.isArray { return .list(try JSON.Array(VercelContracts6.V9.Projects.Env.Reply.Delete.System.Target.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(VercelContracts6.V9.Projects.Env.Reply.Delete.System.Target.List.coder).json(value)
                case .choice(let value): try VercelContracts6.V9.Projects.Env.Reply.Delete.System.Target.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V9.Projects.Env.Reply.Delete.System.Target {
    public enum List: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts6.V9.Projects.Env.Reply.Delete.System.Target {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts6.V9.Projects.Env.Reply.Delete.System.TypeValue {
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

extension VercelContracts6.V9.Projects.Env.Reply.Delete.System.Visibility {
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

extension VercelContracts6.V9.Projects.Env.Reply.Delete.System {
    public enum Target: Hashable, Sendable, JSON.Coded {
        indirect case list([VercelContracts6.V9.Projects.Env.Reply.Delete.System.Target.List])
        indirect case choice(VercelContracts6.V9.Projects.Env.Reply.Delete.System.Target.Choice)
        case other(JSON)
    }
}

extension VercelContracts6.V9.Projects.Env.Reply.Delete.System {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case encrypted
        case plain
        case secret
        case sensitive
        case system
        case other(String)
    }
}

extension VercelContracts6.V9.Projects.Env.Reply.Delete.System {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case config
        case secret
        case other(String)
    }
}

extension VercelContracts6.V9.Projects.Env.Reply.Delete.Object.Target.List {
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

extension VercelContracts6.V9.Projects.Env.Reply.Delete.Object.Target.Choice {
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

extension VercelContracts6.V9.Projects.Env.Reply.Delete.Object.Target {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("development"), .string("preview"), .string("production")].contains(json) {
                    return .choice(try VercelContracts6.V9.Projects.Env.Reply.Delete.Object.Target.Choice.coder.parse(json: json))
                }
                if json.isArray { return .list(try JSON.Array(VercelContracts6.V9.Projects.Env.Reply.Delete.Object.Target.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(VercelContracts6.V9.Projects.Env.Reply.Delete.Object.Target.List.coder).json(value)
                case .choice(let value): try VercelContracts6.V9.Projects.Env.Reply.Delete.Object.Target.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V9.Projects.Env.Reply.Delete.Object.Target {
    public enum List: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts6.V9.Projects.Env.Reply.Delete.Object.Target {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts6.V9.Projects.Env.Reply.Delete.Object.TypeValue {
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

extension VercelContracts6.V9.Projects.Env.Reply.Delete.Object.Visibility {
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

extension VercelContracts6.V9.Projects.Env.Reply.Delete.Object {
    public enum Target: Hashable, Sendable, JSON.Coded {
        indirect case list([VercelContracts6.V9.Projects.Env.Reply.Delete.Object.Target.List])
        indirect case choice(VercelContracts6.V9.Projects.Env.Reply.Delete.Object.Target.Choice)
        case other(JSON)
    }
}

extension VercelContracts6.V9.Projects.Env.Reply.Delete.Object {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case encrypted
        case plain
        case secret
        case sensitive
        case system
        case other(String)
    }
}

extension VercelContracts6.V9.Projects.Env.Reply.Delete.Object {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case config
        case secret
        case other(String)
    }
}

extension VercelContracts6.V9.Projects.Env.Reply.Delete {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["key", "system", "type", "value"]) { return .system(try VercelContracts6.V9.Projects.Env.Reply.Delete.System.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["key", "type", "value"]) { return .object(try VercelContracts6.V9.Projects.Env.Reply.Delete.Object.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(VercelContracts6.V9.Projects.Env.Reply.Delete.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(VercelContracts6.V9.Projects.Env.Reply.Delete.List.coder).json(value)
                case .system(let value): try VercelContracts6.V9.Projects.Env.Reply.Delete.System.coder.json(value)
                case .object(let value): try VercelContracts6.V9.Projects.Env.Reply.Delete.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V9.Projects.Env.Reply.Delete {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var type: VercelContracts6.V9.Projects.Env.Reply.Delete.List.TypeValue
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
        public var target: VercelContracts6.V9.Projects.Env.Reply.Delete.List.Target?
        @Named("updatedAt")
        public var updatedAt: Double?
        @Named("updatedBy")
        public var updatedBy: String?
        public var visibility: VercelContracts6.V9.Projects.Env.Reply.Delete.List.Visibility?

        public init(
            key: String,
            type: VercelContracts6.V9.Projects.Env.Reply.Delete.List.TypeValue,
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
            target: VercelContracts6.V9.Projects.Env.Reply.Delete.List.Target? = nil,
            updatedAt: Double? = nil,
            updatedBy: String? = nil,
            visibility: VercelContracts6.V9.Projects.Env.Reply.Delete.List.Visibility? = nil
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

extension VercelContracts6.V9.Projects.Env.Reply.Delete {
    @Coded(keys: .snake, nulls: .omitted)
    public struct System: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var system: Bool
        public var type: VercelContracts6.V9.Projects.Env.Reply.Delete.System.TypeValue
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
        public var target: VercelContracts6.V9.Projects.Env.Reply.Delete.System.Target?
        @Named("updatedAt")
        public var updatedAt: Double?
        @Named("updatedBy")
        public var updatedBy: String?
        public var visibility: VercelContracts6.V9.Projects.Env.Reply.Delete.System.Visibility?

        public init(
            key: String,
            system: Bool,
            type: VercelContracts6.V9.Projects.Env.Reply.Delete.System.TypeValue,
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
            target: VercelContracts6.V9.Projects.Env.Reply.Delete.System.Target? = nil,
            updatedAt: Double? = nil,
            updatedBy: String? = nil,
            visibility: VercelContracts6.V9.Projects.Env.Reply.Delete.System.Visibility? = nil
        ) {
            self.key = key
            self.system = system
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

extension VercelContracts6.V9.Projects.Env.Reply.Delete {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var type: VercelContracts6.V9.Projects.Env.Reply.Delete.Object.TypeValue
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
        public var target: VercelContracts6.V9.Projects.Env.Reply.Delete.Object.Target?
        @Named("updatedAt")
        public var updatedAt: Double?
        @Named("updatedBy")
        public var updatedBy: String?
        public var visibility: VercelContracts6.V9.Projects.Env.Reply.Delete.Object.Visibility?

        public init(
            key: String,
            type: VercelContracts6.V9.Projects.Env.Reply.Delete.Object.TypeValue,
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
            target: VercelContracts6.V9.Projects.Env.Reply.Delete.Object.Target? = nil,
            updatedAt: Double? = nil,
            updatedBy: String? = nil,
            visibility: VercelContracts6.V9.Projects.Env.Reply.Delete.Object.Visibility? = nil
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
