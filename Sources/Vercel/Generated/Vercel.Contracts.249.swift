public import HTTP
public import HTTP_Router_Reply
public import Vercel_Contracts_3
import Vercel_Contracts_7
public import Vercel_Types
public import Vercel_Types_3

extension Vercel.Path.V1 {
    public struct Drive: Sendable {
        package let contract: VercelContracts.API
        package let name: String
    }
}

extension Vercel.Path.V1 {
    public func drive(_ name: String) -> Vercel.Path.V1.Drive { .init(contract: contract, name: name) }
}

extension Vercel.Path.V1.Drive {
    public func get(projectId: String? = nil, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> Vercel.GetDriveV1Reply {
        try await self.contract.v1.drives.get(name: self.name, VercelContracts3.V1.Drives.Request.GetQuery(projectId: projectId, teamId: teamId, slug: slug))
    }

    public func update(_ query: VercelContracts3.V1.Drives.Request.UpdateQuery, _ request: VercelContracts3.V1.Drives.Request.Update) async throws(Vercel.Failure) -> Vercel.GetDriveV1Reply {
        try await self.contract.v1.drives.update(name: self.name, query, request).body
    }

    public func delete(projectId: String? = nil, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> Vercel.GetDriveV1Reply {
        try await self.contract.v1.drives.delete(name: self.name, VercelContracts3.V1.Drives.Request.DeleteQuery(projectId: projectId, teamId: teamId, slug: slug))
    }

    public func fork(_ query: VercelContracts3.V1.Drives.Request.ForkQuery, _ request: VercelContracts3.V1.Drives.Request.Fork) async throws(Vercel.Failure) -> Vercel.GetDriveV1Reply {
        try await self.contract.v1.drives.fork(name: self.name, query, request)
    }

    public func updateReply(
        _ query: VercelContracts3.V1.Drives.Request.UpdateQuery,
        _ request: VercelContracts3.V1.Drives.Request.Update
    ) async throws(Vercel.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Vercel.GetDriveV1Reply> {
        try await self.contract.v1.drives.update(name: self.name, query, request)
    }
}
