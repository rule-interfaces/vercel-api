public import HTTP
public import HTTP_Router_Interface
public import Interface
public import Vercel_Contracts_1
public import Vercel_Contracts_2
public import Vercel_Contracts_3
public import Vercel_Contracts_4
public import Vercel_Contracts_5

extension VercelContracts8 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var perimeters: VercelContracts1.V1.Perimeters { get }
            var observability: VercelContracts1.V1.Observability { get }
            var accessGroups: VercelContracts1.V1.AccessGroups { get }
            var aiGateway: VercelContracts1.V1.AiGateway { get }
            var billing: VercelContracts1.V1.Billing { get }
            var bulkRedirects: VercelContracts1.V1.BulkRedirects { get }
            var deployments: VercelContracts1.V1.Deployments { get }
            var connect: VercelContracts1.V1.Connect { get }
            var networking: VercelContracts1.V1.Networking { get }
            var projects: VercelContracts2.V1.Projects { get }
            var domains: VercelContracts2.V1.Domains { get }
            var registrar: VercelContracts2.V1.Registrar { get }
            var logDrains: VercelContracts2.V1.LogDrains { get }
            var drains: VercelContracts2.V1.Drains { get }
            var drives: VercelContracts3.V1.Drives { get }
            var edgeCache: VercelContracts3.V1.EdgeCache { get }
            var globalConfig: VercelContracts3.V1.GlobalConfig { get }
            var env: VercelContracts3.V1.Env { get }
            var events: VercelContracts3.V1.Events { get }
            var teams: VercelContracts3.V1.Teams { get }
            var integrations: VercelContracts3.V1.Integrations { get }
            var installations: VercelContracts3.V1.Installations { get }
            var apiKeys: VercelContracts3.V1.ApiKeys { get }
            var kms: VercelContracts4.V1.Kms { get }
            var microfrontends: VercelContracts4.V1.Microfrontends { get }
            var organizations: VercelContracts4.V1.Organizations { get }
            var security: VercelContracts4.V1.Security { get }
            var storage: VercelContracts4.V1.Storage { get }
            var user: VercelContracts4.V1.User { get }
            var vcr: VercelContracts4.V1.Vcr { get }
            var vercelCi: VercelContracts5.V1.VercelCi { get }
            var query: VercelContracts5.V1.Query { get }
            var webhooks: VercelContracts5.V1.Webhooks { get }
        }
    }
}

extension VercelContracts8.V1: HTTP.Interface {}

extension VercelContracts8.V1 {
    public typealias Perimeters = VercelContracts1.V1.Perimeters
}

extension VercelContracts8.V1 {
    public typealias Observability = VercelContracts1.V1.Observability
}

extension VercelContracts8.V1 {
    public typealias AccessGroups = VercelContracts1.V1.AccessGroups
}

extension VercelContracts8.V1 {
    public typealias AiGateway = VercelContracts1.V1.AiGateway
}

extension VercelContracts8.V1 {
    public typealias Billing = VercelContracts1.V1.Billing
}

extension VercelContracts8.V1 {
    public typealias BulkRedirects = VercelContracts1.V1.BulkRedirects
}

extension VercelContracts8.V1 {
    public typealias Deployments = VercelContracts1.V1.Deployments
}

extension VercelContracts8.V1 {
    public typealias Connect = VercelContracts1.V1.Connect
}

extension VercelContracts8.V1 {
    public typealias Networking = VercelContracts1.V1.Networking
}

extension VercelContracts8.V1 {
    public typealias Projects = VercelContracts2.V1.Projects
}

extension VercelContracts8.V1 {
    public typealias Domains = VercelContracts2.V1.Domains
}

extension VercelContracts8.V1 {
    public typealias Registrar = VercelContracts2.V1.Registrar
}

extension VercelContracts8.V1 {
    public typealias LogDrains = VercelContracts2.V1.LogDrains
}

extension VercelContracts8.V1 {
    public typealias Drains = VercelContracts2.V1.Drains
}

extension VercelContracts8.V1 {
    public typealias Drives = VercelContracts3.V1.Drives
}

extension VercelContracts8.V1 {
    public typealias EdgeCache = VercelContracts3.V1.EdgeCache
}

extension VercelContracts8.V1 {
    public typealias GlobalConfig = VercelContracts3.V1.GlobalConfig
}

extension VercelContracts8.V1 {
    public typealias Env = VercelContracts3.V1.Env
}

extension VercelContracts8.V1 {
    public typealias Events = VercelContracts3.V1.Events
}

extension VercelContracts8.V1 {
    public typealias Teams = VercelContracts3.V1.Teams
}

extension VercelContracts8.V1 {
    public typealias Integrations = VercelContracts3.V1.Integrations
}

extension VercelContracts8.V1 {
    public typealias Installations = VercelContracts3.V1.Installations
}

extension VercelContracts8.V1 {
    public typealias ApiKeys = VercelContracts3.V1.ApiKeys
}

extension VercelContracts8.V1 {
    public typealias Kms = VercelContracts4.V1.Kms
}

extension VercelContracts8.V1 {
    public typealias Microfrontends = VercelContracts4.V1.Microfrontends
}

extension VercelContracts8.V1 {
    public typealias Organizations = VercelContracts4.V1.Organizations
}

extension VercelContracts8.V1 {
    public typealias Security = VercelContracts4.V1.Security
}

extension VercelContracts8.V1 {
    public typealias Storage = VercelContracts4.V1.Storage
}

extension VercelContracts8.V1 {
    public typealias User = VercelContracts4.V1.User
}

extension VercelContracts8.V1 {
    public typealias Vcr = VercelContracts4.V1.Vcr
}

extension VercelContracts8.V1 {
    public typealias VercelCi = VercelContracts5.V1.VercelCi
}

extension VercelContracts8.V1 {
    public typealias Query = VercelContracts5.V1.Query
}

extension VercelContracts8.V1 {
    public typealias Webhooks = VercelContracts5.V1.Webhooks
}
