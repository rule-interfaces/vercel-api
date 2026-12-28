public import Vercel_Calls_1
public import Vercel_Contracts_10
public import Vercel_Types

extension Vercel.Path.V8.Artifacts {
    public struct Status: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V8.Artifacts {
    public var status: Vercel.Path.V8.Artifacts.Status { .init(contract: contract) }
}

extension Vercel.Path.V8.Artifacts.Status {
    public func get(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts10.V8.Artifacts.Status.Reply.Get {
        try await self.contract.v8.artifacts.status.get(VercelContracts10.V8.Artifacts.Status.Request.GetQuery(teamId: teamId, slug: slug))
    }
}
