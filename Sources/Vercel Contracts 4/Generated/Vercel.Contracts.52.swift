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
public import Vercel_Types_4

extension VercelContracts4.V1.Vcr.Repository {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Images: Images.Interface, Sendable {
        public protocol Interface {
            func list(idOrName: String, _ query: VercelContracts4.V1.Vcr.Repository.Images.Request.ListQuery) async throws(Vercel.Failure) -> Vercel.VcrImageList
            func get(
                idOrName: String,
                imageIdOrDigest: String,
                _ query: VercelContracts4.V1.Vcr.Repository.Images.Request.GetQuery
            ) async throws(Vercel.Failure) -> VercelContracts4.V1.Vcr.Repository.Images.Reply.Get
            func delete(idOrName: String, imageIdOrDigest: String, _ query: VercelContracts4.V1.Vcr.Repository.Images.Request.DeleteQuery) async throws(Vercel.Failure) -> JSON
        }
    }
}

extension VercelContracts4.V1.Vcr.Repository.Images: HTTP.Interface {}

extension VercelContracts4.V1.Vcr.Repository.Images.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/vcr/repository"
        \.idOrName
        "images"
        HTTP.Query.form(VercelContracts4.V1.Vcr.Repository.Images.Request.ListQuery.self)
    }
}

extension VercelContracts4.V1.Vcr.Repository.Images.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/vcr/repository"
        \.idOrName
        "images"
        \.imageIdOrDigest
        HTTP.Query.form(VercelContracts4.V1.Vcr.Repository.Images.Request.GetQuery.self)
    }
}

extension VercelContracts4.V1.Vcr.Repository.Images.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/vcr/repository"
        \.idOrName
        "images"
        \.imageIdOrDigest
        HTTP.Query.form(VercelContracts4.V1.Vcr.Repository.Images.Request.DeleteQuery.self)
    }
}

extension VercelContracts4.V1.Vcr.Repository.Images {
    public enum Request {}
}

extension VercelContracts4.V1.Vcr.Repository.Images.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("projectId")
        public var projectId: String
        public var limit: Int64?
        public var cursor: String?
        public var untagged: Bool?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(projectId: String, limit: Int64? = nil, cursor: String? = nil, untagged: Bool? = nil, teamId: String? = nil, slug: String? = nil) {
            self.projectId = projectId
            self.limit = limit
            self.cursor = cursor
            self.untagged = untagged
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts4.V1.Vcr.Repository.Images.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("projectId")
        public var projectId: String
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(projectId: String, teamId: String? = nil, slug: String? = nil) {
            self.projectId = projectId
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts4.V1.Vcr.Repository.Images.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("projectId")
        public var projectId: String
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(projectId: String, teamId: String? = nil, slug: String? = nil) {
            self.projectId = projectId
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts4.V1.Vcr.Repository.Images {
    public enum Reply {}
}

extension VercelContracts4.V1.Vcr.Repository.Images.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var image: Vercel.VcrImageDetail

        public init(image: Vercel.VcrImageDetail) {
            self.image = image
        }
    }
}
