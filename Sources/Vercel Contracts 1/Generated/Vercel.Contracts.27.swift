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

extension VercelContracts1.V1.Projects.FeatureFlags {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SdkKeys: SdkKeys.Interface, Sendable {
        public protocol Interface {
            func list(
                idOrName: String,
                _ query: VercelContracts1.V1.Projects.FeatureFlags.SdkKeys.Request.ListQuery
            ) async throws(Vercel.Failure) -> VercelContracts1.V1.Projects.FeatureFlags.SdkKeys.Reply.List
            func replace(
                idOrName: String,
                _ query: VercelContracts1.V1.Projects.FeatureFlags.SdkKeys.Request.ReplaceQuery,
                _ request: VercelContracts1.V1.Projects.FeatureFlags.SdkKeys.Request.Replace
            ) async throws(Vercel.Failure) -> Vercel.FlagsSdkKeyWithSecrets
            func delete(idOrName: String, hashKey: String, _ query: VercelContracts1.V1.Projects.FeatureFlags.SdkKeys.Request.DeleteQuery) async throws(Vercel.Failure)
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.SdkKeys: HTTP.Interface {}

extension VercelContracts1.V1.Projects.FeatureFlags.SdkKeys.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.idOrName
        "feature-flags/sdk-keys"
        HTTP.Query.form(VercelContracts1.V1.Projects.FeatureFlags.SdkKeys.Request.ListQuery.self)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.SdkKeys.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/projects"
        \.idOrName
        "feature-flags/sdk-keys"
        HTTP.Query.form(VercelContracts1.V1.Projects.FeatureFlags.SdkKeys.Request.ReplaceQuery.self)
        HTTP.Body.json(VercelContracts1.V1.Projects.FeatureFlags.SdkKeys.Request.Replace.self)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.SdkKeys.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.idOrName
        "feature-flags/sdk-keys"
        \.hashKey
        HTTP.Query.form(VercelContracts1.V1.Projects.FeatureFlags.SdkKeys.Request.DeleteQuery.self)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.SdkKeys {
    public enum Request {}
}

extension VercelContracts1.V1.Projects.FeatureFlags.SdkKeys.Request {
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

extension VercelContracts1.V1.Projects.FeatureFlags.SdkKeys.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.SdkKeys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("sdkKeyType")
        public let sdkKeyType: VercelContracts1.V1.Projects.FeatureFlags.SdkKeys.Request.Replace.SdkKeyType
        public var environment: String
        public var label: String?

        public init(environment: String, label: String? = nil) {
            self.environment = environment
            self.label = label
            self.sdkKeyType = .server
        }

        private init(sdkKeyType: VercelContracts1.V1.Projects.FeatureFlags.SdkKeys.Request.Replace.SdkKeyType, environment: String, label: String?) {
            self.sdkKeyType = sdkKeyType
            self.environment = environment
            self.label = label
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.SdkKeys.Request {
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

extension VercelContracts1.V1.Projects.FeatureFlags.SdkKeys {
    public enum Reply {}
}

extension VercelContracts1.V1.Projects.FeatureFlags.SdkKeys.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [VercelContracts1.V1.Projects.FeatureFlags.SdkKeys.Reply.List.Data]

        public init(data: [VercelContracts1.V1.Projects.FeatureFlags.SdkKeys.Reply.List.Data]) {
            self.data = data
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.SdkKeys.Reply.List.Data.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "client": .client
            case "mobile": .mobile
            case "server": .server
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .client: "client"
        case .mobile: "mobile"
        case .server: "server"
        case .other(let value): value
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.SdkKeys.Reply.List.Data {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case client
        case mobile
        case server
        case other(String)
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.SdkKeys.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        @Named("createdBy")
        public var createdBy: String
        public var environment: String
        @Named("hashKey")
        public var hashKey: String
        @Named("partialKeyValue")
        public var partialKeyValue: String
        @Named("projectId")
        public var projectId: String
        public var type: VercelContracts1.V1.Projects.FeatureFlags.SdkKeys.Reply.List.Data.TypeValue
        @Named("updatedAt")
        public var updatedAt: Double
        @Named("deletedAt")
        public var deletedAt: Double?
        public var label: String?

        public init(
            createdAt: Double,
            createdBy: String,
            environment: String,
            hashKey: String,
            partialKeyValue: String,
            projectId: String,
            type: VercelContracts1.V1.Projects.FeatureFlags.SdkKeys.Reply.List.Data.TypeValue,
            updatedAt: Double,
            deletedAt: Double? = nil,
            label: String? = nil
        ) {
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.environment = environment
            self.hashKey = hashKey
            self.partialKeyValue = partialKeyValue
            self.projectId = projectId
            self.type = type
            self.updatedAt = updatedAt
            self.deletedAt = deletedAt
            self.label = label
        }
    }
}

extension VercelContracts1.V1.Projects.FeatureFlags.SdkKeys.Request.Replace.SdkKeyType {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.FeatureFlags.SdkKeys.Request.Replace {
    public enum SdkKeyType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case server
    }
}
