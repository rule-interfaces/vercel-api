public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Vercel_Contracts_10
public import Vercel_Contracts_9
public import Vercel_Types

extension VercelContracts18 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V2: V2.Interface, Sendable {
        public protocol Interface {
            var deployments: VercelContracts9.V2.Deployments { get }
            var connect: VercelContracts9.V2.Connect { get }
            var domains: VercelContracts9.V2.Domains { get }
            var teams: VercelContracts9.V2.Teams { get }
            var integrations: VercelContracts9.V2.Integrations { get }
            var observability: VercelContracts9.V2.Observability { get }
            var projects: VercelContracts9.V2.Projects { get }
            var sandboxes: VercelContracts9.V2.Sandboxes { get }
            var files: VercelContracts9.V2.Files { get }
            var user: VercelContracts9.V2.User { get }
            var blobs: VercelContracts9.V2.Blobs { get }
            var manifests: VercelContracts10.V2.Manifests { get }
            var tags: VercelContracts10.V2.Tags { get }
            var vercelCi: VercelContracts10.V2.VercelCi { get }
            var aliases: VercelContracts10.V2.Aliases { get }
            func get() async throws(Vercel.Failure) -> JSON
        }
    }
}

extension VercelContracts18.V2: HTTP.Interface {}

extension VercelContracts18.V2.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2"
        HTTP.Segment("")
    }
}

extension VercelContracts18.V2 {
    public typealias Deployments = VercelContracts9.V2.Deployments
}

extension VercelContracts18.V2 {
    public typealias Connect = VercelContracts9.V2.Connect
}

extension VercelContracts18.V2 {
    public typealias Domains = VercelContracts9.V2.Domains
}

extension VercelContracts18.V2 {
    public typealias Teams = VercelContracts9.V2.Teams
}

extension VercelContracts18.V2 {
    public typealias Integrations = VercelContracts9.V2.Integrations
}

extension VercelContracts18.V2 {
    public typealias Observability = VercelContracts9.V2.Observability
}

extension VercelContracts18.V2 {
    public typealias Projects = VercelContracts9.V2.Projects
}

extension VercelContracts18.V2 {
    public typealias Sandboxes = VercelContracts9.V2.Sandboxes
}

extension VercelContracts18.V2 {
    public typealias Files = VercelContracts9.V2.Files
}

extension VercelContracts18.V2 {
    public typealias User = VercelContracts9.V2.User
}

extension VercelContracts18.V2 {
    public typealias Blobs = VercelContracts9.V2.Blobs
}

extension VercelContracts18.V2 {
    public typealias Manifests = VercelContracts10.V2.Manifests
}

extension VercelContracts18.V2 {
    public typealias Tags = VercelContracts10.V2.Tags
}

extension VercelContracts18.V2 {
    public typealias VercelCi = VercelContracts10.V2.VercelCi
}

extension VercelContracts18.V2 {
    public typealias Aliases = VercelContracts10.V2.Aliases
}
