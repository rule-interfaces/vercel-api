public import Vercel_Contracts_5
public import Vercel_Types
public import Vercel_Types_1

extension Vercel.Path.V8 {
    public struct Certs: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V8 {
    public var certs: Vercel.Path.V8.Certs { .init(contract: contract) }
}

extension Vercel.Path.V8.Certs {
    public func list(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts5.V8.Certs.Reply.List {
        try await self.contract.v8.certs.list(VercelContracts5.V8.Certs.Request.ListQuery(teamId: teamId, slug: slug))
    }

    public func create(_ query: VercelContracts5.V8.Certs.Request.CreateQuery, _ request: VercelContracts5.V8.Certs.Request.Create) async throws(Vercel.Failure) -> Vercel.GetCertByIdReply {
        try await self.contract.v8.certs.create(query, request)
    }

    public func replace(_ query: VercelContracts5.V8.Certs.Request.ReplaceQuery, _ request: VercelContracts5.V8.Certs.Request.Replace) async throws(Vercel.Failure) -> Vercel.GetCertByIdReply {
        try await self.contract.v8.certs.replace(query, request)
    }
}
