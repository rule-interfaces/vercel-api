import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_3

extension Vercel {
    public enum Runs: Hashable, Sendable, JSON.Coded {
        indirect case checkId(Vercel.Runs.CheckId)
        indirect case object(Vercel.Runs.Object)
        case other(JSON)
    }
}

extension Vercel.Runs.CheckId.Blocks {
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

extension Vercel.Runs.CheckId.Conclusion {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "canceled": .canceled
            case "failed": .failed
            case "neutral": .neutral
            case "skipped": .skipped
            case "succeeded": .succeeded
            case "timeout": .timeout
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .canceled: "canceled"
        case .failed: "failed"
        case .neutral: "neutral"
        case .skipped: "skipped"
        case .succeeded: "succeeded"
        case .timeout: "timeout"
        case .other(let value): value
        }
    }
}

extension Vercel.Runs.CheckId.Requires {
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

extension Vercel.Runs.CheckId.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "completed": .completed
            case "queued": .queued
            case "running": .running
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .completed: "completed"
        case .queued: "queued"
        case .running: "running"
        case .other(let value): value
        }
    }
}

extension Vercel.Runs.CheckId.Source.Integration.Kind {
    public var description: String { rawValue }
}

extension Vercel.Runs.CheckId.Source.Integration {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integration
    }
}

extension Vercel.Runs.CheckId.Source.Webhook.Kind {
    public var description: String { rawValue }
}

extension Vercel.Runs.CheckId.Source.Webhook {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webhook
    }
}

extension Vercel.Runs.CheckId.Source.GitProvider.Kind {
    public var description: String { rawValue }
}

extension Vercel.Runs.CheckId.Source.GitProvider.Provider {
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

extension Vercel.Runs.CheckId.Source.GitProvider {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gitProvider = "git-provider"
    }
}

extension Vercel.Runs.CheckId.Source.GitProvider {
    public enum Provider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bitbucket
        case github
        case gitlab
        case other(String)
    }
}

extension Vercel.Runs.CheckId.Source.Object.Origin {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "api": .api
            case "platform": .platform
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .api: "api"
        case .platform: "platform"
        case .other(let value): value
        }
    }
}

extension Vercel.Runs.CheckId.Source.Object {
    public enum Origin: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case api
        case platform
        case other(String)
    }
}

extension Vercel.Runs.CheckId.Source.Selection.Origin {
    public var description: String { rawValue }
}

extension Vercel.Runs.CheckId.Source.Selection.SelectionValue.Invocation.Kind {
    public var description: String { rawValue }
}

extension Vercel.Runs.CheckId.Source.Selection.SelectionValue.Invocation {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case invocation
    }
}

extension Vercel.Runs.CheckId.Source.Selection.SelectionValue.Deployment.Kind {
    public var description: String { rawValue }
}

extension Vercel.Runs.CheckId.Source.Selection.SelectionValue.Deployment {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deployment
    }
}

extension Vercel.Runs.CheckId.Source.Selection.SelectionValue.Turborepo.Job {
    public var description: String { rawValue }
}

extension Vercel.Runs.CheckId.Source.Selection.SelectionValue.Turborepo.Kind {
    public var description: String { rawValue }
}

extension Vercel.Runs.CheckId.Source.Selection.SelectionValue.Turborepo {
    public enum Job: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case turborepo = "Turborepo"
    }
}

extension Vercel.Runs.CheckId.Source.Selection.SelectionValue.Turborepo {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case turborepo
    }
}

extension Vercel.Runs.CheckId.Source.Selection.SelectionValue {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["job"] == .string("Turborepo") && json["kind"] == .string("turborepo") {
                    return .turborepo(try Vercel.Runs.CheckId.Source.Selection.SelectionValue.Turborepo.coder.parse(json: json))
                }
                if json.isObject && json["kind"] == .string("invocation") { return .invocation(try Vercel.Runs.CheckId.Source.Selection.SelectionValue.Invocation.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("deployment") { return .deployment(try Vercel.Runs.CheckId.Source.Selection.SelectionValue.Deployment.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .invocation(let value): try Vercel.Runs.CheckId.Source.Selection.SelectionValue.Invocation.coder.json(value)
                case .deployment(let value): try Vercel.Runs.CheckId.Source.Selection.SelectionValue.Deployment.coder.json(value)
                case .turborepo(let value): try Vercel.Runs.CheckId.Source.Selection.SelectionValue.Turborepo.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Runs.CheckId.Source.Selection.SelectionValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Invocation: Hashable, Sendable, JSON.Coded {
        public let kind: Vercel.Runs.CheckId.Source.Selection.SelectionValue.Invocation.Kind

        public init() {
            self.kind = .invocation
        }

        private init(kind: Vercel.Runs.CheckId.Source.Selection.SelectionValue.Invocation.Kind) {
            self.kind = kind
        }
    }
}

extension Vercel.Runs.CheckId.Source.Selection.SelectionValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Deployment: Hashable, Sendable, JSON.Coded {
        public let kind: Vercel.Runs.CheckId.Source.Selection.SelectionValue.Deployment.Kind

        public init() {
            self.kind = .deployment
        }

        private init(kind: Vercel.Runs.CheckId.Source.Selection.SelectionValue.Deployment.Kind) {
            self.kind = kind
        }
    }
}

extension Vercel.Runs.CheckId.Source.Selection.SelectionValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Turborepo: Hashable, Sendable, JSON.Coded {
        public var filters: [String]
        public let job: Vercel.Runs.CheckId.Source.Selection.SelectionValue.Turborepo.Job
        public let kind: Vercel.Runs.CheckId.Source.Selection.SelectionValue.Turborepo.Kind
        public var task: String
        @Named("failIfNoMatch")
        public var failIfNoMatch: Bool?

        public init(filters: [String], task: String, failIfNoMatch: Bool? = nil) {
            self.filters = filters
            self.task = task
            self.failIfNoMatch = failIfNoMatch
            self.job = .turborepo
            self.kind = .turborepo
        }

        private init(
            filters: [String],
            job: Vercel.Runs.CheckId.Source.Selection.SelectionValue.Turborepo.Job,
            kind: Vercel.Runs.CheckId.Source.Selection.SelectionValue.Turborepo.Kind,
            task: String,
            failIfNoMatch: Bool?
        ) {
            self.filters = filters
            self.job = job
            self.kind = kind
            self.task = task
            self.failIfNoMatch = failIfNoMatch
        }
    }
}

extension Vercel.Runs.CheckId.Source.Selection.SubKind {
    public var description: String { rawValue }
}

extension Vercel.Runs.CheckId.Source.Selection {
    public enum Origin: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case api
    }
}

extension Vercel.Runs.CheckId.Source.Selection {
    public enum SelectionValue: Hashable, Sendable, JSON.Coded {
        indirect case invocation(Vercel.Runs.CheckId.Source.Selection.SelectionValue.Invocation)
        indirect case deployment(Vercel.Runs.CheckId.Source.Selection.SelectionValue.Deployment)
        indirect case turborepo(Vercel.Runs.CheckId.Source.Selection.SelectionValue.Turborepo)
        case other(JSON)
    }
}

extension Vercel.Runs.CheckId.Source.Selection {
    public enum SubKind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vercelCiCheck = "vercel-ci-check"
    }
}

extension Vercel.Runs.CheckId.Source {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["origin"] == .string("api") && json["subKind"] == .string("vercel-ci-check") {
                    return .selection(try Vercel.Runs.CheckId.Source.Selection.coder.parse(json: json))
                }
                if json.isObject && json["kind"] == .string("integration") { return .integration(try Vercel.Runs.CheckId.Source.Integration.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("git-provider") { return .gitProvider(try Vercel.Runs.CheckId.Source.GitProvider.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("webhook") { return .webhook(try Vercel.Runs.CheckId.Source.Webhook.coder.parse(json: json)) }
                if json.isObject { return .object(try Vercel.Runs.CheckId.Source.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integration(let value): try Vercel.Runs.CheckId.Source.Integration.coder.json(value)
                case .webhook(let value): try Vercel.Runs.CheckId.Source.Webhook.coder.json(value)
                case .gitProvider(let value): try Vercel.Runs.CheckId.Source.GitProvider.coder.json(value)
                case .object(let value): try Vercel.Runs.CheckId.Source.Object.coder.json(value)
                case .selection(let value): try Vercel.Runs.CheckId.Source.Selection.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Runs.CheckId.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Integration: Hashable, Sendable, JSON.Coded {
        @Named("integrationConfigurationId")
        public var integrationConfigurationId: String
        @Named("integrationId")
        public var integrationId: String
        public let kind: Vercel.Runs.CheckId.Source.Integration.Kind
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

        private init(integrationConfigurationId: String, integrationId: String, kind: Vercel.Runs.CheckId.Source.Integration.Kind, externalResourceId: String?, resourceId: String?) {
            self.integrationConfigurationId = integrationConfigurationId
            self.integrationId = integrationId
            self.kind = kind
            self.externalResourceId = externalResourceId
            self.resourceId = resourceId
        }
    }
}

extension Vercel.Runs.CheckId.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Webhook: Hashable, Sendable, JSON.Coded {
        public let kind: Vercel.Runs.CheckId.Source.Webhook.Kind
        @Named("webhookId")
        public var webhookId: String?

        public init(webhookId: String? = nil) {
            self.webhookId = webhookId
            self.kind = .webhook
        }

        private init(kind: Vercel.Runs.CheckId.Source.Webhook.Kind, webhookId: String?) {
            self.kind = kind
            self.webhookId = webhookId
        }
    }
}

extension Vercel.Runs.CheckId.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GitProvider: Hashable, Sendable, JSON.Coded {
        @Named("externalCheckName")
        public var externalCheckName: String
        public let kind: Vercel.Runs.CheckId.Source.GitProvider.Kind
        public var provider: Vercel.Runs.CheckId.Source.GitProvider.Provider

        public init(externalCheckName: String, provider: Vercel.Runs.CheckId.Source.GitProvider.Provider) {
            self.externalCheckName = externalCheckName
            self.provider = provider
            self.kind = .gitProvider
        }

        private init(externalCheckName: String, kind: Vercel.Runs.CheckId.Source.GitProvider.Kind, provider: Vercel.Runs.CheckId.Source.GitProvider.Provider) {
            self.externalCheckName = externalCheckName
            self.kind = kind
            self.provider = provider
        }
    }
}

extension Vercel.Runs.CheckId.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var origin: Vercel.Runs.CheckId.Source.Object.Origin?
        @Named("subKind")
        public var subKind: String?

        public init(origin: Vercel.Runs.CheckId.Source.Object.Origin? = nil, subKind: String? = nil) {
            self.origin = origin
            self.subKind = subKind
        }
    }
}

extension Vercel.Runs.CheckId.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Selection: Hashable, Sendable, JSON.Coded {
        public let origin: Vercel.Runs.CheckId.Source.Selection.Origin
        public var selection: Vercel.Runs.CheckId.Source.Selection.SelectionValue
        @Named("subKind")
        public let subKind: Vercel.Runs.CheckId.Source.Selection.SubKind

        public init(selection: Vercel.Runs.CheckId.Source.Selection.SelectionValue) {
            self.selection = selection
            self.origin = .api
            self.subKind = .vercelCiCheck
        }

        private init(origin: Vercel.Runs.CheckId.Source.Selection.Origin, selection: Vercel.Runs.CheckId.Source.Selection.SelectionValue, subKind: Vercel.Runs.CheckId.Source.Selection.SubKind) {
            self.origin = origin
            self.selection = selection
            self.subKind = subKind
        }
    }
}

extension Vercel.Runs.CheckId {
    public enum Blocks: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case buildStart
        case deploymentAlias
        case deploymentPromotion
        case deploymentStart
        case none
        case other(String)
    }
}

extension Vercel.Runs.CheckId {
    public enum Conclusion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case canceled
        case failed
        case neutral
        case skipped
        case succeeded
        case timeout
        case other(String)
    }
}

extension Vercel.Runs.CheckId {
    public enum Requires: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case buildReady
        case deploymentUrl
        case none
        case other(String)
    }
}

extension Vercel.Runs.CheckId {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case completed
        case queued
        case running
        case other(String)
    }
}

extension Vercel.Runs.CheckId {
    public enum Source: Hashable, Sendable, JSON.Coded {
        indirect case integration(Vercel.Runs.CheckId.Source.Integration)
        indirect case webhook(Vercel.Runs.CheckId.Source.Webhook)
        indirect case gitProvider(Vercel.Runs.CheckId.Source.GitProvider)
        indirect case object(Vercel.Runs.CheckId.Source.Object)
        indirect case selection(Vercel.Runs.CheckId.Source.Selection)
        case other(JSON)
    }
}

extension Vercel.Runs.Object.Blocks {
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

extension Vercel.Runs.Object.Conclusion {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "canceled": .canceled
            case "failed": .failed
            case "neutral": .neutral
            case "skipped": .skipped
            case "succeeded": .succeeded
            case "timeout": .timeout
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .canceled: "canceled"
        case .failed: "failed"
        case .neutral: "neutral"
        case .skipped: "skipped"
        case .succeeded: "succeeded"
        case .timeout: "timeout"
        case .other(let value): value
        }
    }
}

extension Vercel.Runs.Object.Requires {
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

extension Vercel.Runs.Object.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "completed": .completed
            case "queued": .queued
            case "running": .running
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .completed: "completed"
        case .queued: "queued"
        case .running: "running"
        case .other(let value): value
        }
    }
}

extension Vercel.Runs.Object.Source.Config.Origin {
    public var description: String { rawValue }
}

extension Vercel.Runs.Object.Source.Config.SubKind {
    public var description: String { rawValue }
}

extension Vercel.Runs.Object.Source.Config {
    public enum Origin: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case config
    }
}

extension Vercel.Runs.Object.Source.Config {
    public enum SubKind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vercelCi = "vercel-ci"
    }
}

extension Vercel.Runs.Object.Source.Platform.Origin {
    public var description: String { rawValue }
}

extension Vercel.Runs.Object.Source.Platform.SubKind {
    public var description: String { rawValue }
}

extension Vercel.Runs.Object.Source.Platform {
    public enum Origin: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case platform
    }
}

extension Vercel.Runs.Object.Source.Platform {
    public enum SubKind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vercelCiSentinel = "vercel-ci-sentinel"
    }
}

extension Vercel.Runs.Object.Source {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["origin"] == .string("config") && json["subKind"] == .string("vercel-ci") { return .config(try Vercel.Runs.Object.Source.Config.coder.parse(json: json)) }
                if json.isObject && json["origin"] == .string("platform") && json["subKind"] == .string("vercel-ci-sentinel") {
                    return .platform(try Vercel.Runs.Object.Source.Platform.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .config(let value): try Vercel.Runs.Object.Source.Config.coder.json(value)
                case .platform(let value): try Vercel.Runs.Object.Source.Platform.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Runs.Object.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        @Named("invocationId")
        public var invocationId: String
        @Named("jobDefinitionId")
        public var jobDefinitionId: String
        public let origin: Vercel.Runs.Object.Source.Config.Origin
        @Named("subKind")
        public let subKind: Vercel.Runs.Object.Source.Config.SubKind
        @Named("invocationAttempt")
        public var invocationAttempt: Double?

        public init(invocationId: String, jobDefinitionId: String, invocationAttempt: Double? = nil) {
            self.invocationId = invocationId
            self.jobDefinitionId = jobDefinitionId
            self.invocationAttempt = invocationAttempt
            self.origin = .config
            self.subKind = .vercelCi
        }

        private init(invocationId: String, jobDefinitionId: String, origin: Vercel.Runs.Object.Source.Config.Origin, subKind: Vercel.Runs.Object.Source.Config.SubKind, invocationAttempt: Double?) {
            self.invocationId = invocationId
            self.jobDefinitionId = jobDefinitionId
            self.origin = origin
            self.subKind = subKind
            self.invocationAttempt = invocationAttempt
        }
    }
}

extension Vercel.Runs.Object.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Platform: Hashable, Sendable, JSON.Coded {
        public let origin: Vercel.Runs.Object.Source.Platform.Origin
        @Named("subKind")
        public let subKind: Vercel.Runs.Object.Source.Platform.SubKind

        public init() {
            self.origin = .platform
            self.subKind = .vercelCiSentinel
        }

        private init(origin: Vercel.Runs.Object.Source.Platform.Origin, subKind: Vercel.Runs.Object.Source.Platform.SubKind) {
            self.origin = origin
            self.subKind = subKind
        }
    }
}

extension Vercel.Runs.Object {
    public enum Blocks: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case buildStart
        case deploymentAlias
        case deploymentPromotion
        case deploymentStart
        case none
        case other(String)
    }
}

extension Vercel.Runs.Object {
    public enum Conclusion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case canceled
        case failed
        case neutral
        case skipped
        case succeeded
        case timeout
        case other(String)
    }
}

extension Vercel.Runs.Object {
    public enum Requires: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case buildReady
        case deploymentUrl
        case none
        case other(String)
    }
}

extension Vercel.Runs.Object {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case completed
        case queued
        case running
        case other(String)
    }
}

extension Vercel.Runs.Object {
    public enum Source: Hashable, Sendable, JSON.Coded {
        indirect case config(Vercel.Runs.Object.Source.Config)
        indirect case platform(Vercel.Runs.Object.Source.Platform)
        case other(JSON)
    }
}

extension Vercel.Runs {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["checkId", "createdAt", "deploymentId", "id", "name", "ownerId", "source", "status", "timeout", "updatedAt"]) {
                    return .checkId(try Vercel.Runs.CheckId.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["createdAt", "deploymentId", "id", "name", "ownerId", "source", "status", "timeout", "updatedAt"]) {
                    return .object(try Vercel.Runs.Object.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .checkId(let value): try Vercel.Runs.CheckId.coder.json(value)
                case .object(let value): try Vercel.Runs.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Runs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckId: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        @Named("deploymentId")
        public var deploymentId: String
        public var id: String
        public var name: String
        @Named("ownerId")
        public var ownerId: String
        public var status: Vercel.Runs.CheckId.Status
        public var timeout: Double
        @Named("updatedAt")
        public var updatedAt: Double
        @Named("checkId")
        public var checkId: String
        public var source: Vercel.Runs.CheckId.Source
        public var blocks: Vercel.Runs.CheckId.Blocks?
        @Named("completedAt")
        public var completedAt: Double?
        public var conclusion: Vercel.Runs.CheckId.Conclusion?
        @Named("conclusionText")
        public var conclusionText: String?
        @Named("expectationRef")
        public var expectationRef: Vercel.ExpectationRef?
        @Named("expectationRevision")
        public var expectationRevision: Double?
        @Named("externalId")
        public var externalId: String?
        @Named("externalUrl")
        public var externalUrl: String?
        public var output: JSON?
        @Named("projectId")
        public var projectId: String?
        public var requires: Vercel.Runs.CheckId.Requires?
        @Named("startedAt")
        public var startedAt: Double?
        public var targets: [String]?
        @Named("taskSummary")
        public var taskSummary: Vercel.TaskSummary?

        public init(
            createdAt: Double,
            deploymentId: String,
            id: String,
            name: String,
            ownerId: String,
            status: Vercel.Runs.CheckId.Status,
            timeout: Double,
            updatedAt: Double,
            checkId: String,
            source: Vercel.Runs.CheckId.Source,
            blocks: Vercel.Runs.CheckId.Blocks? = nil,
            completedAt: Double? = nil,
            conclusion: Vercel.Runs.CheckId.Conclusion? = nil,
            conclusionText: String? = nil,
            expectationRef: Vercel.ExpectationRef? = nil,
            expectationRevision: Double? = nil,
            externalId: String? = nil,
            externalUrl: String? = nil,
            output: JSON? = nil,
            projectId: String? = nil,
            requires: Vercel.Runs.CheckId.Requires? = nil,
            startedAt: Double? = nil,
            targets: [String]? = nil,
            taskSummary: Vercel.TaskSummary? = nil
        ) {
            self.createdAt = createdAt
            self.deploymentId = deploymentId
            self.id = id
            self.name = name
            self.ownerId = ownerId
            self.status = status
            self.timeout = timeout
            self.updatedAt = updatedAt
            self.checkId = checkId
            self.source = source
            self.blocks = blocks
            self.completedAt = completedAt
            self.conclusion = conclusion
            self.conclusionText = conclusionText
            self.expectationRef = expectationRef
            self.expectationRevision = expectationRevision
            self.externalId = externalId
            self.externalUrl = externalUrl
            self.output = output
            self.projectId = projectId
            self.requires = requires
            self.startedAt = startedAt
            self.targets = targets
            self.taskSummary = taskSummary
        }
    }
}

extension Vercel.Runs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        @Named("deploymentId")
        public var deploymentId: String
        public var id: String
        public var name: String
        @Named("ownerId")
        public var ownerId: String
        public var status: Vercel.Runs.Object.Status
        public var timeout: Double
        @Named("updatedAt")
        public var updatedAt: Double
        public var source: Vercel.Runs.Object.Source
        public var blocks: Vercel.Runs.Object.Blocks?
        @Named("completedAt")
        public var completedAt: Double?
        public var conclusion: Vercel.Runs.Object.Conclusion?
        @Named("conclusionText")
        public var conclusionText: String?
        @Named("expectationRef")
        public var expectationRef: Vercel.ExpectationRef?
        @Named("expectationRevision")
        public var expectationRevision: Double?
        @Named("externalId")
        public var externalId: String?
        @Named("externalUrl")
        public var externalUrl: String?
        public var output: JSON?
        @Named("projectId")
        public var projectId: String?
        public var requires: Vercel.Runs.Object.Requires?
        @Named("startedAt")
        public var startedAt: Double?
        public var targets: [String]?
        @Named("taskSummary")
        public var taskSummary: Vercel.TaskSummary?

        public init(
            createdAt: Double,
            deploymentId: String,
            id: String,
            name: String,
            ownerId: String,
            status: Vercel.Runs.Object.Status,
            timeout: Double,
            updatedAt: Double,
            source: Vercel.Runs.Object.Source,
            blocks: Vercel.Runs.Object.Blocks? = nil,
            completedAt: Double? = nil,
            conclusion: Vercel.Runs.Object.Conclusion? = nil,
            conclusionText: String? = nil,
            expectationRef: Vercel.ExpectationRef? = nil,
            expectationRevision: Double? = nil,
            externalId: String? = nil,
            externalUrl: String? = nil,
            output: JSON? = nil,
            projectId: String? = nil,
            requires: Vercel.Runs.Object.Requires? = nil,
            startedAt: Double? = nil,
            targets: [String]? = nil,
            taskSummary: Vercel.TaskSummary? = nil
        ) {
            self.createdAt = createdAt
            self.deploymentId = deploymentId
            self.id = id
            self.name = name
            self.ownerId = ownerId
            self.status = status
            self.timeout = timeout
            self.updatedAt = updatedAt
            self.source = source
            self.blocks = blocks
            self.completedAt = completedAt
            self.conclusion = conclusion
            self.conclusionText = conclusionText
            self.expectationRef = expectationRef
            self.expectationRevision = expectationRevision
            self.externalId = externalId
            self.externalUrl = externalUrl
            self.output = output
            self.projectId = projectId
            self.requires = requires
            self.startedAt = startedAt
            self.targets = targets
            self.taskSummary = taskSummary
        }
    }
}
