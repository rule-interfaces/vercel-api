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

extension VercelContracts5.V1.VercelCi {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RepositorySettings: RepositorySettings.Interface, Sendable {
        public protocol Interface {
            func get(_ query: VercelContracts5.V1.VercelCi.RepositorySettings.Request.GetQuery) async throws(Vercel.Failure) -> Vercel.GetVercelCiRepositorySettingsReply
            func update(
                _ query: VercelContracts5.V1.VercelCi.RepositorySettings.Request.UpdateQuery,
                _ request: VercelContracts5.V1.VercelCi.RepositorySettings.Request.Update
            ) async throws(Vercel.Failure) -> Vercel.GetVercelCiRepositorySettingsReply
        }
    }
}

extension VercelContracts5.V1.VercelCi.RepositorySettings: HTTP.Interface {}

extension VercelContracts5.V1.VercelCi.RepositorySettings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/vercel-ci/repository-settings"
        HTTP.Query.form(VercelContracts5.V1.VercelCi.RepositorySettings.Request.GetQuery.self)
    }
}

extension VercelContracts5.V1.VercelCi.RepositorySettings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/vercel-ci/repository-settings"
        HTTP.Query.form(VercelContracts5.V1.VercelCi.RepositorySettings.Request.UpdateQuery.self)
        HTTP.Body.json(VercelContracts5.V1.VercelCi.RepositorySettings.Request.Update.self)
    }
}

extension VercelContracts5.V1.VercelCi.RepositorySettings {
    public enum Request {}
}

extension VercelContracts5.V1.VercelCi.RepositorySettings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var provider: VercelContracts5.V1.VercelCi.RepositorySettings.Request.GetQuery.Provider
        @Named("organizationId")
        public var organizationId: String
        public var repository: String
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(provider: VercelContracts5.V1.VercelCi.RepositorySettings.Request.GetQuery.Provider, organizationId: String, repository: String, teamId: String? = nil, slug: String? = nil) {
            self.provider = provider
            self.organizationId = organizationId
            self.repository = repository
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts5.V1.VercelCi.RepositorySettings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var provider: VercelContracts5.V1.VercelCi.RepositorySettings.Request.UpdateQuery.Provider
        @Named("organizationId")
        public var organizationId: String
        public var repository: String
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(provider: VercelContracts5.V1.VercelCi.RepositorySettings.Request.UpdateQuery.Provider, organizationId: String, repository: String, teamId: String? = nil, slug: String? = nil) {
            self.provider = provider
            self.organizationId = organizationId
            self.repository = repository
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts5.V1.VercelCi.RepositorySettings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("ciEnabled")
        public var ciEnabled: Bool

        public init(ciEnabled: Bool) {
            self.ciEnabled = ciEnabled
        }
    }
}

extension VercelContracts5.V1.VercelCi.RepositorySettings.Request.GetQuery.Provider {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.VercelCi.RepositorySettings.Request.GetQuery {
    public enum Provider: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case bitbucket
        case cursorOrigin = "cursor-origin"
        case entire
        case github
        case gitlab
        case vercel
    }
}

extension VercelContracts5.V1.VercelCi.RepositorySettings.Request.UpdateQuery.Provider {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.VercelCi.RepositorySettings.Request.UpdateQuery {
    public enum Provider: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case bitbucket
        case cursorOrigin = "cursor-origin"
        case entire
        case github
        case gitlab
        case vercel
    }
}
