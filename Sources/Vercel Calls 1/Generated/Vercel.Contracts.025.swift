import Vercel_Contracts_20
public import Vercel_Contracts_4
public import Vercel_Types
public import Vercel_Types_2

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
        _ query: VercelContracts4.V1.Connect.Connectors.Request.CreateQuery,
        _ request: VercelContracts4.V1.Connect.Connectors.Request.Create
    ) async throws(Vercel.Failure) -> Vercel.ConnectConnectorCreateResult {
        try await self.contract.v1.connect.connectors.create(query, request)
    }
}
