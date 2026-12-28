public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Vercel_Types

extension VercelContracts9.V2.Deployments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CheckRuns: CheckRuns.Interface, Sendable {
        public protocol Interface {
            func list(deploymentId: String, _ query: VercelContracts9.V2.Deployments.CheckRuns.Request.ListQuery) async throws(Vercel.Failure) -> VercelContracts9.V2.Deployments.CheckRuns.Reply.List
            func create(
                deploymentId: String,
                _ query: VercelContracts9.V2.Deployments.CheckRuns.Request.CreateQuery,
                _ request: VercelContracts9.V2.Deployments.CheckRuns.Request.Create
            ) async throws(Vercel.Failure) -> VercelContracts9.V2.Deployments.CheckRuns.Reply.Create
            func get(
                deploymentId: String,
                checkRunId: String,
                _ query: VercelContracts9.V2.Deployments.CheckRuns.Request.GetQuery
            ) async throws(Vercel.Failure) -> VercelContracts9.V2.Deployments.CheckRuns.Reply.Get
            func update(
                deploymentId: String,
                checkRunId: String,
                _ query: VercelContracts9.V2.Deployments.CheckRuns.Request.UpdateQuery,
                _ request: VercelContracts9.V2.Deployments.CheckRuns.Request.Update
            ) async throws(Vercel.Failure) -> VercelContracts9.V2.Deployments.CheckRuns.Reply.Update
        }
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns: HTTP.Interface {}

extension VercelContracts9.V2.Deployments.CheckRuns.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/deployments"
        \.deploymentId
        "check-runs"
        HTTP.Query.form(VercelContracts9.V2.Deployments.CheckRuns.Request.ListQuery.self)
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/deployments"
        \.deploymentId
        "check-runs"
        HTTP.Query.form(VercelContracts9.V2.Deployments.CheckRuns.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts9.V2.Deployments.CheckRuns.Request.Create.self)
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/deployments"
        \.deploymentId
        "check-runs"
        \.checkRunId
        HTTP.Query.form(VercelContracts9.V2.Deployments.CheckRuns.Request.GetQuery.self)
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v2/deployments"
        \.deploymentId
        "check-runs"
        \.checkRunId
        HTTP.Query.form(VercelContracts9.V2.Deployments.CheckRuns.Request.UpdateQuery.self)
        HTTP.Body.json(VercelContracts9.V2.Deployments.CheckRuns.Request.Update.self)
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns {
    public enum Request {}
}

extension VercelContracts9.V2.Deployments.CheckRuns.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Request {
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

extension VercelContracts9.V2.Deployments.CheckRuns.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("checkId")
        public var checkId: String

        public init(checkId: String) {
            self.checkId = checkId
        }
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Request {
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

extension VercelContracts9.V2.Deployments.CheckRuns.Request {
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

extension VercelContracts9.V2.Deployments.CheckRuns.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("externalId")
        public var externalId: String?
        @Named("externalUrl")
        public var externalUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var status: VercelContracts9.V2.Deployments.CheckRuns.Request.Update.Status?
        public var output: JSON?
        @Named("completedAt")
        public var completedAt: Double?
        public var conclusion: VercelContracts9.V2.Deployments.CheckRuns.Request.Update.Conclusion?
        @Named("conclusionText")
        public var conclusionText: String?

        public init(
            externalId: String? = nil,
            externalUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            status: VercelContracts9.V2.Deployments.CheckRuns.Request.Update.Status? = nil,
            output: JSON? = nil,
            completedAt: Double? = nil,
            conclusion: VercelContracts9.V2.Deployments.CheckRuns.Request.Update.Conclusion? = nil,
            conclusionText: String? = nil
        ) {
            self.externalId = externalId
            self.externalUrl = externalUrl
            self.status = status
            self.output = output
            self.completedAt = completedAt
            self.conclusion = conclusion
            self.conclusionText = conclusionText
        }
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns {
    public enum Reply {}
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var runs: [VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs]

        public init(runs: [VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs]) {
            self.runs = runs
        }
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply {
    public enum Create: Hashable, Sendable, JSON.Coded {
        indirect case checkId(VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId)
        indirect case object(VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.Object)
        case other(JSON)
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply {
    public enum Get: Hashable, Sendable, JSON.Coded {
        indirect case checkId(VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId)
        indirect case object(VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.Object)
        case other(JSON)
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply {
    public enum Update: Hashable, Sendable, JSON.Coded {
        indirect case checkId(VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId)
        indirect case object(VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.Object)
        case other(JSON)
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Blocks {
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

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Conclusion {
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

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Requires {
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

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Status {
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

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.Integration.Kind {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.Integration {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integration
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.Webhook.Kind {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.Webhook {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webhook
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.GitProvider.Kind {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.GitProvider.Provider {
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

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.GitProvider {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gitProvider = "git-provider"
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.GitProvider {
    public enum Provider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bitbucket
        case github
        case gitlab
        case other(String)
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.Object.Origin {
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

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.Object {
    public enum Origin: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case api
        case platform
        case other(String)
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.Selection.Origin {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.Selection.SelectionValue.Invocation.Kind {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.Selection.SelectionValue.Invocation {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case invocation
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.Selection.SelectionValue.Deployment.Kind {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.Selection.SelectionValue.Deployment {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deployment
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.Selection.SelectionValue.Turborepo.Job {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.Selection.SelectionValue.Turborepo.Kind {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.Selection.SelectionValue.Turborepo {
    public enum Job: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case turborepo = "Turborepo"
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.Selection.SelectionValue.Turborepo {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case turborepo
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.Selection.SelectionValue {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["job"] == .string("Turborepo") && json["kind"] == .string("turborepo") {
                    return .turborepo(try VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.Selection.SelectionValue.Turborepo.coder.parse(json: json))
                }
                if json.isObject && json["kind"] == .string("invocation") {
                    return .invocation(try VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.Selection.SelectionValue.Invocation.coder.parse(json: json))
                }
                if json.isObject && json["kind"] == .string("deployment") {
                    return .deployment(try VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.Selection.SelectionValue.Deployment.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .invocation(let value): try VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.Selection.SelectionValue.Invocation.coder.json(value)
                case .deployment(let value): try VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.Selection.SelectionValue.Deployment.coder.json(value)
                case .turborepo(let value): try VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.Selection.SelectionValue.Turborepo.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.Selection.SelectionValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Invocation: Hashable, Sendable, JSON.Coded {
        public let kind: VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.Selection.SelectionValue.Invocation.Kind

        public init() {
            self.kind = .invocation
        }

        private init(kind: VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.Selection.SelectionValue.Invocation.Kind) {
            self.kind = kind
        }
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.Selection.SelectionValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Deployment: Hashable, Sendable, JSON.Coded {
        public let kind: VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.Selection.SelectionValue.Deployment.Kind

        public init() {
            self.kind = .deployment
        }

        private init(kind: VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.Selection.SelectionValue.Deployment.Kind) {
            self.kind = kind
        }
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.Selection.SelectionValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Turborepo: Hashable, Sendable, JSON.Coded {
        public var filters: [String]
        public let job: VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.Selection.SelectionValue.Turborepo.Job
        public let kind: VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.Selection.SelectionValue.Turborepo.Kind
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
            job: VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.Selection.SelectionValue.Turborepo.Job,
            kind: VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.Selection.SelectionValue.Turborepo.Kind,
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

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.Selection.SubKind {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.Selection {
    public enum Origin: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case api
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.Selection {
    public enum SelectionValue: Hashable, Sendable, JSON.Coded {
        indirect case invocation(VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.Selection.SelectionValue.Invocation)
        indirect case deployment(VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.Selection.SelectionValue.Deployment)
        indirect case turborepo(VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.Selection.SelectionValue.Turborepo)
        case other(JSON)
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.Selection {
    public enum SubKind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vercelCiCheck = "vercel-ci-check"
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["origin"] == .string("api") && json["subKind"] == .string("vercel-ci-check") {
                    return .selection(try VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.Selection.coder.parse(json: json))
                }
                if json.isObject && json["kind"] == .string("integration") {
                    return .integration(try VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.Integration.coder.parse(json: json))
                }
                if json.isObject && json["kind"] == .string("git-provider") {
                    return .gitProvider(try VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.GitProvider.coder.parse(json: json))
                }
                if json.isObject && json["kind"] == .string("webhook") {
                    return .webhook(try VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.Webhook.coder.parse(json: json))
                }
                if json.isObject { return .object(try VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integration(let value): try VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.Integration.coder.json(value)
                case .webhook(let value): try VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.Webhook.coder.json(value)
                case .gitProvider(let value): try VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.GitProvider.coder.json(value)
                case .object(let value): try VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.Object.coder.json(value)
                case .selection(let value): try VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.Selection.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Integration: Hashable, Sendable, JSON.Coded {
        @Named("integrationConfigurationId")
        public var integrationConfigurationId: String
        @Named("integrationId")
        public var integrationId: String
        public let kind: VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.Integration.Kind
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

        private init(
            integrationConfigurationId: String,
            integrationId: String,
            kind: VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.Integration.Kind,
            externalResourceId: String?,
            resourceId: String?
        ) {
            self.integrationConfigurationId = integrationConfigurationId
            self.integrationId = integrationId
            self.kind = kind
            self.externalResourceId = externalResourceId
            self.resourceId = resourceId
        }
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Webhook: Hashable, Sendable, JSON.Coded {
        public let kind: VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.Webhook.Kind
        @Named("webhookId")
        public var webhookId: String?

        public init(webhookId: String? = nil) {
            self.webhookId = webhookId
            self.kind = .webhook
        }

        private init(kind: VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.Webhook.Kind, webhookId: String?) {
            self.kind = kind
            self.webhookId = webhookId
        }
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GitProvider: Hashable, Sendable, JSON.Coded {
        @Named("externalCheckName")
        public var externalCheckName: String
        public let kind: VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.GitProvider.Kind
        public var provider: VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.GitProvider.Provider

        public init(externalCheckName: String, provider: VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.GitProvider.Provider) {
            self.externalCheckName = externalCheckName
            self.provider = provider
            self.kind = .gitProvider
        }

        private init(
            externalCheckName: String,
            kind: VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.GitProvider.Kind,
            provider: VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.GitProvider.Provider
        ) {
            self.externalCheckName = externalCheckName
            self.kind = kind
            self.provider = provider
        }
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var origin: VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.Object.Origin?
        @Named("subKind")
        public var subKind: String?

        public init(origin: VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.Object.Origin? = nil, subKind: String? = nil) {
            self.origin = origin
            self.subKind = subKind
        }
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Selection: Hashable, Sendable, JSON.Coded {
        public let origin: VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.Selection.Origin
        public var selection: VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.Selection.SelectionValue
        @Named("subKind")
        public let subKind: VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.Selection.SubKind

        public init(selection: VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.Selection.SelectionValue) {
            self.selection = selection
            self.origin = .api
            self.subKind = .vercelCiCheck
        }

        private init(
            origin: VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.Selection.Origin,
            selection: VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.Selection.SelectionValue,
            subKind: VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.Selection.SubKind
        ) {
            self.origin = origin
            self.selection = selection
            self.subKind = subKind
        }
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId {
    public enum Blocks: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case buildStart
        case deploymentAlias
        case deploymentPromotion
        case deploymentStart
        case none
        case other(String)
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId {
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

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExpectationRef: Hashable, Sendable, JSON.Coded {
        @Named("invocationAttempt")
        public var invocationAttempt: Double
        @Named("invocationId")
        public var invocationId: String
        @Named("jobDefinitionId")
        public var jobDefinitionId: String
        @Named("jobRunAttempt")
        public var jobRunAttempt: Double

        public init(invocationAttempt: Double, invocationId: String, jobDefinitionId: String, jobRunAttempt: Double) {
            self.invocationAttempt = invocationAttempt
            self.invocationId = invocationId
            self.jobDefinitionId = jobDefinitionId
            self.jobRunAttempt = jobRunAttempt
        }
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId {
    public enum Requires: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case buildReady
        case deploymentUrl
        case none
        case other(String)
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case completed
        case queued
        case running
        case other(String)
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaskSummary: Hashable, Sendable, JSON.Coded {
        public var failed: Double
        public var pending: Double
        public var succeeded: Double
        public var total: Double

        public init(failed: Double, pending: Double, succeeded: Double, total: Double) {
            self.failed = failed
            self.pending = pending
            self.succeeded = succeeded
            self.total = total
        }
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId {
    public enum Source: Hashable, Sendable, JSON.Coded {
        indirect case integration(VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.Integration)
        indirect case webhook(VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.Webhook)
        indirect case gitProvider(VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.GitProvider)
        indirect case object(VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.Object)
        indirect case selection(VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source.Selection)
        case other(JSON)
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.Object.Blocks {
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

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.Object.Conclusion {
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

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.Object.Requires {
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

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.Object.Status {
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

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.Object.Source.Config.Origin {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.Object.Source.Config.SubKind {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.Object.Source.Config {
    public enum Origin: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case config
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.Object.Source.Config {
    public enum SubKind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vercelCi = "vercel-ci"
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.Object.Source.Platform.Origin {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.Object.Source.Platform.SubKind {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.Object.Source.Platform {
    public enum Origin: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case platform
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.Object.Source.Platform {
    public enum SubKind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vercelCiSentinel = "vercel-ci-sentinel"
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.Object.Source {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["origin"] == .string("config") && json["subKind"] == .string("vercel-ci") {
                    return .config(try VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.Object.Source.Config.coder.parse(json: json))
                }
                if json.isObject && json["origin"] == .string("platform") && json["subKind"] == .string("vercel-ci-sentinel") {
                    return .platform(try VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.Object.Source.Platform.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .config(let value): try VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.Object.Source.Config.coder.json(value)
                case .platform(let value): try VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.Object.Source.Platform.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.Object.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        @Named("invocationId")
        public var invocationId: String
        @Named("jobDefinitionId")
        public var jobDefinitionId: String
        public let origin: VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.Object.Source.Config.Origin
        @Named("subKind")
        public let subKind: VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.Object.Source.Config.SubKind
        @Named("invocationAttempt")
        public var invocationAttempt: Double?

        public init(invocationId: String, jobDefinitionId: String, invocationAttempt: Double? = nil) {
            self.invocationId = invocationId
            self.jobDefinitionId = jobDefinitionId
            self.invocationAttempt = invocationAttempt
            self.origin = .config
            self.subKind = .vercelCi
        }

        private init(
            invocationId: String,
            jobDefinitionId: String,
            origin: VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.Object.Source.Config.Origin,
            subKind: VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.Object.Source.Config.SubKind,
            invocationAttempt: Double?
        ) {
            self.invocationId = invocationId
            self.jobDefinitionId = jobDefinitionId
            self.origin = origin
            self.subKind = subKind
            self.invocationAttempt = invocationAttempt
        }
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.Object.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Platform: Hashable, Sendable, JSON.Coded {
        public let origin: VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.Object.Source.Platform.Origin
        @Named("subKind")
        public let subKind: VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.Object.Source.Platform.SubKind

        public init() {
            self.origin = .platform
            self.subKind = .vercelCiSentinel
        }

        private init(
            origin: VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.Object.Source.Platform.Origin,
            subKind: VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.Object.Source.Platform.SubKind
        ) {
            self.origin = origin
            self.subKind = subKind
        }
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.Object {
    public enum Blocks: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case buildStart
        case deploymentAlias
        case deploymentPromotion
        case deploymentStart
        case none
        case other(String)
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.Object {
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

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExpectationRef: Hashable, Sendable, JSON.Coded {
        @Named("invocationAttempt")
        public var invocationAttempt: Double
        @Named("invocationId")
        public var invocationId: String
        @Named("jobDefinitionId")
        public var jobDefinitionId: String
        @Named("jobRunAttempt")
        public var jobRunAttempt: Double

        public init(invocationAttempt: Double, invocationId: String, jobDefinitionId: String, jobRunAttempt: Double) {
            self.invocationAttempt = invocationAttempt
            self.invocationId = invocationId
            self.jobDefinitionId = jobDefinitionId
            self.jobRunAttempt = jobRunAttempt
        }
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.Object {
    public enum Requires: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case buildReady
        case deploymentUrl
        case none
        case other(String)
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.Object {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case completed
        case queued
        case running
        case other(String)
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaskSummary: Hashable, Sendable, JSON.Coded {
        public var failed: Double
        public var pending: Double
        public var succeeded: Double
        public var total: Double

        public init(failed: Double, pending: Double, succeeded: Double, total: Double) {
            self.failed = failed
            self.pending = pending
            self.succeeded = succeeded
            self.total = total
        }
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.Object {
    public enum Source: Hashable, Sendable, JSON.Coded {
        indirect case config(VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.Object.Source.Config)
        indirect case platform(VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.Object.Source.Platform)
        case other(JSON)
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["checkId", "createdAt", "deploymentId", "id", "name", "ownerId", "source", "status", "timeout", "updatedAt"]) {
                    return .checkId(try VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["createdAt", "deploymentId", "id", "name", "ownerId", "source", "status", "timeout", "updatedAt"]) {
                    return .object(try VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.Object.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .checkId(let value): try VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.coder.json(value)
                case .object(let value): try VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs {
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
        public var status: VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Status
        public var timeout: Double
        @Named("updatedAt")
        public var updatedAt: Double
        @Named("checkId")
        public var checkId: String
        public var source: VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source
        public var blocks: VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Blocks?
        @Named("completedAt")
        public var completedAt: Double?
        public var conclusion: VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Conclusion?
        @Named("conclusionText")
        public var conclusionText: String?
        @Named("expectationRef")
        public var expectationRef: VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.ExpectationRef?
        @Named("expectationRevision")
        public var expectationRevision: Double?
        @Named("externalId")
        public var externalId: String?
        @Named("externalUrl")
        public var externalUrl: String?
        public var output: JSON?
        @Named("projectId")
        public var projectId: String?
        public var requires: VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Requires?
        @Named("startedAt")
        public var startedAt: Double?
        public var targets: [String]?
        @Named("taskSummary")
        public var taskSummary: VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.TaskSummary?

        public init(
            createdAt: Double,
            deploymentId: String,
            id: String,
            name: String,
            ownerId: String,
            status: VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Status,
            timeout: Double,
            updatedAt: Double,
            checkId: String,
            source: VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Source,
            blocks: VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Blocks? = nil,
            completedAt: Double? = nil,
            conclusion: VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Conclusion? = nil,
            conclusionText: String? = nil,
            expectationRef: VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.ExpectationRef? = nil,
            expectationRevision: Double? = nil,
            externalId: String? = nil,
            externalUrl: String? = nil,
            output: JSON? = nil,
            projectId: String? = nil,
            requires: VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.Requires? = nil,
            startedAt: Double? = nil,
            targets: [String]? = nil,
            taskSummary: VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId.TaskSummary? = nil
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

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs {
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
        public var status: VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.Object.Status
        public var timeout: Double
        @Named("updatedAt")
        public var updatedAt: Double
        public var source: VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.Object.Source
        public var blocks: VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.Object.Blocks?
        @Named("completedAt")
        public var completedAt: Double?
        public var conclusion: VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.Object.Conclusion?
        @Named("conclusionText")
        public var conclusionText: String?
        @Named("expectationRef")
        public var expectationRef: VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.Object.ExpectationRef?
        @Named("expectationRevision")
        public var expectationRevision: Double?
        @Named("externalId")
        public var externalId: String?
        @Named("externalUrl")
        public var externalUrl: String?
        public var output: JSON?
        @Named("projectId")
        public var projectId: String?
        public var requires: VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.Object.Requires?
        @Named("startedAt")
        public var startedAt: Double?
        public var targets: [String]?
        @Named("taskSummary")
        public var taskSummary: VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.Object.TaskSummary?

        public init(
            createdAt: Double,
            deploymentId: String,
            id: String,
            name: String,
            ownerId: String,
            status: VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.Object.Status,
            timeout: Double,
            updatedAt: Double,
            source: VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.Object.Source,
            blocks: VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.Object.Blocks? = nil,
            completedAt: Double? = nil,
            conclusion: VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.Object.Conclusion? = nil,
            conclusionText: String? = nil,
            expectationRef: VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.Object.ExpectationRef? = nil,
            expectationRevision: Double? = nil,
            externalId: String? = nil,
            externalUrl: String? = nil,
            output: JSON? = nil,
            projectId: String? = nil,
            requires: VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.Object.Requires? = nil,
            startedAt: Double? = nil,
            targets: [String]? = nil,
            taskSummary: VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.Object.TaskSummary? = nil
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

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.List {
    public enum Runs: Hashable, Sendable, JSON.Coded {
        indirect case checkId(VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.CheckId)
        indirect case object(VercelContracts9.V2.Deployments.CheckRuns.Reply.List.Runs.Object)
        case other(JSON)
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Blocks {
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

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Conclusion {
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

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Requires {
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

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Status {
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

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.Integration.Kind {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.Integration {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integration
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.Webhook.Kind {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.Webhook {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webhook
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.GitProvider.Kind {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.GitProvider.Provider {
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

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.GitProvider {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gitProvider = "git-provider"
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.GitProvider {
    public enum Provider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bitbucket
        case github
        case gitlab
        case other(String)
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.Object.Origin {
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

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.Object {
    public enum Origin: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case api
        case platform
        case other(String)
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.Selection.Origin {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.Selection.SelectionValue.Invocation.Kind {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.Selection.SelectionValue.Invocation {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case invocation
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.Selection.SelectionValue.Deployment.Kind {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.Selection.SelectionValue.Deployment {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deployment
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.Selection.SelectionValue.Turborepo.Job {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.Selection.SelectionValue.Turborepo.Kind {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.Selection.SelectionValue.Turborepo {
    public enum Job: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case turborepo = "Turborepo"
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.Selection.SelectionValue.Turborepo {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case turborepo
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.Selection.SelectionValue {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["job"] == .string("Turborepo") && json["kind"] == .string("turborepo") {
                    return .turborepo(try VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.Selection.SelectionValue.Turborepo.coder.parse(json: json))
                }
                if json.isObject && json["kind"] == .string("invocation") {
                    return .invocation(try VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.Selection.SelectionValue.Invocation.coder.parse(json: json))
                }
                if json.isObject && json["kind"] == .string("deployment") {
                    return .deployment(try VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.Selection.SelectionValue.Deployment.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .invocation(let value): try VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.Selection.SelectionValue.Invocation.coder.json(value)
                case .deployment(let value): try VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.Selection.SelectionValue.Deployment.coder.json(value)
                case .turborepo(let value): try VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.Selection.SelectionValue.Turborepo.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.Selection.SelectionValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Invocation: Hashable, Sendable, JSON.Coded {
        public let kind: VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.Selection.SelectionValue.Invocation.Kind

        public init() {
            self.kind = .invocation
        }

        private init(kind: VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.Selection.SelectionValue.Invocation.Kind) {
            self.kind = kind
        }
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.Selection.SelectionValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Deployment: Hashable, Sendable, JSON.Coded {
        public let kind: VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.Selection.SelectionValue.Deployment.Kind

        public init() {
            self.kind = .deployment
        }

        private init(kind: VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.Selection.SelectionValue.Deployment.Kind) {
            self.kind = kind
        }
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.Selection.SelectionValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Turborepo: Hashable, Sendable, JSON.Coded {
        public var filters: [String]
        public let job: VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.Selection.SelectionValue.Turborepo.Job
        public let kind: VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.Selection.SelectionValue.Turborepo.Kind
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
            job: VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.Selection.SelectionValue.Turborepo.Job,
            kind: VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.Selection.SelectionValue.Turborepo.Kind,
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

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.Selection.SubKind {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.Selection {
    public enum Origin: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case api
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.Selection {
    public enum SelectionValue: Hashable, Sendable, JSON.Coded {
        indirect case invocation(VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.Selection.SelectionValue.Invocation)
        indirect case deployment(VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.Selection.SelectionValue.Deployment)
        indirect case turborepo(VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.Selection.SelectionValue.Turborepo)
        case other(JSON)
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.Selection {
    public enum SubKind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vercelCiCheck = "vercel-ci-check"
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["origin"] == .string("api") && json["subKind"] == .string("vercel-ci-check") {
                    return .selection(try VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.Selection.coder.parse(json: json))
                }
                if json.isObject && json["kind"] == .string("integration") {
                    return .integration(try VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.Integration.coder.parse(json: json))
                }
                if json.isObject && json["kind"] == .string("git-provider") {
                    return .gitProvider(try VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.GitProvider.coder.parse(json: json))
                }
                if json.isObject && json["kind"] == .string("webhook") { return .webhook(try VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.Webhook.coder.parse(json: json)) }
                if json.isObject { return .object(try VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integration(let value): try VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.Integration.coder.json(value)
                case .webhook(let value): try VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.Webhook.coder.json(value)
                case .gitProvider(let value): try VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.GitProvider.coder.json(value)
                case .object(let value): try VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.Object.coder.json(value)
                case .selection(let value): try VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.Selection.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Integration: Hashable, Sendable, JSON.Coded {
        @Named("integrationConfigurationId")
        public var integrationConfigurationId: String
        @Named("integrationId")
        public var integrationId: String
        public let kind: VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.Integration.Kind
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

        private init(
            integrationConfigurationId: String,
            integrationId: String,
            kind: VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.Integration.Kind,
            externalResourceId: String?,
            resourceId: String?
        ) {
            self.integrationConfigurationId = integrationConfigurationId
            self.integrationId = integrationId
            self.kind = kind
            self.externalResourceId = externalResourceId
            self.resourceId = resourceId
        }
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Webhook: Hashable, Sendable, JSON.Coded {
        public let kind: VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.Webhook.Kind
        @Named("webhookId")
        public var webhookId: String?

        public init(webhookId: String? = nil) {
            self.webhookId = webhookId
            self.kind = .webhook
        }

        private init(kind: VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.Webhook.Kind, webhookId: String?) {
            self.kind = kind
            self.webhookId = webhookId
        }
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GitProvider: Hashable, Sendable, JSON.Coded {
        @Named("externalCheckName")
        public var externalCheckName: String
        public let kind: VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.GitProvider.Kind
        public var provider: VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.GitProvider.Provider

        public init(externalCheckName: String, provider: VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.GitProvider.Provider) {
            self.externalCheckName = externalCheckName
            self.provider = provider
            self.kind = .gitProvider
        }

        private init(
            externalCheckName: String,
            kind: VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.GitProvider.Kind,
            provider: VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.GitProvider.Provider
        ) {
            self.externalCheckName = externalCheckName
            self.kind = kind
            self.provider = provider
        }
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var origin: VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.Object.Origin?
        @Named("subKind")
        public var subKind: String?

        public init(origin: VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.Object.Origin? = nil, subKind: String? = nil) {
            self.origin = origin
            self.subKind = subKind
        }
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Selection: Hashable, Sendable, JSON.Coded {
        public let origin: VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.Selection.Origin
        public var selection: VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.Selection.SelectionValue
        @Named("subKind")
        public let subKind: VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.Selection.SubKind

        public init(selection: VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.Selection.SelectionValue) {
            self.selection = selection
            self.origin = .api
            self.subKind = .vercelCiCheck
        }

        private init(
            origin: VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.Selection.Origin,
            selection: VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.Selection.SelectionValue,
            subKind: VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.Selection.SubKind
        ) {
            self.origin = origin
            self.selection = selection
            self.subKind = subKind
        }
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId {
    public enum Blocks: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case buildStart
        case deploymentAlias
        case deploymentPromotion
        case deploymentStart
        case none
        case other(String)
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId {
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

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExpectationRef: Hashable, Sendable, JSON.Coded {
        @Named("invocationAttempt")
        public var invocationAttempt: Double
        @Named("invocationId")
        public var invocationId: String
        @Named("jobDefinitionId")
        public var jobDefinitionId: String
        @Named("jobRunAttempt")
        public var jobRunAttempt: Double

        public init(invocationAttempt: Double, invocationId: String, jobDefinitionId: String, jobRunAttempt: Double) {
            self.invocationAttempt = invocationAttempt
            self.invocationId = invocationId
            self.jobDefinitionId = jobDefinitionId
            self.jobRunAttempt = jobRunAttempt
        }
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId {
    public enum Requires: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case buildReady
        case deploymentUrl
        case none
        case other(String)
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case completed
        case queued
        case running
        case other(String)
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaskSummary: Hashable, Sendable, JSON.Coded {
        public var failed: Double
        public var pending: Double
        public var succeeded: Double
        public var total: Double

        public init(failed: Double, pending: Double, succeeded: Double, total: Double) {
            self.failed = failed
            self.pending = pending
            self.succeeded = succeeded
            self.total = total
        }
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId {
    public enum Source: Hashable, Sendable, JSON.Coded {
        indirect case integration(VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.Integration)
        indirect case webhook(VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.Webhook)
        indirect case gitProvider(VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.GitProvider)
        indirect case object(VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.Object)
        indirect case selection(VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source.Selection)
        case other(JSON)
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.Object.Blocks {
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

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.Object.Conclusion {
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

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.Object.Requires {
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

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.Object.Status {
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

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.Object.Source.Config.Origin {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.Object.Source.Config.SubKind {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.Object.Source.Config {
    public enum Origin: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case config
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.Object.Source.Config {
    public enum SubKind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vercelCi = "vercel-ci"
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.Object.Source.Platform.Origin {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.Object.Source.Platform.SubKind {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.Object.Source.Platform {
    public enum Origin: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case platform
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.Object.Source.Platform {
    public enum SubKind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vercelCiSentinel = "vercel-ci-sentinel"
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.Object.Source {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["origin"] == .string("config") && json["subKind"] == .string("vercel-ci") {
                    return .config(try VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.Object.Source.Config.coder.parse(json: json))
                }
                if json.isObject && json["origin"] == .string("platform") && json["subKind"] == .string("vercel-ci-sentinel") {
                    return .platform(try VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.Object.Source.Platform.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .config(let value): try VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.Object.Source.Config.coder.json(value)
                case .platform(let value): try VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.Object.Source.Platform.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.Object.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        @Named("invocationId")
        public var invocationId: String
        @Named("jobDefinitionId")
        public var jobDefinitionId: String
        public let origin: VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.Object.Source.Config.Origin
        @Named("subKind")
        public let subKind: VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.Object.Source.Config.SubKind
        @Named("invocationAttempt")
        public var invocationAttempt: Double?

        public init(invocationId: String, jobDefinitionId: String, invocationAttempt: Double? = nil) {
            self.invocationId = invocationId
            self.jobDefinitionId = jobDefinitionId
            self.invocationAttempt = invocationAttempt
            self.origin = .config
            self.subKind = .vercelCi
        }

        private init(
            invocationId: String,
            jobDefinitionId: String,
            origin: VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.Object.Source.Config.Origin,
            subKind: VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.Object.Source.Config.SubKind,
            invocationAttempt: Double?
        ) {
            self.invocationId = invocationId
            self.jobDefinitionId = jobDefinitionId
            self.origin = origin
            self.subKind = subKind
            self.invocationAttempt = invocationAttempt
        }
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.Object.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Platform: Hashable, Sendable, JSON.Coded {
        public let origin: VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.Object.Source.Platform.Origin
        @Named("subKind")
        public let subKind: VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.Object.Source.Platform.SubKind

        public init() {
            self.origin = .platform
            self.subKind = .vercelCiSentinel
        }

        private init(
            origin: VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.Object.Source.Platform.Origin,
            subKind: VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.Object.Source.Platform.SubKind
        ) {
            self.origin = origin
            self.subKind = subKind
        }
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.Object {
    public enum Blocks: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case buildStart
        case deploymentAlias
        case deploymentPromotion
        case deploymentStart
        case none
        case other(String)
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.Object {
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

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExpectationRef: Hashable, Sendable, JSON.Coded {
        @Named("invocationAttempt")
        public var invocationAttempt: Double
        @Named("invocationId")
        public var invocationId: String
        @Named("jobDefinitionId")
        public var jobDefinitionId: String
        @Named("jobRunAttempt")
        public var jobRunAttempt: Double

        public init(invocationAttempt: Double, invocationId: String, jobDefinitionId: String, jobRunAttempt: Double) {
            self.invocationAttempt = invocationAttempt
            self.invocationId = invocationId
            self.jobDefinitionId = jobDefinitionId
            self.jobRunAttempt = jobRunAttempt
        }
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.Object {
    public enum Requires: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case buildReady
        case deploymentUrl
        case none
        case other(String)
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.Object {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case completed
        case queued
        case running
        case other(String)
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaskSummary: Hashable, Sendable, JSON.Coded {
        public var failed: Double
        public var pending: Double
        public var succeeded: Double
        public var total: Double

        public init(failed: Double, pending: Double, succeeded: Double, total: Double) {
            self.failed = failed
            self.pending = pending
            self.succeeded = succeeded
            self.total = total
        }
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.Object {
    public enum Source: Hashable, Sendable, JSON.Coded {
        indirect case config(VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.Object.Source.Config)
        indirect case platform(VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.Object.Source.Platform)
        case other(JSON)
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Create {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["checkId", "createdAt", "deploymentId", "id", "name", "ownerId", "source", "status", "timeout", "updatedAt"]) {
                    return .checkId(try VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["createdAt", "deploymentId", "id", "name", "ownerId", "source", "status", "timeout", "updatedAt"]) {
                    return .object(try VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.Object.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .checkId(let value): try VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.coder.json(value)
                case .object(let value): try VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Create {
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
        public var status: VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Status
        public var timeout: Double
        @Named("updatedAt")
        public var updatedAt: Double
        @Named("checkId")
        public var checkId: String
        public var source: VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source
        public var blocks: VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Blocks?
        @Named("completedAt")
        public var completedAt: Double?
        public var conclusion: VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Conclusion?
        @Named("conclusionText")
        public var conclusionText: String?
        @Named("expectationRef")
        public var expectationRef: VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.ExpectationRef?
        @Named("expectationRevision")
        public var expectationRevision: Double?
        @Named("externalId")
        public var externalId: String?
        @Named("externalUrl")
        public var externalUrl: String?
        public var output: JSON?
        @Named("projectId")
        public var projectId: String?
        public var requires: VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Requires?
        @Named("startedAt")
        public var startedAt: Double?
        public var targets: [String]?
        @Named("taskSummary")
        public var taskSummary: VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.TaskSummary?

        public init(
            createdAt: Double,
            deploymentId: String,
            id: String,
            name: String,
            ownerId: String,
            status: VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Status,
            timeout: Double,
            updatedAt: Double,
            checkId: String,
            source: VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Source,
            blocks: VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Blocks? = nil,
            completedAt: Double? = nil,
            conclusion: VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Conclusion? = nil,
            conclusionText: String? = nil,
            expectationRef: VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.ExpectationRef? = nil,
            expectationRevision: Double? = nil,
            externalId: String? = nil,
            externalUrl: String? = nil,
            output: JSON? = nil,
            projectId: String? = nil,
            requires: VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.Requires? = nil,
            startedAt: Double? = nil,
            targets: [String]? = nil,
            taskSummary: VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.CheckId.TaskSummary? = nil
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

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Create {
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
        public var status: VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.Object.Status
        public var timeout: Double
        @Named("updatedAt")
        public var updatedAt: Double
        public var source: VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.Object.Source
        public var blocks: VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.Object.Blocks?
        @Named("completedAt")
        public var completedAt: Double?
        public var conclusion: VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.Object.Conclusion?
        @Named("conclusionText")
        public var conclusionText: String?
        @Named("expectationRef")
        public var expectationRef: VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.Object.ExpectationRef?
        @Named("expectationRevision")
        public var expectationRevision: Double?
        @Named("externalId")
        public var externalId: String?
        @Named("externalUrl")
        public var externalUrl: String?
        public var output: JSON?
        @Named("projectId")
        public var projectId: String?
        public var requires: VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.Object.Requires?
        @Named("startedAt")
        public var startedAt: Double?
        public var targets: [String]?
        @Named("taskSummary")
        public var taskSummary: VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.Object.TaskSummary?

        public init(
            createdAt: Double,
            deploymentId: String,
            id: String,
            name: String,
            ownerId: String,
            status: VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.Object.Status,
            timeout: Double,
            updatedAt: Double,
            source: VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.Object.Source,
            blocks: VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.Object.Blocks? = nil,
            completedAt: Double? = nil,
            conclusion: VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.Object.Conclusion? = nil,
            conclusionText: String? = nil,
            expectationRef: VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.Object.ExpectationRef? = nil,
            expectationRevision: Double? = nil,
            externalId: String? = nil,
            externalUrl: String? = nil,
            output: JSON? = nil,
            projectId: String? = nil,
            requires: VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.Object.Requires? = nil,
            startedAt: Double? = nil,
            targets: [String]? = nil,
            taskSummary: VercelContracts9.V2.Deployments.CheckRuns.Reply.Create.Object.TaskSummary? = nil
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

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Blocks {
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

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Conclusion {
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

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Requires {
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

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Status {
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

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.Integration.Kind {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.Integration {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integration
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.Webhook.Kind {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.Webhook {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webhook
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.GitProvider.Kind {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.GitProvider.Provider {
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

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.GitProvider {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gitProvider = "git-provider"
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.GitProvider {
    public enum Provider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bitbucket
        case github
        case gitlab
        case other(String)
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.Object.Origin {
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

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.Object {
    public enum Origin: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case api
        case platform
        case other(String)
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.Selection.Origin {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.Selection.SelectionValue.Invocation.Kind {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.Selection.SelectionValue.Invocation {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case invocation
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.Selection.SelectionValue.Deployment.Kind {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.Selection.SelectionValue.Deployment {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deployment
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.Selection.SelectionValue.Turborepo.Job {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.Selection.SelectionValue.Turborepo.Kind {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.Selection.SelectionValue.Turborepo {
    public enum Job: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case turborepo = "Turborepo"
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.Selection.SelectionValue.Turborepo {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case turborepo
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.Selection.SelectionValue {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["job"] == .string("Turborepo") && json["kind"] == .string("turborepo") {
                    return .turborepo(try VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.Selection.SelectionValue.Turborepo.coder.parse(json: json))
                }
                if json.isObject && json["kind"] == .string("invocation") {
                    return .invocation(try VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.Selection.SelectionValue.Invocation.coder.parse(json: json))
                }
                if json.isObject && json["kind"] == .string("deployment") {
                    return .deployment(try VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.Selection.SelectionValue.Deployment.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .invocation(let value): try VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.Selection.SelectionValue.Invocation.coder.json(value)
                case .deployment(let value): try VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.Selection.SelectionValue.Deployment.coder.json(value)
                case .turborepo(let value): try VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.Selection.SelectionValue.Turborepo.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.Selection.SelectionValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Invocation: Hashable, Sendable, JSON.Coded {
        public let kind: VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.Selection.SelectionValue.Invocation.Kind

        public init() {
            self.kind = .invocation
        }

        private init(kind: VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.Selection.SelectionValue.Invocation.Kind) {
            self.kind = kind
        }
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.Selection.SelectionValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Deployment: Hashable, Sendable, JSON.Coded {
        public let kind: VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.Selection.SelectionValue.Deployment.Kind

        public init() {
            self.kind = .deployment
        }

        private init(kind: VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.Selection.SelectionValue.Deployment.Kind) {
            self.kind = kind
        }
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.Selection.SelectionValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Turborepo: Hashable, Sendable, JSON.Coded {
        public var filters: [String]
        public let job: VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.Selection.SelectionValue.Turborepo.Job
        public let kind: VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.Selection.SelectionValue.Turborepo.Kind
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
            job: VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.Selection.SelectionValue.Turborepo.Job,
            kind: VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.Selection.SelectionValue.Turborepo.Kind,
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

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.Selection.SubKind {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.Selection {
    public enum Origin: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case api
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.Selection {
    public enum SelectionValue: Hashable, Sendable, JSON.Coded {
        indirect case invocation(VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.Selection.SelectionValue.Invocation)
        indirect case deployment(VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.Selection.SelectionValue.Deployment)
        indirect case turborepo(VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.Selection.SelectionValue.Turborepo)
        case other(JSON)
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.Selection {
    public enum SubKind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vercelCiCheck = "vercel-ci-check"
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["origin"] == .string("api") && json["subKind"] == .string("vercel-ci-check") {
                    return .selection(try VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.Selection.coder.parse(json: json))
                }
                if json.isObject && json["kind"] == .string("integration") {
                    return .integration(try VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.Integration.coder.parse(json: json))
                }
                if json.isObject && json["kind"] == .string("git-provider") {
                    return .gitProvider(try VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.GitProvider.coder.parse(json: json))
                }
                if json.isObject && json["kind"] == .string("webhook") { return .webhook(try VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.Webhook.coder.parse(json: json)) }
                if json.isObject { return .object(try VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integration(let value): try VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.Integration.coder.json(value)
                case .webhook(let value): try VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.Webhook.coder.json(value)
                case .gitProvider(let value): try VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.GitProvider.coder.json(value)
                case .object(let value): try VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.Object.coder.json(value)
                case .selection(let value): try VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.Selection.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Integration: Hashable, Sendable, JSON.Coded {
        @Named("integrationConfigurationId")
        public var integrationConfigurationId: String
        @Named("integrationId")
        public var integrationId: String
        public let kind: VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.Integration.Kind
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

        private init(
            integrationConfigurationId: String,
            integrationId: String,
            kind: VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.Integration.Kind,
            externalResourceId: String?,
            resourceId: String?
        ) {
            self.integrationConfigurationId = integrationConfigurationId
            self.integrationId = integrationId
            self.kind = kind
            self.externalResourceId = externalResourceId
            self.resourceId = resourceId
        }
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Webhook: Hashable, Sendable, JSON.Coded {
        public let kind: VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.Webhook.Kind
        @Named("webhookId")
        public var webhookId: String?

        public init(webhookId: String? = nil) {
            self.webhookId = webhookId
            self.kind = .webhook
        }

        private init(kind: VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.Webhook.Kind, webhookId: String?) {
            self.kind = kind
            self.webhookId = webhookId
        }
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GitProvider: Hashable, Sendable, JSON.Coded {
        @Named("externalCheckName")
        public var externalCheckName: String
        public let kind: VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.GitProvider.Kind
        public var provider: VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.GitProvider.Provider

        public init(externalCheckName: String, provider: VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.GitProvider.Provider) {
            self.externalCheckName = externalCheckName
            self.provider = provider
            self.kind = .gitProvider
        }

        private init(
            externalCheckName: String,
            kind: VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.GitProvider.Kind,
            provider: VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.GitProvider.Provider
        ) {
            self.externalCheckName = externalCheckName
            self.kind = kind
            self.provider = provider
        }
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var origin: VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.Object.Origin?
        @Named("subKind")
        public var subKind: String?

        public init(origin: VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.Object.Origin? = nil, subKind: String? = nil) {
            self.origin = origin
            self.subKind = subKind
        }
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Selection: Hashable, Sendable, JSON.Coded {
        public let origin: VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.Selection.Origin
        public var selection: VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.Selection.SelectionValue
        @Named("subKind")
        public let subKind: VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.Selection.SubKind

        public init(selection: VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.Selection.SelectionValue) {
            self.selection = selection
            self.origin = .api
            self.subKind = .vercelCiCheck
        }

        private init(
            origin: VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.Selection.Origin,
            selection: VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.Selection.SelectionValue,
            subKind: VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.Selection.SubKind
        ) {
            self.origin = origin
            self.selection = selection
            self.subKind = subKind
        }
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId {
    public enum Blocks: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case buildStart
        case deploymentAlias
        case deploymentPromotion
        case deploymentStart
        case none
        case other(String)
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId {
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

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExpectationRef: Hashable, Sendable, JSON.Coded {
        @Named("invocationAttempt")
        public var invocationAttempt: Double
        @Named("invocationId")
        public var invocationId: String
        @Named("jobDefinitionId")
        public var jobDefinitionId: String
        @Named("jobRunAttempt")
        public var jobRunAttempt: Double

        public init(invocationAttempt: Double, invocationId: String, jobDefinitionId: String, jobRunAttempt: Double) {
            self.invocationAttempt = invocationAttempt
            self.invocationId = invocationId
            self.jobDefinitionId = jobDefinitionId
            self.jobRunAttempt = jobRunAttempt
        }
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId {
    public enum Requires: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case buildReady
        case deploymentUrl
        case none
        case other(String)
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case completed
        case queued
        case running
        case other(String)
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaskSummary: Hashable, Sendable, JSON.Coded {
        public var failed: Double
        public var pending: Double
        public var succeeded: Double
        public var total: Double

        public init(failed: Double, pending: Double, succeeded: Double, total: Double) {
            self.failed = failed
            self.pending = pending
            self.succeeded = succeeded
            self.total = total
        }
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId {
    public enum Source: Hashable, Sendable, JSON.Coded {
        indirect case integration(VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.Integration)
        indirect case webhook(VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.Webhook)
        indirect case gitProvider(VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.GitProvider)
        indirect case object(VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.Object)
        indirect case selection(VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source.Selection)
        case other(JSON)
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.Object.Blocks {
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

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.Object.Conclusion {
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

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.Object.Requires {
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

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.Object.Status {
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

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.Object.Source.Config.Origin {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.Object.Source.Config.SubKind {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.Object.Source.Config {
    public enum Origin: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case config
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.Object.Source.Config {
    public enum SubKind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vercelCi = "vercel-ci"
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.Object.Source.Platform.Origin {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.Object.Source.Platform.SubKind {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.Object.Source.Platform {
    public enum Origin: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case platform
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.Object.Source.Platform {
    public enum SubKind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vercelCiSentinel = "vercel-ci-sentinel"
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.Object.Source {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["origin"] == .string("config") && json["subKind"] == .string("vercel-ci") {
                    return .config(try VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.Object.Source.Config.coder.parse(json: json))
                }
                if json.isObject && json["origin"] == .string("platform") && json["subKind"] == .string("vercel-ci-sentinel") {
                    return .platform(try VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.Object.Source.Platform.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .config(let value): try VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.Object.Source.Config.coder.json(value)
                case .platform(let value): try VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.Object.Source.Platform.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.Object.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        @Named("invocationId")
        public var invocationId: String
        @Named("jobDefinitionId")
        public var jobDefinitionId: String
        public let origin: VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.Object.Source.Config.Origin
        @Named("subKind")
        public let subKind: VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.Object.Source.Config.SubKind
        @Named("invocationAttempt")
        public var invocationAttempt: Double?

        public init(invocationId: String, jobDefinitionId: String, invocationAttempt: Double? = nil) {
            self.invocationId = invocationId
            self.jobDefinitionId = jobDefinitionId
            self.invocationAttempt = invocationAttempt
            self.origin = .config
            self.subKind = .vercelCi
        }

        private init(
            invocationId: String,
            jobDefinitionId: String,
            origin: VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.Object.Source.Config.Origin,
            subKind: VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.Object.Source.Config.SubKind,
            invocationAttempt: Double?
        ) {
            self.invocationId = invocationId
            self.jobDefinitionId = jobDefinitionId
            self.origin = origin
            self.subKind = subKind
            self.invocationAttempt = invocationAttempt
        }
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.Object.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Platform: Hashable, Sendable, JSON.Coded {
        public let origin: VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.Object.Source.Platform.Origin
        @Named("subKind")
        public let subKind: VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.Object.Source.Platform.SubKind

        public init() {
            self.origin = .platform
            self.subKind = .vercelCiSentinel
        }

        private init(
            origin: VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.Object.Source.Platform.Origin,
            subKind: VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.Object.Source.Platform.SubKind
        ) {
            self.origin = origin
            self.subKind = subKind
        }
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.Object {
    public enum Blocks: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case buildStart
        case deploymentAlias
        case deploymentPromotion
        case deploymentStart
        case none
        case other(String)
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.Object {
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

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExpectationRef: Hashable, Sendable, JSON.Coded {
        @Named("invocationAttempt")
        public var invocationAttempt: Double
        @Named("invocationId")
        public var invocationId: String
        @Named("jobDefinitionId")
        public var jobDefinitionId: String
        @Named("jobRunAttempt")
        public var jobRunAttempt: Double

        public init(invocationAttempt: Double, invocationId: String, jobDefinitionId: String, jobRunAttempt: Double) {
            self.invocationAttempt = invocationAttempt
            self.invocationId = invocationId
            self.jobDefinitionId = jobDefinitionId
            self.jobRunAttempt = jobRunAttempt
        }
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.Object {
    public enum Requires: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case buildReady
        case deploymentUrl
        case none
        case other(String)
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.Object {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case completed
        case queued
        case running
        case other(String)
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaskSummary: Hashable, Sendable, JSON.Coded {
        public var failed: Double
        public var pending: Double
        public var succeeded: Double
        public var total: Double

        public init(failed: Double, pending: Double, succeeded: Double, total: Double) {
            self.failed = failed
            self.pending = pending
            self.succeeded = succeeded
            self.total = total
        }
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.Object {
    public enum Source: Hashable, Sendable, JSON.Coded {
        indirect case config(VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.Object.Source.Config)
        indirect case platform(VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.Object.Source.Platform)
        case other(JSON)
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Get {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["checkId", "createdAt", "deploymentId", "id", "name", "ownerId", "source", "status", "timeout", "updatedAt"]) {
                    return .checkId(try VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["createdAt", "deploymentId", "id", "name", "ownerId", "source", "status", "timeout", "updatedAt"]) {
                    return .object(try VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.Object.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .checkId(let value): try VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.coder.json(value)
                case .object(let value): try VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Get {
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
        public var status: VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Status
        public var timeout: Double
        @Named("updatedAt")
        public var updatedAt: Double
        @Named("checkId")
        public var checkId: String
        public var source: VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source
        public var blocks: VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Blocks?
        @Named("completedAt")
        public var completedAt: Double?
        public var conclusion: VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Conclusion?
        @Named("conclusionText")
        public var conclusionText: String?
        @Named("expectationRef")
        public var expectationRef: VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.ExpectationRef?
        @Named("expectationRevision")
        public var expectationRevision: Double?
        @Named("externalId")
        public var externalId: String?
        @Named("externalUrl")
        public var externalUrl: String?
        public var output: JSON?
        @Named("projectId")
        public var projectId: String?
        public var requires: VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Requires?
        @Named("startedAt")
        public var startedAt: Double?
        public var targets: [String]?
        @Named("taskSummary")
        public var taskSummary: VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.TaskSummary?

        public init(
            createdAt: Double,
            deploymentId: String,
            id: String,
            name: String,
            ownerId: String,
            status: VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Status,
            timeout: Double,
            updatedAt: Double,
            checkId: String,
            source: VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Source,
            blocks: VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Blocks? = nil,
            completedAt: Double? = nil,
            conclusion: VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Conclusion? = nil,
            conclusionText: String? = nil,
            expectationRef: VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.ExpectationRef? = nil,
            expectationRevision: Double? = nil,
            externalId: String? = nil,
            externalUrl: String? = nil,
            output: JSON? = nil,
            projectId: String? = nil,
            requires: VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.Requires? = nil,
            startedAt: Double? = nil,
            targets: [String]? = nil,
            taskSummary: VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.CheckId.TaskSummary? = nil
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

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Get {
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
        public var status: VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.Object.Status
        public var timeout: Double
        @Named("updatedAt")
        public var updatedAt: Double
        public var source: VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.Object.Source
        public var blocks: VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.Object.Blocks?
        @Named("completedAt")
        public var completedAt: Double?
        public var conclusion: VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.Object.Conclusion?
        @Named("conclusionText")
        public var conclusionText: String?
        @Named("expectationRef")
        public var expectationRef: VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.Object.ExpectationRef?
        @Named("expectationRevision")
        public var expectationRevision: Double?
        @Named("externalId")
        public var externalId: String?
        @Named("externalUrl")
        public var externalUrl: String?
        public var output: JSON?
        @Named("projectId")
        public var projectId: String?
        public var requires: VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.Object.Requires?
        @Named("startedAt")
        public var startedAt: Double?
        public var targets: [String]?
        @Named("taskSummary")
        public var taskSummary: VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.Object.TaskSummary?

        public init(
            createdAt: Double,
            deploymentId: String,
            id: String,
            name: String,
            ownerId: String,
            status: VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.Object.Status,
            timeout: Double,
            updatedAt: Double,
            source: VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.Object.Source,
            blocks: VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.Object.Blocks? = nil,
            completedAt: Double? = nil,
            conclusion: VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.Object.Conclusion? = nil,
            conclusionText: String? = nil,
            expectationRef: VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.Object.ExpectationRef? = nil,
            expectationRevision: Double? = nil,
            externalId: String? = nil,
            externalUrl: String? = nil,
            output: JSON? = nil,
            projectId: String? = nil,
            requires: VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.Object.Requires? = nil,
            startedAt: Double? = nil,
            targets: [String]? = nil,
            taskSummary: VercelContracts9.V2.Deployments.CheckRuns.Reply.Get.Object.TaskSummary? = nil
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

extension VercelContracts9.V2.Deployments.CheckRuns.Request.Update.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "queued": .queued
            case "running": .running
            case "completed": .completed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .queued: "queued"
        case .running: "running"
        case .completed: "completed"
        case .other(let value): value
        }
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Request.Update.Conclusion {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "canceled": .canceled
            case "skipped": .skipped
            case "timeout": .timeout
            case "failed": .failed
            case "neutral": .neutral
            case "succeeded": .succeeded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .canceled: "canceled"
        case .skipped: "skipped"
        case .timeout: "timeout"
        case .failed: "failed"
        case .neutral: "neutral"
        case .succeeded: "succeeded"
        case .other(let value): value
        }
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Request.Update {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case queued
        case running
        case completed
        case other(String)
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Request.Update {
    public enum Conclusion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case canceled
        case skipped
        case timeout
        case failed
        case neutral
        case succeeded
        case other(String)
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Blocks {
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

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Conclusion {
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

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Requires {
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

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Status {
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

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.Integration.Kind {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.Integration {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integration
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.Webhook.Kind {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.Webhook {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webhook
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.GitProvider.Kind {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.GitProvider.Provider {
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

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.GitProvider {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gitProvider = "git-provider"
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.GitProvider {
    public enum Provider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bitbucket
        case github
        case gitlab
        case other(String)
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.Object.Origin {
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

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.Object {
    public enum Origin: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case api
        case platform
        case other(String)
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.Selection.Origin {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.Selection.SelectionValue.Invocation.Kind {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.Selection.SelectionValue.Invocation {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case invocation
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.Selection.SelectionValue.Deployment.Kind {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.Selection.SelectionValue.Deployment {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deployment
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.Selection.SelectionValue.Turborepo.Job {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.Selection.SelectionValue.Turborepo.Kind {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.Selection.SelectionValue.Turborepo {
    public enum Job: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case turborepo = "Turborepo"
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.Selection.SelectionValue.Turborepo {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case turborepo
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.Selection.SelectionValue {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["job"] == .string("Turborepo") && json["kind"] == .string("turborepo") {
                    return .turborepo(try VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.Selection.SelectionValue.Turborepo.coder.parse(json: json))
                }
                if json.isObject && json["kind"] == .string("invocation") {
                    return .invocation(try VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.Selection.SelectionValue.Invocation.coder.parse(json: json))
                }
                if json.isObject && json["kind"] == .string("deployment") {
                    return .deployment(try VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.Selection.SelectionValue.Deployment.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .invocation(let value): try VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.Selection.SelectionValue.Invocation.coder.json(value)
                case .deployment(let value): try VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.Selection.SelectionValue.Deployment.coder.json(value)
                case .turborepo(let value): try VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.Selection.SelectionValue.Turborepo.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.Selection.SelectionValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Invocation: Hashable, Sendable, JSON.Coded {
        public let kind: VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.Selection.SelectionValue.Invocation.Kind

        public init() {
            self.kind = .invocation
        }

        private init(kind: VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.Selection.SelectionValue.Invocation.Kind) {
            self.kind = kind
        }
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.Selection.SelectionValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Deployment: Hashable, Sendable, JSON.Coded {
        public let kind: VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.Selection.SelectionValue.Deployment.Kind

        public init() {
            self.kind = .deployment
        }

        private init(kind: VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.Selection.SelectionValue.Deployment.Kind) {
            self.kind = kind
        }
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.Selection.SelectionValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Turborepo: Hashable, Sendable, JSON.Coded {
        public var filters: [String]
        public let job: VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.Selection.SelectionValue.Turborepo.Job
        public let kind: VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.Selection.SelectionValue.Turborepo.Kind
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
            job: VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.Selection.SelectionValue.Turborepo.Job,
            kind: VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.Selection.SelectionValue.Turborepo.Kind,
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

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.Selection.SubKind {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.Selection {
    public enum Origin: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case api
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.Selection {
    public enum SelectionValue: Hashable, Sendable, JSON.Coded {
        indirect case invocation(VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.Selection.SelectionValue.Invocation)
        indirect case deployment(VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.Selection.SelectionValue.Deployment)
        indirect case turborepo(VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.Selection.SelectionValue.Turborepo)
        case other(JSON)
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.Selection {
    public enum SubKind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vercelCiCheck = "vercel-ci-check"
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["origin"] == .string("api") && json["subKind"] == .string("vercel-ci-check") {
                    return .selection(try VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.Selection.coder.parse(json: json))
                }
                if json.isObject && json["kind"] == .string("integration") {
                    return .integration(try VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.Integration.coder.parse(json: json))
                }
                if json.isObject && json["kind"] == .string("git-provider") {
                    return .gitProvider(try VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.GitProvider.coder.parse(json: json))
                }
                if json.isObject && json["kind"] == .string("webhook") { return .webhook(try VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.Webhook.coder.parse(json: json)) }
                if json.isObject { return .object(try VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integration(let value): try VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.Integration.coder.json(value)
                case .webhook(let value): try VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.Webhook.coder.json(value)
                case .gitProvider(let value): try VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.GitProvider.coder.json(value)
                case .object(let value): try VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.Object.coder.json(value)
                case .selection(let value): try VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.Selection.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Integration: Hashable, Sendable, JSON.Coded {
        @Named("integrationConfigurationId")
        public var integrationConfigurationId: String
        @Named("integrationId")
        public var integrationId: String
        public let kind: VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.Integration.Kind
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

        private init(
            integrationConfigurationId: String,
            integrationId: String,
            kind: VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.Integration.Kind,
            externalResourceId: String?,
            resourceId: String?
        ) {
            self.integrationConfigurationId = integrationConfigurationId
            self.integrationId = integrationId
            self.kind = kind
            self.externalResourceId = externalResourceId
            self.resourceId = resourceId
        }
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Webhook: Hashable, Sendable, JSON.Coded {
        public let kind: VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.Webhook.Kind
        @Named("webhookId")
        public var webhookId: String?

        public init(webhookId: String? = nil) {
            self.webhookId = webhookId
            self.kind = .webhook
        }

        private init(kind: VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.Webhook.Kind, webhookId: String?) {
            self.kind = kind
            self.webhookId = webhookId
        }
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GitProvider: Hashable, Sendable, JSON.Coded {
        @Named("externalCheckName")
        public var externalCheckName: String
        public let kind: VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.GitProvider.Kind
        public var provider: VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.GitProvider.Provider

        public init(externalCheckName: String, provider: VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.GitProvider.Provider) {
            self.externalCheckName = externalCheckName
            self.provider = provider
            self.kind = .gitProvider
        }

        private init(
            externalCheckName: String,
            kind: VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.GitProvider.Kind,
            provider: VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.GitProvider.Provider
        ) {
            self.externalCheckName = externalCheckName
            self.kind = kind
            self.provider = provider
        }
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var origin: VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.Object.Origin?
        @Named("subKind")
        public var subKind: String?

        public init(origin: VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.Object.Origin? = nil, subKind: String? = nil) {
            self.origin = origin
            self.subKind = subKind
        }
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Selection: Hashable, Sendable, JSON.Coded {
        public let origin: VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.Selection.Origin
        public var selection: VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.Selection.SelectionValue
        @Named("subKind")
        public let subKind: VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.Selection.SubKind

        public init(selection: VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.Selection.SelectionValue) {
            self.selection = selection
            self.origin = .api
            self.subKind = .vercelCiCheck
        }

        private init(
            origin: VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.Selection.Origin,
            selection: VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.Selection.SelectionValue,
            subKind: VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.Selection.SubKind
        ) {
            self.origin = origin
            self.selection = selection
            self.subKind = subKind
        }
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId {
    public enum Blocks: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case buildStart
        case deploymentAlias
        case deploymentPromotion
        case deploymentStart
        case none
        case other(String)
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId {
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

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExpectationRef: Hashable, Sendable, JSON.Coded {
        @Named("invocationAttempt")
        public var invocationAttempt: Double
        @Named("invocationId")
        public var invocationId: String
        @Named("jobDefinitionId")
        public var jobDefinitionId: String
        @Named("jobRunAttempt")
        public var jobRunAttempt: Double

        public init(invocationAttempt: Double, invocationId: String, jobDefinitionId: String, jobRunAttempt: Double) {
            self.invocationAttempt = invocationAttempt
            self.invocationId = invocationId
            self.jobDefinitionId = jobDefinitionId
            self.jobRunAttempt = jobRunAttempt
        }
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId {
    public enum Requires: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case buildReady
        case deploymentUrl
        case none
        case other(String)
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case completed
        case queued
        case running
        case other(String)
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaskSummary: Hashable, Sendable, JSON.Coded {
        public var failed: Double
        public var pending: Double
        public var succeeded: Double
        public var total: Double

        public init(failed: Double, pending: Double, succeeded: Double, total: Double) {
            self.failed = failed
            self.pending = pending
            self.succeeded = succeeded
            self.total = total
        }
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId {
    public enum Source: Hashable, Sendable, JSON.Coded {
        indirect case integration(VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.Integration)
        indirect case webhook(VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.Webhook)
        indirect case gitProvider(VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.GitProvider)
        indirect case object(VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.Object)
        indirect case selection(VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source.Selection)
        case other(JSON)
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.Object.Blocks {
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

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.Object.Conclusion {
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

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.Object.Requires {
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

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.Object.Status {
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

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.Object.Source.Config.Origin {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.Object.Source.Config.SubKind {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.Object.Source.Config {
    public enum Origin: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case config
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.Object.Source.Config {
    public enum SubKind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vercelCi = "vercel-ci"
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.Object.Source.Platform.Origin {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.Object.Source.Platform.SubKind {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.Object.Source.Platform {
    public enum Origin: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case platform
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.Object.Source.Platform {
    public enum SubKind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vercelCiSentinel = "vercel-ci-sentinel"
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.Object.Source {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["origin"] == .string("config") && json["subKind"] == .string("vercel-ci") {
                    return .config(try VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.Object.Source.Config.coder.parse(json: json))
                }
                if json.isObject && json["origin"] == .string("platform") && json["subKind"] == .string("vercel-ci-sentinel") {
                    return .platform(try VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.Object.Source.Platform.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .config(let value): try VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.Object.Source.Config.coder.json(value)
                case .platform(let value): try VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.Object.Source.Platform.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.Object.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        @Named("invocationId")
        public var invocationId: String
        @Named("jobDefinitionId")
        public var jobDefinitionId: String
        public let origin: VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.Object.Source.Config.Origin
        @Named("subKind")
        public let subKind: VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.Object.Source.Config.SubKind
        @Named("invocationAttempt")
        public var invocationAttempt: Double?

        public init(invocationId: String, jobDefinitionId: String, invocationAttempt: Double? = nil) {
            self.invocationId = invocationId
            self.jobDefinitionId = jobDefinitionId
            self.invocationAttempt = invocationAttempt
            self.origin = .config
            self.subKind = .vercelCi
        }

        private init(
            invocationId: String,
            jobDefinitionId: String,
            origin: VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.Object.Source.Config.Origin,
            subKind: VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.Object.Source.Config.SubKind,
            invocationAttempt: Double?
        ) {
            self.invocationId = invocationId
            self.jobDefinitionId = jobDefinitionId
            self.origin = origin
            self.subKind = subKind
            self.invocationAttempt = invocationAttempt
        }
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.Object.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Platform: Hashable, Sendable, JSON.Coded {
        public let origin: VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.Object.Source.Platform.Origin
        @Named("subKind")
        public let subKind: VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.Object.Source.Platform.SubKind

        public init() {
            self.origin = .platform
            self.subKind = .vercelCiSentinel
        }

        private init(
            origin: VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.Object.Source.Platform.Origin,
            subKind: VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.Object.Source.Platform.SubKind
        ) {
            self.origin = origin
            self.subKind = subKind
        }
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.Object {
    public enum Blocks: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case buildStart
        case deploymentAlias
        case deploymentPromotion
        case deploymentStart
        case none
        case other(String)
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.Object {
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

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExpectationRef: Hashable, Sendable, JSON.Coded {
        @Named("invocationAttempt")
        public var invocationAttempt: Double
        @Named("invocationId")
        public var invocationId: String
        @Named("jobDefinitionId")
        public var jobDefinitionId: String
        @Named("jobRunAttempt")
        public var jobRunAttempt: Double

        public init(invocationAttempt: Double, invocationId: String, jobDefinitionId: String, jobRunAttempt: Double) {
            self.invocationAttempt = invocationAttempt
            self.invocationId = invocationId
            self.jobDefinitionId = jobDefinitionId
            self.jobRunAttempt = jobRunAttempt
        }
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.Object {
    public enum Requires: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case buildReady
        case deploymentUrl
        case none
        case other(String)
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.Object {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case completed
        case queued
        case running
        case other(String)
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaskSummary: Hashable, Sendable, JSON.Coded {
        public var failed: Double
        public var pending: Double
        public var succeeded: Double
        public var total: Double

        public init(failed: Double, pending: Double, succeeded: Double, total: Double) {
            self.failed = failed
            self.pending = pending
            self.succeeded = succeeded
            self.total = total
        }
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.Object {
    public enum Source: Hashable, Sendable, JSON.Coded {
        indirect case config(VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.Object.Source.Config)
        indirect case platform(VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.Object.Source.Platform)
        case other(JSON)
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Update {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["checkId", "createdAt", "deploymentId", "id", "name", "ownerId", "source", "status", "timeout", "updatedAt"]) {
                    return .checkId(try VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["createdAt", "deploymentId", "id", "name", "ownerId", "source", "status", "timeout", "updatedAt"]) {
                    return .object(try VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.Object.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .checkId(let value): try VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.coder.json(value)
                case .object(let value): try VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Update {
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
        public var status: VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Status
        public var timeout: Double
        @Named("updatedAt")
        public var updatedAt: Double
        @Named("checkId")
        public var checkId: String
        public var source: VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source
        public var blocks: VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Blocks?
        @Named("completedAt")
        public var completedAt: Double?
        public var conclusion: VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Conclusion?
        @Named("conclusionText")
        public var conclusionText: String?
        @Named("expectationRef")
        public var expectationRef: VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.ExpectationRef?
        @Named("expectationRevision")
        public var expectationRevision: Double?
        @Named("externalId")
        public var externalId: String?
        @Named("externalUrl")
        public var externalUrl: String?
        public var output: JSON?
        @Named("projectId")
        public var projectId: String?
        public var requires: VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Requires?
        @Named("startedAt")
        public var startedAt: Double?
        public var targets: [String]?
        @Named("taskSummary")
        public var taskSummary: VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.TaskSummary?

        public init(
            createdAt: Double,
            deploymentId: String,
            id: String,
            name: String,
            ownerId: String,
            status: VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Status,
            timeout: Double,
            updatedAt: Double,
            checkId: String,
            source: VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Source,
            blocks: VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Blocks? = nil,
            completedAt: Double? = nil,
            conclusion: VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Conclusion? = nil,
            conclusionText: String? = nil,
            expectationRef: VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.ExpectationRef? = nil,
            expectationRevision: Double? = nil,
            externalId: String? = nil,
            externalUrl: String? = nil,
            output: JSON? = nil,
            projectId: String? = nil,
            requires: VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.Requires? = nil,
            startedAt: Double? = nil,
            targets: [String]? = nil,
            taskSummary: VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.CheckId.TaskSummary? = nil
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

extension VercelContracts9.V2.Deployments.CheckRuns.Reply.Update {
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
        public var status: VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.Object.Status
        public var timeout: Double
        @Named("updatedAt")
        public var updatedAt: Double
        public var source: VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.Object.Source
        public var blocks: VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.Object.Blocks?
        @Named("completedAt")
        public var completedAt: Double?
        public var conclusion: VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.Object.Conclusion?
        @Named("conclusionText")
        public var conclusionText: String?
        @Named("expectationRef")
        public var expectationRef: VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.Object.ExpectationRef?
        @Named("expectationRevision")
        public var expectationRevision: Double?
        @Named("externalId")
        public var externalId: String?
        @Named("externalUrl")
        public var externalUrl: String?
        public var output: JSON?
        @Named("projectId")
        public var projectId: String?
        public var requires: VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.Object.Requires?
        @Named("startedAt")
        public var startedAt: Double?
        public var targets: [String]?
        @Named("taskSummary")
        public var taskSummary: VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.Object.TaskSummary?

        public init(
            createdAt: Double,
            deploymentId: String,
            id: String,
            name: String,
            ownerId: String,
            status: VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.Object.Status,
            timeout: Double,
            updatedAt: Double,
            source: VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.Object.Source,
            blocks: VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.Object.Blocks? = nil,
            completedAt: Double? = nil,
            conclusion: VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.Object.Conclusion? = nil,
            conclusionText: String? = nil,
            expectationRef: VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.Object.ExpectationRef? = nil,
            expectationRevision: Double? = nil,
            externalId: String? = nil,
            externalUrl: String? = nil,
            output: JSON? = nil,
            projectId: String? = nil,
            requires: VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.Object.Requires? = nil,
            startedAt: Double? = nil,
            targets: [String]? = nil,
            taskSummary: VercelContracts9.V2.Deployments.CheckRuns.Reply.Update.Object.TaskSummary? = nil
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
