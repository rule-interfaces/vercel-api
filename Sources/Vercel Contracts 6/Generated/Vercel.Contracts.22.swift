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

extension VercelContracts6.V1.Integrations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct GitNamespaces: GitNamespaces.Interface, Sendable {
        public protocol Interface {
            func list(_ query: VercelContracts6.V1.Integrations.GitNamespaces.Request.ListQuery) async throws(Vercel.Failure) -> [VercelContracts6.V1.Integrations.GitNamespaces.Reply.List]
        }
    }
}

extension VercelContracts6.V1.Integrations.GitNamespaces: HTTP.Interface {}

extension VercelContracts6.V1.Integrations.GitNamespaces.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/integrations/git-namespaces"
        HTTP.Query.form(VercelContracts6.V1.Integrations.GitNamespaces.Request.ListQuery.self)
    }
}

extension VercelContracts6.V1.Integrations.GitNamespaces {
    public enum Request {}
}

extension VercelContracts6.V1.Integrations.GitNamespaces.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var host: String?
        public var provider: VercelContracts6.V1.Integrations.GitNamespaces.Request.ListQuery.Provider?
        @Named("viewerMetadata")
        public var viewerMetadata: Bool?

        public init(host: String? = nil, provider: VercelContracts6.V1.Integrations.GitNamespaces.Request.ListQuery.Provider? = nil, viewerMetadata: Bool? = nil) {
            self.host = host
            self.provider = provider
            self.viewerMetadata = viewerMetadata
        }
    }
}

extension VercelContracts6.V1.Integrations.GitNamespaces {
    public enum Reply {}
}

extension VercelContracts6.V1.Integrations.GitNamespaces.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var id: VercelContracts6.V1.Integrations.GitNamespaces.Reply.List.Id
        @Named("ownerType")
        public var ownerType: String
        public var provider: String
        public var slug: String
        @Named("installationId")
        public var installationId: Double?
        @Named("isAccessRestricted")
        public var isAccessRestricted: Bool?
        public var name: String?
        @Named("requireReauth")
        public var requireReauth: Bool?
        public var viewer: VercelContracts6.V1.Integrations.GitNamespaces.Reply.List.Viewer?

        public init(
            id: VercelContracts6.V1.Integrations.GitNamespaces.Reply.List.Id,
            ownerType: String,
            provider: String,
            slug: String,
            installationId: Double? = nil,
            isAccessRestricted: Bool? = nil,
            name: String? = nil,
            requireReauth: Bool? = nil,
            viewer: VercelContracts6.V1.Integrations.GitNamespaces.Reply.List.Viewer? = nil
        ) {
            self.id = id
            self.ownerType = ownerType
            self.provider = provider
            self.slug = slug
            self.installationId = installationId
            self.isAccessRestricted = isAccessRestricted
            self.name = name
            self.requireReauth = requireReauth
            self.viewer = viewer
        }
    }
}

extension VercelContracts6.V1.Integrations.GitNamespaces.Request.ListQuery.Provider {
    public var description: String { rawValue }
}

extension VercelContracts6.V1.Integrations.GitNamespaces.Request.ListQuery {
    public enum Provider: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case github
        case githubLimited = "github-limited"
        case githubCustomHost = "github-custom-host"
        case gitlab
        case bitbucket
    }
}

extension VercelContracts6.V1.Integrations.GitNamespaces.Reply.List.Id {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.GitNamespaces.Reply.List.Viewer.Role {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.GitNamespaces.Reply.List.Viewer {
    public enum Role: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.GitNamespaces.Reply.List {
    public enum Id: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.GitNamespaces.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Viewer: Hashable, Sendable, JSON.Coded {
        @Named("canCreateApp")
        public var canCreateApp: Bool?
        public var role: VercelContracts6.V1.Integrations.GitNamespaces.Reply.List.Viewer.Role?

        public init(canCreateApp: Bool? = nil, role: VercelContracts6.V1.Integrations.GitNamespaces.Reply.List.Viewer.Role? = nil) {
            self.canCreateApp = canCreateApp
            self.role = role
        }
    }
}
