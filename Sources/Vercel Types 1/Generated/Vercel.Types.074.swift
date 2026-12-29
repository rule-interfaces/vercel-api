import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Checks2: Hashable, Sendable, JSON.Coded {
        public var blocks: Vercel.Checks2.Blocks
        @Named("createdAt")
        public var createdAt: Double
        public var id: String
        @Named("isRerequestable")
        public var isRerequestable: Bool
        public var name: String
        @Named("ownerId")
        public var ownerId: String
        @Named("projectId")
        public var projectId: String
        public var requires: Vercel.Checks2.Requires
        public var source: Vercel.Checks2.Source
        @Named("sourceKind")
        public var sourceKind: String
        public var targets: [String]
        public var timeout: Double
        @Named("updatedAt")
        public var updatedAt: Double
        @Named("deletedAt")
        public var deletedAt: Double?
        @Named("sourceIntegrationConfigurationId")
        public var sourceIntegrationConfigurationId: String?

        public init(
            blocks: Vercel.Checks2.Blocks,
            createdAt: Double,
            id: String,
            isRerequestable: Bool,
            name: String,
            ownerId: String,
            projectId: String,
            requires: Vercel.Checks2.Requires,
            source: Vercel.Checks2.Source,
            sourceKind: String,
            targets: [String],
            timeout: Double,
            updatedAt: Double,
            deletedAt: Double? = nil,
            sourceIntegrationConfigurationId: String? = nil
        ) {
            self.blocks = blocks
            self.createdAt = createdAt
            self.id = id
            self.isRerequestable = isRerequestable
            self.name = name
            self.ownerId = ownerId
            self.projectId = projectId
            self.requires = requires
            self.source = source
            self.sourceKind = sourceKind
            self.targets = targets
            self.timeout = timeout
            self.updatedAt = updatedAt
            self.deletedAt = deletedAt
            self.sourceIntegrationConfigurationId = sourceIntegrationConfigurationId
        }
    }
}

extension Vercel.Checks2.Blocks {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "build-start": .buildStart
            case "deployment-alias": .deploymentAlias
            case "deployment-promotion": .deploymentPromotion
            case "deployment-start": .deploymentStart
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .buildStart: "build-start"
        case .deploymentAlias: "deployment-alias"
        case .deploymentPromotion: "deployment-promotion"
        case .deploymentStart: "deployment-start"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension Vercel.Checks2.Requires {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "build-ready": .buildReady
            case "deployment-url": .deploymentUrl
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .buildReady: "build-ready"
        case .deploymentUrl: "deployment-url"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension Vercel.Checks2.Source.Integration.Kind {
    public var description: String { rawValue }
}

extension Vercel.Checks2.Source.Integration {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integration
    }
}

extension Vercel.Checks2.Source.Webhook.Kind {
    public var description: String { rawValue }
}

extension Vercel.Checks2.Source.Webhook {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webhook
    }
}

extension Vercel.Checks2.Source.GitProvider.Kind {
    public var description: String { rawValue }
}

extension Vercel.Checks2.Source.GitProvider.Provider {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bitbucket": .bitbucket
            case "github": .github
            case "gitlab": .gitlab
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bitbucket: "bitbucket"
        case .github: "github"
        case .gitlab: "gitlab"
        case .other(let value): value
        }
    }
}

extension Vercel.Checks2.Source.GitProvider {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gitProvider = "git-provider"
    }
}

extension Vercel.Checks2.Source.GitProvider {
    public enum Provider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bitbucket
        case github
        case gitlab
        case other(String)
    }
}

extension Vercel.Checks2.Source {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("integration") { return .integration(try Vercel.Checks2.Source.Integration.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("git-provider") { return .gitProvider(try Vercel.Checks2.Source.GitProvider.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("webhook") { return .webhook(try Vercel.Checks2.Source.Webhook.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integration(let value): try Vercel.Checks2.Source.Integration.coder.json(value)
                case .webhook(let value): try Vercel.Checks2.Source.Webhook.coder.json(value)
                case .gitProvider(let value): try Vercel.Checks2.Source.GitProvider.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Checks2.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Integration: Hashable, Sendable, JSON.Coded {
        @Named("integrationConfigurationId")
        public var integrationConfigurationId: String
        @Named("integrationId")
        public var integrationId: String
        public let kind: Vercel.Checks2.Source.Integration.Kind
        @Named("externalResourceId")
        public var externalResourceId: String?
        @Named("resourceId")
        public var resourceId: String?

        public init(integrationConfigurationId: String, integrationId: String, externalResourceId: String? = nil, resourceId: String? = nil) {
            self.integrationConfigurationId = integrationConfigurationId
            self.integrationId = integrationId
            self.externalResourceId = externalResourceId
            self.resourceId = resourceId
            self.kind = .integration
        }

        private init(integrationConfigurationId: String, integrationId: String, kind: Vercel.Checks2.Source.Integration.Kind, externalResourceId: String?, resourceId: String?) {
            self.integrationConfigurationId = integrationConfigurationId
            self.integrationId = integrationId
            self.kind = kind
            self.externalResourceId = externalResourceId
            self.resourceId = resourceId
        }
    }
}

extension Vercel.Checks2.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Webhook: Hashable, Sendable, JSON.Coded {
        public let kind: Vercel.Checks2.Source.Webhook.Kind
        @Named("webhookId")
        public var webhookId: String?

        public init(webhookId: String? = nil) {
            self.webhookId = webhookId
            self.kind = .webhook
        }

        private init(kind: Vercel.Checks2.Source.Webhook.Kind, webhookId: String?) {
            self.kind = kind
            self.webhookId = webhookId
        }
    }
}

extension Vercel.Checks2.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GitProvider: Hashable, Sendable, JSON.Coded {
        @Named("externalCheckName")
        public var externalCheckName: String
        public let kind: Vercel.Checks2.Source.GitProvider.Kind
        public var provider: Vercel.Checks2.Source.GitProvider.Provider

        public init(externalCheckName: String, provider: Vercel.Checks2.Source.GitProvider.Provider) {
            self.externalCheckName = externalCheckName
            self.provider = provider
            self.kind = .gitProvider
        }

        private init(externalCheckName: String, kind: Vercel.Checks2.Source.GitProvider.Kind, provider: Vercel.Checks2.Source.GitProvider.Provider) {
            self.externalCheckName = externalCheckName
            self.kind = kind
            self.provider = provider
        }
    }
}

extension Vercel.Checks2 {
    public enum Blocks: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case buildStart
        case deploymentAlias
        case deploymentPromotion
        case deploymentStart
        case none
        case other(String)
    }
}

extension Vercel.Checks2 {
    public enum Requires: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case buildReady
        case deploymentUrl
        case none
        case other(String)
    }
}

extension Vercel.Checks2 {
    public enum Source: Hashable, Sendable, JSON.Coded {
        indirect case integration(Vercel.Checks2.Source.Integration)
        indirect case webhook(Vercel.Checks2.Source.Webhook)
        indirect case gitProvider(Vercel.Checks2.Source.GitProvider)
        case other(JSON)
    }
}
