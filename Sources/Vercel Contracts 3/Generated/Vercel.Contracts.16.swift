import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Vercel_Types

extension VercelContracts3.V1.EdgeCache {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DangerouslyDeleteByTags: DangerouslyDeleteByTags.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: VercelContracts3.V1.EdgeCache.DangerouslyDeleteByTags.Request.CreateQuery,
                _ request: VercelContracts3.V1.EdgeCache.DangerouslyDeleteByTags.Request.Create
            ) async throws(Vercel.Failure)
        }
    }
}

extension VercelContracts3.V1.EdgeCache.DangerouslyDeleteByTags: HTTP.Interface {}

extension VercelContracts3.V1.EdgeCache.DangerouslyDeleteByTags.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/edge-cache/dangerously-delete-by-tags"
        HTTP.Query.form(VercelContracts3.V1.EdgeCache.DangerouslyDeleteByTags.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts3.V1.EdgeCache.DangerouslyDeleteByTags.Request.Create.self)
    }
}

extension VercelContracts3.V1.EdgeCache.DangerouslyDeleteByTags {
    public enum Request {}
}

extension VercelContracts3.V1.EdgeCache.DangerouslyDeleteByTags.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("projectIdOrName")
        public var projectIdOrName: String
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(projectIdOrName: String, teamId: String? = nil, slug: String? = nil) {
            self.projectIdOrName = projectIdOrName
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts3.V1.EdgeCache.DangerouslyDeleteByTags.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var tags: VercelContracts3.V1.EdgeCache.DangerouslyDeleteByTags.Request.Create.Tags
        @Named("revalidationDeadlineSeconds")
        public var revalidationDeadlineSeconds: Int64?
        public var target: VercelContracts3.V1.EdgeCache.DangerouslyDeleteByTags.Request.Create.Target?

        public init(
            tags: VercelContracts3.V1.EdgeCache.DangerouslyDeleteByTags.Request.Create.Tags,
            revalidationDeadlineSeconds: Int64? = nil,
            target: VercelContracts3.V1.EdgeCache.DangerouslyDeleteByTags.Request.Create.Target? = nil
        ) {
            self.tags = tags
            self.revalidationDeadlineSeconds = revalidationDeadlineSeconds
            self.target = target
        }
    }
}

extension VercelContracts3.V1.EdgeCache.DangerouslyDeleteByTags.Request.Create.Tags {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts3.V1.EdgeCache.DangerouslyDeleteByTags.Request.Create.Target {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "production": .production
            case "preview": .preview
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .production: "production"
        case .preview: "preview"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.EdgeCache.DangerouslyDeleteByTags.Request.Create {
    public enum Tags: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case text(String)
        case other(JSON)
    }
}

extension VercelContracts3.V1.EdgeCache.DangerouslyDeleteByTags.Request.Create {
    public enum Target: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case production
        case preview
        case other(String)
    }
}
