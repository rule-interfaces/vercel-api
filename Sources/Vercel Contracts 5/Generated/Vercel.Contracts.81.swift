public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Vercel_Types

extension VercelContracts5.V2.Blobs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Uploads: Uploads.Interface, Sendable {
        public protocol Interface {
            func get(teamSlug: String, projectSlug: String, repositoryName: String, uuid: String) async throws(Vercel.Failure) -> JSON
            func replace(
                teamSlug: String,
                projectSlug: String,
                repositoryName: String,
                uuid: String,
                _ query: VercelContracts5.V2.Blobs.Uploads.Request.ReplaceQuery
            ) async throws(Vercel.Failure) -> JSON
            func update(teamSlug: String, projectSlug: String, repositoryName: String, uuid: String) async throws(Vercel.Failure) -> JSON
            func delete(teamSlug: String, projectSlug: String, repositoryName: String, uuid: String) async throws(Vercel.Failure) -> JSON
            func create(teamSlug: String, projectSlug: String, repositoryName: String, _ query: VercelContracts5.V2.Blobs.Uploads.Request.CreateQuery) async throws(Vercel.Failure) -> JSON
        }
    }
}

extension VercelContracts5.V2.Blobs.Uploads: HTTP.Interface {}

extension VercelContracts5.V2.Blobs.Uploads.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2"
        \.teamSlug
        \.projectSlug
        \.repositoryName
        "blobs/uploads"
        \.uuid
    }
}

extension VercelContracts5.V2.Blobs.Uploads.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2"
        \.teamSlug
        \.projectSlug
        \.repositoryName
        "blobs/uploads"
        \.uuid
        HTTP.Query.form(VercelContracts5.V2.Blobs.Uploads.Request.ReplaceQuery.self)
    }
}

extension VercelContracts5.V2.Blobs.Uploads.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v2"
        \.teamSlug
        \.projectSlug
        \.repositoryName
        "blobs/uploads"
        \.uuid
    }
}

extension VercelContracts5.V2.Blobs.Uploads.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2"
        \.teamSlug
        \.projectSlug
        \.repositoryName
        "blobs/uploads"
        \.uuid
    }
}

extension VercelContracts5.V2.Blobs.Uploads.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2"
        \.teamSlug
        \.projectSlug
        \.repositoryName
        "blobs/uploads"
        HTTP.Segment("")
        HTTP.Query.form(VercelContracts5.V2.Blobs.Uploads.Request.CreateQuery.self)
    }
}

extension VercelContracts5.V2.Blobs.Uploads {
    public enum Request {}
}

extension VercelContracts5.V2.Blobs.Uploads.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var digest: String

        public init(digest: String) {
            self.digest = digest
        }
    }
}

extension VercelContracts5.V2.Blobs.Uploads.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var mount: String?
        public var from: String?

        public init(mount: String? = nil, from: String? = nil) {
            self.mount = mount
            self.from = from
        }
    }
}
