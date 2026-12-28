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

extension VercelContracts5.V1.EdgeCache {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DangerouslyDeleteBySrcImages: DangerouslyDeleteBySrcImages.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: VercelContracts5.V1.EdgeCache.DangerouslyDeleteBySrcImages.Request.CreateQuery,
                _ request: VercelContracts5.V1.EdgeCache.DangerouslyDeleteBySrcImages.Request.Create
            ) async throws(Vercel.Failure)
        }
    }
}

extension VercelContracts5.V1.EdgeCache.DangerouslyDeleteBySrcImages: HTTP.Interface {}

extension VercelContracts5.V1.EdgeCache.DangerouslyDeleteBySrcImages.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/edge-cache/dangerously-delete-by-src-images"
        HTTP.Query.form(VercelContracts5.V1.EdgeCache.DangerouslyDeleteBySrcImages.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts5.V1.EdgeCache.DangerouslyDeleteBySrcImages.Request.Create.self)
    }
}

extension VercelContracts5.V1.EdgeCache.DangerouslyDeleteBySrcImages {
    public enum Request {}
}

extension VercelContracts5.V1.EdgeCache.DangerouslyDeleteBySrcImages.Request {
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

extension VercelContracts5.V1.EdgeCache.DangerouslyDeleteBySrcImages.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("srcImages")
        public var srcImages: [String]
        @Named("revalidationDeadlineSeconds")
        public var revalidationDeadlineSeconds: Int64?

        public init(srcImages: [String], revalidationDeadlineSeconds: Int64? = nil) {
            self.srcImages = srcImages
            self.revalidationDeadlineSeconds = revalidationDeadlineSeconds
        }
    }
}
