import Vercel_Contracts_20
public import Vercel_Contracts_5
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
        _ query: VercelContracts5.V1.Drains.Test.Request.CreateQuery,
        _ request: VercelContracts5.V1.Drains.Test.Request.Create
    ) async throws(Vercel.Failure) -> VercelContracts5.V1.Drains.Test.Reply.Create {
        try await self.contract.v1.drains.test.create(query, request)
    }
}
