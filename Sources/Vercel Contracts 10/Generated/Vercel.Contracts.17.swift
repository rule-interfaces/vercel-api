public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Vercel_Types

extension VercelContracts10.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Manifests: Manifests.Interface, Sendable {
        public protocol Interface {
            func get(teamSlug: String, projectSlug: String, repositoryName: String, reference: String) async throws(Vercel.Failure)
            func replace(teamSlug: String, projectSlug: String, repositoryName: String, reference: String) async throws(Vercel.Failure) -> JSON
            func delete(teamSlug: String, projectSlug: String, repositoryName: String, reference: String) async throws(Vercel.Failure) -> JSON
            func head(teamSlug: String, projectSlug: String, repositoryName: String, reference: String) async throws(Vercel.Failure)
        }
    }
}

extension VercelContracts10.V2.Manifests: HTTP.Interface {}

extension VercelContracts10.V2.Manifests.Get: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v2/projects/{}/checks/{}/runs")
        "v2"
        \.teamSlug
        \.projectSlug
        \.repositoryName
        "manifests"
        \.reference
    }
}

extension VercelContracts10.V2.Manifests.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2"
        \.teamSlug
        \.projectSlug
        \.repositoryName
        "manifests"
        \.reference
    }
}

extension VercelContracts10.V2.Manifests.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2"
        \.teamSlug
        \.projectSlug
        \.repositoryName
        "manifests"
        \.reference
    }
}

extension VercelContracts10.V2.Manifests.Head: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .head
        "v2"
        \.teamSlug
        \.projectSlug
        \.repositoryName
        "manifests"
        \.reference
    }
}
