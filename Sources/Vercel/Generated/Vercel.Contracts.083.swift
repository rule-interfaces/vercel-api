public import Vercel_Contracts_3
import Vercel_Contracts_7
public import Vercel_Types

extension Vercel.Path.V1.Integrations {
    public struct LogDrains: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Integrations {
    public var logDrains: Vercel.Path.V1.Integrations.LogDrains { .init(contract: contract) }
}

extension Vercel.Path.V1.Integrations {
    public struct Resource: Sendable {
        package let contract: VercelContracts.API
        package let resource: String
    }
}

extension Vercel.Path.V1.Integrations {
    public func resource(_ resource: String) -> Vercel.Path.V1.Integrations.Resource { .init(contract: contract, resource: resource) }
}

extension Vercel.Path.V1.Integrations.Resource {
    public func token(
        _ query: VercelContracts3.V1.Integrations.Resources.Request.TokenQuery,
        _ request: VercelContracts3.V1.Integrations.Resources.Request.Token
    ) async throws(Vercel.Failure) -> VercelContracts3.V1.Integrations.Resources.Reply.Token {
        try await self.contract.v1.integrations.resources.token(resource: self.resource, query, request)
    }
}
