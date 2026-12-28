public import JSON
import Vercel_Contracts_19
import Vercel_Contracts_20
public import Vercel_Contracts_3
public import Vercel_Types

extension Vercel.Path.V1.Security.Firewall {
    public struct Config: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Security.Firewall {
    public var config: Vercel.Path.V1.Security.Firewall.Config { .init(contract: contract) }
}

extension Vercel.Path.V1.Security.Firewall.Config {
    public func get() async throws(Vercel.Failure) -> VercelContracts3.V1.Security.Firewall.Config.Reply.Get { try await self.contract.v1.security.firewall.config.get() }

    public func replace(
        _ query: VercelContracts3.V1.Security.Firewall.Config.Request.ReplaceQuery,
        _ request: VercelContracts3.V1.Security.Firewall.Config.Request.Replace
    ) async throws(Vercel.Failure) -> VercelContracts3.V1.Security.Firewall.Config.Reply.Replace {
        try await self.contract.v1.security.firewall.config.replace(query, request)
    }

    public func update(
        _ query: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateQuery,
        _ request: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody
    ) async throws(Vercel.Failure) -> JSON {
        try await self.contract.v1.security.firewall.config.update(query, request)
    }
}
