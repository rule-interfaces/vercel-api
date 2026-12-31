public import Vercel_Calls_1
public import Vercel_Contracts_5

extension Vercel.Path.V8 {
    public struct Artifacts: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V8 {
    public var artifacts: Vercel.Path.V8.Artifacts { .init(contract: contract) }
}

extension Vercel.Path.V8.Artifacts {
    public func create(hashes: [String], teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> [String: VercelContracts5.V8.Artifacts.Reply.Create?] {
        try await self.contract.v8.artifacts.create(VercelContracts5.V8.Artifacts.Request.CreateQuery(teamId: teamId, slug: slug), VercelContracts5.V8.Artifacts.Request.Create(hashes: hashes))
    }

    public func delete(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts5.V8.Artifacts.Reply.Delete {
        try await self.contract.v8.artifacts.delete(VercelContracts5.V8.Artifacts.Request.DeleteQuery(teamId: teamId, slug: slug))
    }
}
