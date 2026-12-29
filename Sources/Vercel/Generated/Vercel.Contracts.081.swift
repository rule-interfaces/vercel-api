public import Vercel_Contracts_3
import Vercel_Contracts_7
public import Vercel_Types

extension Vercel.Path.V1.Integrations {
    public struct Configuration: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Integrations {
    public var configuration: Vercel.Path.V1.Integrations.Configuration { .init(contract: contract) }
}

extension Vercel.Path.V1.Integrations.Configuration {
    public struct Resolve: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Integrations.Configuration {
    public var resolve: Vercel.Path.V1.Integrations.Configuration.Resolve { .init(contract: contract) }
}

extension Vercel.Path.V1.Integrations.Configuration.Resolve {
    public func create(clientId: String, clientSecret: String) async throws(Vercel.Failure) -> VercelContracts3.V1.Integrations.Configuration.Resolve.Reply.Create {
        try await self.contract.v1.integrations.configuration.resolve.create(VercelContracts3.V1.Integrations.Configuration.Resolve.Request.Create(clientId: clientId, clientSecret: clientSecret))
    }
}
