public import Vercel_Contracts_2
import Vercel_Contracts_7
public import Vercel_Types_2
public import Vercel_Types_3

extension Vercel.Path.V1.Drains {
    public struct Test: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V1.Drains {
    public var test: Vercel.Path.V1.Drains.Test { .init(contract: contract) }
}

extension Vercel.Path.V1.Drains.Test {
    public func create(
        schemas: [String: Vercel.Schemas2],
        delivery: Vercel.Delivery2,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts2.V1.Drains.Test.Reply.Create {
        try await self.contract.v1.drains.test.create(
            VercelContracts2.V1.Drains.Test.Request.CreateQuery(teamId: teamId, slug: slug),
            VercelContracts2.V1.Drains.Test.Request.Create(schemas: schemas, delivery: delivery)
        )
    }
}
