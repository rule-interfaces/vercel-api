import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilterProjectEnvsReply: Hashable, Sendable, JSON.Coded {
        public var key: String
        @Named("securityIssues")
        public var securityIssues: [Vercel.FilterProjectEnvsReply.SecurityIssues]
        public var type: Vercel.FilterProjectEnvsReply.TypeValue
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
        @Named("sunsetSecretId")
        public var sunsetSecretId: String?
        public var system: Bool?
        public var target: Vercel.FilterProjectEnvsReply.Target?
        @Named("updatedAt")
        public var updatedAt: Double?
        @Named("updatedBy")
        public var updatedBy: String?
        public var visibility: Vercel.FilterProjectEnvsReply.Visibility?

        public init(
            key: String,
            securityIssues: [Vercel.FilterProjectEnvsReply.SecurityIssues],
            type: Vercel.FilterProjectEnvsReply.TypeValue,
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
            sunsetSecretId: String? = nil,
            system: Bool? = nil,
            target: Vercel.FilterProjectEnvsReply.Target? = nil,
            updatedAt: Double? = nil,
            updatedBy: String? = nil,
            visibility: Vercel.FilterProjectEnvsReply.Visibility? = nil
        ) {
            self.key = key
            self.securityIssues = securityIssues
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
            self.sunsetSecretId = sunsetSecretId
            self.system = system
            self.target = target
            self.updatedAt = updatedAt
            self.updatedBy = updatedBy
            self.visibility = visibility
        }
    }
}

extension Vercel.FilterProjectEnvsReply.SecurityIssues {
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

extension Vercel.FilterProjectEnvsReply.Target.List {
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

extension Vercel.FilterProjectEnvsReply.Target.Choice {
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

extension Vercel.FilterProjectEnvsReply.Target {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("development"), .string("preview"), .string("production")].contains(json) {
                    return .choice(try Vercel.FilterProjectEnvsReply.Target.Choice.coder.parse(json: json))
                }
                if json.isArray { return .list(try JSON.Array(Vercel.FilterProjectEnvsReply.Target.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(Vercel.FilterProjectEnvsReply.Target.List.coder).json(value)
                case .choice(let value): try Vercel.FilterProjectEnvsReply.Target.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.FilterProjectEnvsReply.Target {
    public enum List: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension Vercel.FilterProjectEnvsReply.Target {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension Vercel.FilterProjectEnvsReply.TypeValue {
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

extension Vercel.FilterProjectEnvsReply.Visibility {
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

extension Vercel.FilterProjectEnvsReply {
    public enum SecurityIssues: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case flagsSecretNeedsSplit
        case readableSecret
        case other(String)
    }
}

extension Vercel.FilterProjectEnvsReply {
    public enum Target: Hashable, Sendable, JSON.Coded {
        indirect case list([Vercel.FilterProjectEnvsReply.Target.List])
        indirect case choice(Vercel.FilterProjectEnvsReply.Target.Choice)
        case other(JSON)
    }
}

extension Vercel.FilterProjectEnvsReply {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case encrypted
        case plain
        case secret
        case sensitive
        case system
        case other(String)
    }
}

extension Vercel.FilterProjectEnvsReply {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case config
        case secret
        case other(String)
    }
}
