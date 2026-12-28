import Vercel_Contracts_20
import Vercel_Contracts_6
public import Vercel_Types
public import Vercel_Types_2

extension Vercel.Path.V1.Events {
    public struct Types: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Events {
    public var types: Vercel.Path.V1.Events.Types { .init(contract: contract) }
}

extension Vercel.Path.V1.Events.Types {
    public func list(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> Vercel.ListEventTypesResponse {
        try await self.contract.v1.events.types.list(VercelContracts6.V1.Events.Types.Request.ListQuery(teamId: teamId, slug: slug))
    }
}
