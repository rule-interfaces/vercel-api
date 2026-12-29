import Vercel_Contracts_3
import Vercel_Contracts_7
public import Vercel_Types
public import Vercel_Types_3

extension Vercel.Path.V1 {
    public struct Events: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1 {
    public var events: Vercel.Path.V1.Events { .init(contract: contract) }
}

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
        try await self.contract.v1.events.types.list(VercelContracts3.V1.Events.Types.Request.ListQuery(teamId: teamId, slug: slug))
    }
}
