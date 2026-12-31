public import HTTP
public import HTTP_Router_Reply
public import Vercel_Calls_1
public import Vercel_Contracts_3
import Vercel_Contracts_7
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

    public func update(
        teamId: String? = nil,
        slug: String? = nil,
        projectId: String? = nil,
        maxSizeBytes: Int64? = nil,
        region: VercelContracts3.V1.Drives.Request.Update.Region? = nil
    ) async throws(Vercel.Failure) -> Vercel.GetDriveV1Reply {
        try await self.contract.v1.drives.update(
            name: self.name,
            VercelContracts3.V1.Drives.Request.UpdateQuery(teamId: teamId, slug: slug),
            VercelContracts3.V1.Drives.Request.Update(projectId: projectId, maxSizeBytes: maxSizeBytes, region: region)
        ).body
    }

    public func delete(projectId: String? = nil, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> Vercel.GetDriveV1Reply {
        try await self.contract.v1.drives.delete(name: self.name, VercelContracts3.V1.Drives.Request.DeleteQuery(projectId: projectId, teamId: teamId, slug: slug))
    }

    public func fork(name: String, projectId: String? = nil, teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> Vercel.GetDriveV1Reply {
        try await self.contract.v1.drives.fork(
            name: self.name,
            VercelContracts3.V1.Drives.Request.ForkQuery(projectId: projectId, teamId: teamId, slug: slug),
            VercelContracts3.V1.Drives.Request.Fork(name: name)
        )
    }

    public func updateReply(
        teamId: String? = nil,
        slug: String? = nil,
        projectId: String? = nil,
        maxSizeBytes: Int64? = nil,
        region: VercelContracts3.V1.Drives.Request.Update.Region? = nil
    ) async throws(Vercel.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Vercel.GetDriveV1Reply> {
        try await self.contract.v1.drives.update(
            name: self.name,
            VercelContracts3.V1.Drives.Request.UpdateQuery(teamId: teamId, slug: slug),
            VercelContracts3.V1.Drives.Request.Update(projectId: projectId, maxSizeBytes: maxSizeBytes, region: region)
        )
    }
}
