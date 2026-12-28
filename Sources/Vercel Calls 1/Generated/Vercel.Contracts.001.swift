public import HTTP
public import HTTP_Router_Interface
public import Interface
public import Vercel_Contracts_1
public import Vercel_Contracts_10
public import Vercel_Contracts_11
public import Vercel_Contracts_12
public import Vercel_Contracts_13
public import Vercel_Contracts_14
public import Vercel_Contracts_15
public import Vercel_Contracts_16
public import Vercel_Contracts_17
public import Vercel_Contracts_18
public import Vercel_Contracts_19
public import Vercel_Contracts_2
public import Vercel_Contracts_20
public import Vercel_Contracts_3
public import Vercel_Contracts_4
public import Vercel_Contracts_5
public import Vercel_Contracts_6
public import Vercel_Contracts_7
public import Vercel_Contracts_8
public import Vercel_Contracts_9

extension VercelContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var v1: VercelContracts20.V1 { get }
            var aiGateway: VercelContracts10.AiGateway { get }
            var v8: VercelContracts10.V8 { get }
            var v2: VercelContracts18.V2 { get }
            var v3: VercelContracts11.V3 { get }
            var v13: VercelContracts19.V13 { get }
            var v12: VercelContracts11.V12 { get }
            var v5: VercelContracts11.V5 { get }
            var domains: VercelContracts11.Domains { get }
            var v6: VercelContracts11.V6 { get }
            var v9: VercelContracts19.V9 { get }
            var v7: VercelContracts11.V7 { get }
            var v10: VercelContracts19.V10 { get }
            var v11: VercelContracts12.V11 { get }
            var projects: VercelContracts12.Projects { get }
            var v4: VercelContracts12.V4 { get }
            var speedInsights: VercelContracts12.SpeedInsights { get }
            var storage: VercelContracts12.Storage { get }
            var web: VercelContracts12.Web { get }
            var aliases: VercelContracts12.Aliases { get }
        }
    }
}

extension VercelContracts.API: HTTP.Interface {}

extension VercelContracts.API {
    public typealias V1 = VercelContracts20.V1
}

extension VercelContracts.API {
    public typealias AiGateway = VercelContracts10.AiGateway
}

extension VercelContracts.API {
    public typealias V8 = VercelContracts10.V8
}

extension VercelContracts.API {
    public typealias V2 = VercelContracts18.V2
}

extension VercelContracts.API {
    public typealias V3 = VercelContracts11.V3
}

extension VercelContracts.API {
    public typealias V13 = VercelContracts19.V13
}

extension VercelContracts.API {
    public typealias V12 = VercelContracts11.V12
}

extension VercelContracts.API {
    public typealias V5 = VercelContracts11.V5
}

extension VercelContracts.API {
    public typealias Domains = VercelContracts11.Domains
}

extension VercelContracts.API {
    public typealias V6 = VercelContracts11.V6
}

extension VercelContracts.API {
    public typealias V9 = VercelContracts19.V9
}

extension VercelContracts.API {
    public typealias V7 = VercelContracts11.V7
}

extension VercelContracts.API {
    public typealias V10 = VercelContracts19.V10
}

extension VercelContracts.API {
    public typealias V11 = VercelContracts12.V11
}

extension VercelContracts.API {
    public typealias Projects = VercelContracts12.Projects
}

extension VercelContracts.API {
    public typealias V4 = VercelContracts12.V4
}

extension VercelContracts.API {
    public typealias SpeedInsights = VercelContracts12.SpeedInsights
}

extension VercelContracts.API {
    public typealias Storage = VercelContracts12.Storage
}

extension VercelContracts.API {
    public typealias Web = VercelContracts12.Web
}

extension VercelContracts.API {
    public typealias Aliases = VercelContracts12.Aliases
}
