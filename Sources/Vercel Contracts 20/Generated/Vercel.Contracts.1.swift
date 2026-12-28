public import HTTP
public import HTTP_Router_Interface
public import Interface
public import Vercel_Contracts_1
public import Vercel_Contracts_13
public import Vercel_Contracts_14
public import Vercel_Contracts_19
public import Vercel_Contracts_2
public import Vercel_Contracts_3
public import Vercel_Contracts_4
public import Vercel_Contracts_5
public import Vercel_Contracts_6
public import Vercel_Contracts_7
public import Vercel_Contracts_8
public import Vercel_Contracts_9

extension VercelContracts20 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var perimeters: VercelContracts4.V1.Perimeters { get }
            var observability: VercelContracts4.V1.Observability { get }
            var accessGroups: VercelContracts4.V1.AccessGroups { get }
            var aiGateway: VercelContracts4.V1.AiGateway { get }
            var billing: VercelContracts4.V1.Billing { get }
            var bulkRedirects: VercelContracts4.V1.BulkRedirects { get }
            var deployments: VercelContracts4.V1.Deployments { get }
            var connect: VercelContracts4.V1.Connect { get }
            var networking: VercelContracts4.V1.Networking { get }
            var projects: VercelContracts19.V1.Projects { get }
            var domains: VercelContracts4.V1.Domains { get }
            var registrar: VercelContracts5.V1.Registrar { get }
            var logDrains: VercelContracts5.V1.LogDrains { get }
            var drains: VercelContracts5.V1.Drains { get }
            var drives: VercelContracts5.V1.Drives { get }
            var edgeCache: VercelContracts5.V1.EdgeCache { get }
            var globalConfig: VercelContracts6.V1.GlobalConfig { get }
            var env: VercelContracts6.V1.Env { get }
            var events: VercelContracts6.V1.Events { get }
            var teams: VercelContracts6.V1.Teams { get }
            var integrations: VercelContracts6.V1.Integrations { get }
            var installations: VercelContracts6.V1.Installations { get }
            var apiKeys: VercelContracts7.V1.ApiKeys { get }
            var kms: VercelContracts7.V1.Kms { get }
            var microfrontends: VercelContracts7.V1.Microfrontends { get }
            var organizations: VercelContracts8.V1.Organizations { get }
            var security: VercelContracts19.V1.Security { get }
            var storage: VercelContracts8.V1.Storage { get }
            var user: VercelContracts8.V1.User { get }
            var vcr: VercelContracts8.V1.Vcr { get }
            var vercelCi: VercelContracts8.V1.VercelCi { get }
            var query: VercelContracts8.V1.Query { get }
            var webhooks: VercelContracts9.V1.Webhooks { get }
        }
    }
}

extension VercelContracts20.V1: HTTP.Interface {}

extension VercelContracts20.V1 {
    public typealias Perimeters = VercelContracts4.V1.Perimeters
}

extension VercelContracts20.V1 {
    public typealias Observability = VercelContracts4.V1.Observability
}

extension VercelContracts20.V1 {
    public typealias AccessGroups = VercelContracts4.V1.AccessGroups
}

extension VercelContracts20.V1 {
    public typealias AiGateway = VercelContracts4.V1.AiGateway
}

extension VercelContracts20.V1 {
    public typealias Billing = VercelContracts4.V1.Billing
}

extension VercelContracts20.V1 {
    public typealias BulkRedirects = VercelContracts4.V1.BulkRedirects
}

extension VercelContracts20.V1 {
    public typealias Deployments = VercelContracts4.V1.Deployments
}

extension VercelContracts20.V1 {
    public typealias Connect = VercelContracts4.V1.Connect
}

extension VercelContracts20.V1 {
    public typealias Networking = VercelContracts4.V1.Networking
}

extension VercelContracts20.V1 {
    public typealias Projects = VercelContracts19.V1.Projects
}

extension VercelContracts20.V1 {
    public typealias Domains = VercelContracts4.V1.Domains
}

extension VercelContracts20.V1 {
    public typealias Registrar = VercelContracts5.V1.Registrar
}

extension VercelContracts20.V1 {
    public typealias LogDrains = VercelContracts5.V1.LogDrains
}

extension VercelContracts20.V1 {
    public typealias Drains = VercelContracts5.V1.Drains
}

extension VercelContracts20.V1 {
    public typealias Drives = VercelContracts5.V1.Drives
}

extension VercelContracts20.V1 {
    public typealias EdgeCache = VercelContracts5.V1.EdgeCache
}

extension VercelContracts20.V1 {
    public typealias GlobalConfig = VercelContracts6.V1.GlobalConfig
}

extension VercelContracts20.V1 {
    public typealias Env = VercelContracts6.V1.Env
}

extension VercelContracts20.V1 {
    public typealias Events = VercelContracts6.V1.Events
}

extension VercelContracts20.V1 {
    public typealias Teams = VercelContracts6.V1.Teams
}

extension VercelContracts20.V1 {
    public typealias Integrations = VercelContracts6.V1.Integrations
}

extension VercelContracts20.V1 {
    public typealias Installations = VercelContracts6.V1.Installations
}

extension VercelContracts20.V1 {
    public typealias ApiKeys = VercelContracts7.V1.ApiKeys
}

extension VercelContracts20.V1 {
    public typealias Kms = VercelContracts7.V1.Kms
}

extension VercelContracts20.V1 {
    public typealias Microfrontends = VercelContracts7.V1.Microfrontends
}

extension VercelContracts20.V1 {
    public typealias Organizations = VercelContracts8.V1.Organizations
}

extension VercelContracts20.V1 {
    public typealias Security = VercelContracts19.V1.Security
}

extension VercelContracts20.V1 {
    public typealias Storage = VercelContracts8.V1.Storage
}

extension VercelContracts20.V1 {
    public typealias User = VercelContracts8.V1.User
}

extension VercelContracts20.V1 {
    public typealias Vcr = VercelContracts8.V1.Vcr
}

extension VercelContracts20.V1 {
    public typealias VercelCi = VercelContracts8.V1.VercelCi
}

extension VercelContracts20.V1 {
    public typealias Query = VercelContracts8.V1.Query
}

extension VercelContracts20.V1 {
    public typealias Webhooks = VercelContracts9.V1.Webhooks
}
