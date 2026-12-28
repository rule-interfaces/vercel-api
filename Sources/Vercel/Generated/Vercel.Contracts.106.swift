public import Vercel_Calls_1
public import Vercel_Contracts_10
public import Vercel_Types

extension Vercel.Path.V8 {
    public struct Artifacts: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V8 {
    public var artifacts: Vercel.Path.V8.Artifacts { .init(contract: contract) }
}

extension Vercel.Path.V8.Artifacts {
    public func create(
        _ query: VercelContracts10.V8.Artifacts.Request.CreateQuery,
        _ request: VercelContracts10.V8.Artifacts.Request.Create
    ) async throws(Vercel.Failure) -> [String: VercelContracts10.V8.Artifacts.Reply.Create] {
        try await self.contract.v8.artifacts.create(query, request)
    }

    public func delete(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts10.V8.Artifacts.Reply.Delete {
        try await self.contract.v8.artifacts.delete(VercelContracts10.V8.Artifacts.Request.DeleteQuery(teamId: teamId, slug: slug))
    }
}
