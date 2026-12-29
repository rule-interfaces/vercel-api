public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface
public import Vercel_Types

extension VercelContracts5.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Blobs: Blobs.Interface, Sendable {
        public protocol Interface {
            var uploads: VercelContracts5.V2.Blobs.Uploads { get }
            func get(teamSlug: String, projectSlug: String, repositoryName: String, digest: String) async throws(Vercel.Failure)
            func delete(teamSlug: String, projectSlug: String, repositoryName: String, digest: String) async throws(Vercel.Failure)
            func head(teamSlug: String, projectSlug: String, repositoryName: String, digest: String) async throws(Vercel.Failure)
        }
    }
}

extension VercelContracts5.V2.Blobs: HTTP.Interface {}

extension VercelContracts5.V2.Blobs.Get: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v2/projects/{}/checks/{}/runs")
        "v2"
        \.teamSlug
        \.projectSlug
        \.repositoryName
        "blobs"
        \.digest
    }
}

extension VercelContracts5.V2.Blobs.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2"
        \.teamSlug
        \.projectSlug
        \.repositoryName
        "blobs"
        \.digest
    }
}

extension VercelContracts5.V2.Blobs.Head: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .head
        "v2"
        \.teamSlug
        \.projectSlug
        \.repositoryName
        "blobs"
        \.digest
    }
}
