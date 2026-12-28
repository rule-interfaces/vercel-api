public import Vercel_Calls_1
public import Vercel_Contracts_1
import Vercel_Contracts_19
import Vercel_Contracts_20
public import Vercel_Types

extension Vercel.Path.V1.Project {
    public struct Member: Sendable {
        package let contract: VercelContracts.API
        package let idOrName: String
        package let uid: String
    }
}

extension Vercel.Path.V1.Project {
    public func member(_ uid: String) -> Vercel.Path.V1.Project.Member { .init(contract: contract, idOrName: idOrName, uid: uid) }
}

extension Vercel.Path.V1.Project.Member {
    public func delete(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts1.V1.Projects.Members.Reply.Delete {
        try await self.contract.v1.projects.members.delete(idOrName: self.idOrName, uid: self.uid, VercelContracts1.V1.Projects.Members.Request.DeleteQuery(teamId: teamId, slug: slug))
    }
}
