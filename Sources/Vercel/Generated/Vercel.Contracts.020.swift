public import Vercel_Contracts_1
import Vercel_Contracts_7
public import Vercel_Types
public import Vercel_Types_3

extension Vercel.Path.V1.Connect {
    public struct Connectors: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Connect {
    public var connectors: Vercel.Path.V1.Connect.Connectors { .init(contract: contract) }
}

extension Vercel.Path.V1.Connect.Connectors {
    public func create(
        _ query: VercelContracts1.V1.Connect.Connectors.Request.CreateQuery,
        _ request: VercelContracts1.V1.Connect.Connectors.Request.Create
    ) async throws(Vercel.Failure) -> Vercel.ConnectConnectorCreateResult {
        try await self.contract.v1.connect.connectors.create(query, request)
    }
}
