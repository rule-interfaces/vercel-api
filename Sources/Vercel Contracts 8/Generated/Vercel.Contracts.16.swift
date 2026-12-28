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

extension VercelContracts8.V1.VercelCi {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RepositorySettings: RepositorySettings.Interface, Sendable {
        public protocol Interface {
            func get(_ query: VercelContracts8.V1.VercelCi.RepositorySettings.Request.GetQuery) async throws(Vercel.Failure) -> VercelContracts8.V1.VercelCi.RepositorySettings.Reply.Get
            func update(
                _ query: VercelContracts8.V1.VercelCi.RepositorySettings.Request.UpdateQuery,
                _ request: VercelContracts8.V1.VercelCi.RepositorySettings.Request.Update
            ) async throws(Vercel.Failure) -> VercelContracts8.V1.VercelCi.RepositorySettings.Reply.Update
        }
    }
}

extension VercelContracts8.V1.VercelCi.RepositorySettings: HTTP.Interface {}

extension VercelContracts8.V1.VercelCi.RepositorySettings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/vercel-ci/repository-settings"
        HTTP.Query.form(VercelContracts8.V1.VercelCi.RepositorySettings.Request.GetQuery.self)
    }
}

extension VercelContracts8.V1.VercelCi.RepositorySettings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/vercel-ci/repository-settings"
        HTTP.Query.form(VercelContracts8.V1.VercelCi.RepositorySettings.Request.UpdateQuery.self)
        HTTP.Body.json(VercelContracts8.V1.VercelCi.RepositorySettings.Request.Update.self)
    }
}

extension VercelContracts8.V1.VercelCi.RepositorySettings {
    public enum Request {}
}

extension VercelContracts8.V1.VercelCi.RepositorySettings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var provider: VercelContracts8.V1.VercelCi.RepositorySettings.Request.GetQuery.Provider
        @Named("organizationId")
        public var organizationId: String
        public var repository: String
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(provider: VercelContracts8.V1.VercelCi.RepositorySettings.Request.GetQuery.Provider, organizationId: String, repository: String, teamId: String? = nil, slug: String? = nil) {
            self.provider = provider
            self.organizationId = organizationId
            self.repository = repository
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts8.V1.VercelCi.RepositorySettings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var provider: VercelContracts8.V1.VercelCi.RepositorySettings.Request.UpdateQuery.Provider
        @Named("organizationId")
        public var organizationId: String
        public var repository: String
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(provider: VercelContracts8.V1.VercelCi.RepositorySettings.Request.UpdateQuery.Provider, organizationId: String, repository: String, teamId: String? = nil, slug: String? = nil) {
            self.provider = provider
            self.organizationId = organizationId
            self.repository = repository
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts8.V1.VercelCi.RepositorySettings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("ciEnabled")
        public var ciEnabled: Bool

        public init(ciEnabled: Bool) {
            self.ciEnabled = ciEnabled
        }
    }
}

extension VercelContracts8.V1.VercelCi.RepositorySettings {
    public enum Reply {}
}

extension VercelContracts8.V1.VercelCi.RepositorySettings.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var provider: VercelContracts8.V1.VercelCi.RepositorySettings.Reply.Get.Provider
        @Named("organizationId")
        public var organizationId: String
        public var repository: String
        @Named("ciEnabled")
        public var ciEnabled: Bool
        @Named("ciEnabledAt")
        public var ciEnabledAt: Double?
        @Named("updatedAt")
        public var updatedAt: Double?

        public init(
            provider: VercelContracts8.V1.VercelCi.RepositorySettings.Reply.Get.Provider,
            organizationId: String,
            repository: String,
            ciEnabled: Bool,
            ciEnabledAt: Double? = nil,
            updatedAt: Double? = nil
        ) {
            self.provider = provider
            self.organizationId = organizationId
            self.repository = repository
            self.ciEnabled = ciEnabled
            self.ciEnabledAt = ciEnabledAt
            self.updatedAt = updatedAt
        }
    }
}

extension VercelContracts8.V1.VercelCi.RepositorySettings.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var provider: VercelContracts8.V1.VercelCi.RepositorySettings.Reply.Update.Provider
        @Named("organizationId")
        public var organizationId: String
        public var repository: String
        @Named("ciEnabled")
        public var ciEnabled: Bool
        @Named("ciEnabledAt")
        public var ciEnabledAt: Double?
        @Named("updatedAt")
        public var updatedAt: Double?

        public init(
            provider: VercelContracts8.V1.VercelCi.RepositorySettings.Reply.Update.Provider,
            organizationId: String,
            repository: String,
            ciEnabled: Bool,
            ciEnabledAt: Double? = nil,
            updatedAt: Double? = nil
        ) {
            self.provider = provider
            self.organizationId = organizationId
            self.repository = repository
            self.ciEnabled = ciEnabled
            self.ciEnabledAt = ciEnabledAt
            self.updatedAt = updatedAt
        }
    }
}

extension VercelContracts8.V1.VercelCi.RepositorySettings.Request.GetQuery.Provider {
    public var description: String { rawValue }
}

extension VercelContracts8.V1.VercelCi.RepositorySettings.Request.GetQuery {
    public enum Provider: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case bitbucket
        case cursorOrigin = "cursor-origin"
        case entire
        case github
        case gitlab
        case vercel
    }
}

extension VercelContracts8.V1.VercelCi.RepositorySettings.Reply.Get.Provider {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("bitbucket")].contains(json) { return .bitbucket(try String.coder.parse(json: json)) }
                if json.isString && [.string("cursor-origin")].contains(json) { return .cursorOrigin(try String.coder.parse(json: json)) }
                if json.isString && [.string("entire")].contains(json) { return .entire(try String.coder.parse(json: json)) }
                if json.isString && [.string("github")].contains(json) { return .github(try String.coder.parse(json: json)) }
                if json.isString && [.string("gitlab")].contains(json) { return .gitlab(try String.coder.parse(json: json)) }
                if json.isString && [.string("vercel")].contains(json) { return .vercel(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .bitbucket(let value): try String.coder.json(value)
                case .cursorOrigin(let value): try String.coder.json(value)
                case .entire(let value): try String.coder.json(value)
                case .github(let value): try String.coder.json(value)
                case .gitlab(let value): try String.coder.json(value)
                case .vercel(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.VercelCi.RepositorySettings.Reply.Get {
    public enum Provider: Hashable, Sendable, JSON.Coded {
        indirect case bitbucket(String)
        indirect case cursorOrigin(String)
        indirect case entire(String)
        indirect case github(String)
        indirect case gitlab(String)
        indirect case vercel(String)
        case other(JSON)
    }
}

extension VercelContracts8.V1.VercelCi.RepositorySettings.Request.UpdateQuery.Provider {
    public var description: String { rawValue }
}

extension VercelContracts8.V1.VercelCi.RepositorySettings.Request.UpdateQuery {
    public enum Provider: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case bitbucket
        case cursorOrigin = "cursor-origin"
        case entire
        case github
        case gitlab
        case vercel
    }
}

extension VercelContracts8.V1.VercelCi.RepositorySettings.Reply.Update.Provider {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("bitbucket")].contains(json) { return .bitbucket(try String.coder.parse(json: json)) }
                if json.isString && [.string("cursor-origin")].contains(json) { return .cursorOrigin(try String.coder.parse(json: json)) }
                if json.isString && [.string("entire")].contains(json) { return .entire(try String.coder.parse(json: json)) }
                if json.isString && [.string("github")].contains(json) { return .github(try String.coder.parse(json: json)) }
                if json.isString && [.string("gitlab")].contains(json) { return .gitlab(try String.coder.parse(json: json)) }
                if json.isString && [.string("vercel")].contains(json) { return .vercel(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .bitbucket(let value): try String.coder.json(value)
                case .cursorOrigin(let value): try String.coder.json(value)
                case .entire(let value): try String.coder.json(value)
                case .github(let value): try String.coder.json(value)
                case .gitlab(let value): try String.coder.json(value)
                case .vercel(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.VercelCi.RepositorySettings.Reply.Update {
    public enum Provider: Hashable, Sendable, JSON.Coded {
        indirect case bitbucket(String)
        indirect case cursorOrigin(String)
        indirect case entire(String)
        indirect case github(String)
        indirect case gitlab(String)
        indirect case vercel(String)
        case other(JSON)
    }
}
