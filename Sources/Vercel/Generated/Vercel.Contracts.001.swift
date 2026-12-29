public import HTTP
public import HTTP_Router_Interface
public import Interface
public import Vercel_Contracts_1
public import Vercel_Contracts_2
public import Vercel_Contracts_3
public import Vercel_Contracts_4
public import Vercel_Contracts_5
public import Vercel_Contracts_6
public import Vercel_Contracts_7

extension VercelContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var v1: VercelContracts7.V1 { get }
            var aiGateway: VercelContracts5.AiGateway { get }
            var v8: VercelContracts5.V8 { get }
            var v2: VercelContracts5.V2 { get }
            var v3: VercelContracts6.V3 { get }
            var v13: VercelContracts6.V13 { get }
            var v12: VercelContracts6.V12 { get }
            var v5: VercelContracts6.V5 { get }
            var domains: VercelContracts6.Domains { get }
            var v6: VercelContracts6.V6 { get }
            var v9: VercelContracts6.V9 { get }
            var v7: VercelContracts6.V7 { get }
            var v10: VercelContracts6.V10 { get }
            var v11: VercelContracts6.V11 { get }
            var projects: VercelContracts6.Projects { get }
            var v4: VercelContracts6.V4 { get }
            var speedInsights: VercelContracts6.SpeedInsights { get }
            var storage: VercelContracts6.Storage { get }
            var web: VercelContracts6.Web { get }
            var aliases: VercelContracts6.Aliases { get }
        }
    }
}

extension VercelContracts.API: HTTP.Interface {}

extension VercelContracts.API {
    public typealias V1 = VercelContracts7.V1
}

extension VercelContracts.API {
    public typealias AiGateway = VercelContracts5.AiGateway
}

extension VercelContracts.API {
    public typealias V8 = VercelContracts5.V8
}

extension VercelContracts.API {
    public typealias V2 = VercelContracts5.V2
}

extension VercelContracts.API {
    public typealias V3 = VercelContracts6.V3
}

extension VercelContracts.API {
    public typealias V13 = VercelContracts6.V13
}

extension VercelContracts.API {
    public typealias V12 = VercelContracts6.V12
}

extension VercelContracts.API {
    public typealias V5 = VercelContracts6.V5
}

extension VercelContracts.API {
    public typealias Domains = VercelContracts6.Domains
}

extension VercelContracts.API {
    public typealias V6 = VercelContracts6.V6
}

extension VercelContracts.API {
    public typealias V9 = VercelContracts6.V9
}

extension VercelContracts.API {
    public typealias V7 = VercelContracts6.V7
}

extension VercelContracts.API {
    public typealias V10 = VercelContracts6.V10
}

extension VercelContracts.API {
    public typealias V11 = VercelContracts6.V11
}

extension VercelContracts.API {
    public typealias Projects = VercelContracts6.Projects
}

extension VercelContracts.API {
    public typealias V4 = VercelContracts6.V4
}

extension VercelContracts.API {
    public typealias SpeedInsights = VercelContracts6.SpeedInsights
}

extension VercelContracts.API {
    public typealias Storage = VercelContracts6.Storage
}

extension VercelContracts.API {
    public typealias Web = VercelContracts6.Web
}

extension VercelContracts.API {
    public typealias Aliases = VercelContracts6.Aliases
}
