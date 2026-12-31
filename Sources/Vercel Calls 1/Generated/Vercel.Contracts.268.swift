import Vercel_Contracts_2
import Vercel_Contracts_7
public import Vercel_Types
public import Vercel_Types_2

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
    public func delete(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> Vercel.Project3 {
        try await self.contract.v1.projects.members.delete(idOrName: self.idOrName, uid: self.uid, VercelContracts2.V1.Projects.Members.Request.DeleteQuery(teamId: teamId, slug: slug))
    }
}
