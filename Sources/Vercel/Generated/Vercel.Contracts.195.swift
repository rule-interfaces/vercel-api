public import Vercel_Calls_1
public import Vercel_Contracts_10
public import Vercel_Contracts_15
import Vercel_Contracts_19
public import Vercel_Types

extension Vercel.Path.V13 {
    public struct Deployments: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V13 {
    public var deployments: Vercel.Path.V13.Deployments { .init(contract: contract) }
}

extension Vercel.Path.V13.Deployments {
    public func create(
        _ query: VercelContracts10.V13.Deployments.Request.CreateQuery,
        _ request: VercelContracts10.V13.Deployments.Request.Create
    ) async throws(Vercel.Failure) -> VercelContracts15.V13.Deployments.Reply.Create {
        try await self.contract.v13.deployments.create(query, request)
    }
}
