public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Vercel_Types

extension VercelContracts5 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V2: V2.Interface, Sendable {
        public protocol Interface {
            var deployments: VercelContracts5.V2.Deployments { get }
            var connect: VercelContracts5.V2.Connect { get }
            var domains: VercelContracts5.V2.Domains { get }
            var teams: VercelContracts5.V2.Teams { get }
            var integrations: VercelContracts5.V2.Integrations { get }
            var observability: VercelContracts5.V2.Observability { get }
            var projects: VercelContracts5.V2.Projects { get }
            var sandboxes: VercelContracts5.V2.Sandboxes { get }
            var files: VercelContracts5.V2.Files { get }
            var user: VercelContracts5.V2.User { get }
            var blobs: VercelContracts5.V2.Blobs { get }
            var manifests: VercelContracts5.V2.Manifests { get }
            var tags: VercelContracts5.V2.Tags { get }
            var vercelCi: VercelContracts5.V2.VercelCi { get }
            var aliases: VercelContracts5.V2.Aliases { get }
            func get() async throws(Vercel.Failure) -> JSON
        }
    }
}

extension VercelContracts5.V2: HTTP.Interface {}

extension VercelContracts5.V2.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2"
        HTTP.Segment("")
    }
}
