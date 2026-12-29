public import Vercel_Contracts_5
public import Vercel_Types

extension Vercel.Path.V2 {
    public struct Sandbox: Sendable {
        package let contract: VercelContracts.API
        package let name: String
    }
}

extension Vercel.Path.V2 {
    public func sandbox(_ name: String) -> Vercel.Path.V2.Sandbox { .init(contract: contract, name: name) }
}

extension Vercel.Path.V2.Sandbox {
    public func get(projectId: String? = nil, resume: Bool? = nil, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts5.V2.Sandboxes.Reply.Get {
        try await self.contract.v2.sandboxes.get(name: self.name, VercelContracts5.V2.Sandboxes.Request.GetQuery(projectId: projectId, resume: resume, teamId: teamId, slug: slug))
    }

    public func update(
        _ query: VercelContracts5.V2.Sandboxes.Request.UpdateQuery,
        _ request: VercelContracts5.V2.Sandboxes.Request.Update
    ) async throws(Vercel.Failure) -> VercelContracts5.V2.Sandboxes.Reply.Update {
        try await self.contract.v2.sandboxes.update(name: self.name, query, request)
    }

    public func delete(
        projectId: String? = nil,
        deleteOrphanSnapshots: Bool? = nil,
        teamId: String? = nil,
        slug: String? = nil
    ) async throws(Vercel.Failure) -> VercelContracts5.V2.Sandboxes.Reply.Delete {
        try await self.contract.v2.sandboxes.delete(
            name: self.name,
            VercelContracts5.V2.Sandboxes.Request.DeleteQuery(projectId: projectId, deleteOrphanSnapshots: deleteOrphanSnapshots, teamId: teamId, slug: slug)
        )
    }

    public func fork(_ query: VercelContracts5.V2.Sandboxes.Request.ForkQuery, _ request: VercelContracts5.V2.Sandboxes.Request.Fork) async throws(Vercel.Failure) -> Vercel.CreateSandboxesV2Reply {
        try await self.contract.v2.sandboxes.fork(name: self.name, query, request)
    }
}
