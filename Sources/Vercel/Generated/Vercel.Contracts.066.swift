public import Vercel_Contracts_2
import Vercel_Contracts_7
public import Vercel_Types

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
        _ query: VercelContracts2.V1.Drains.Test.Request.CreateQuery,
        _ request: VercelContracts2.V1.Drains.Test.Request.Create
    ) async throws(Vercel.Failure) -> VercelContracts2.V1.Drains.Test.Reply.Create {
        try await self.contract.v1.drains.test.create(query, request)
    }
}
