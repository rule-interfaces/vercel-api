public import JSON
public import Vercel_Calls_1
import Vercel_Contracts_5
public import Vercel_Types_1

extension Vercel.Path.V8 {
    public struct Cert: Sendable {
        package let contract: VercelContracts.API
        package let id: String
    }
}

extension Vercel.Path.V8 {
    public func cert(_ id: String) -> Vercel.Path.V8.Cert { .init(contract: contract, id: id) }
}

extension Vercel.Path.V8.Cert {
    public func get(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> Vercel.GetCertByIdReply {
        try await self.contract.v8.certs.get(id: self.id, VercelContracts5.V8.Certs.Request.GetQuery(teamId: teamId, slug: slug))
    }

    public func delete(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> JSON {
        try await self.contract.v8.certs.delete(id: self.id, VercelContracts5.V8.Certs.Request.DeleteQuery(teamId: teamId, slug: slug))
    }
}
