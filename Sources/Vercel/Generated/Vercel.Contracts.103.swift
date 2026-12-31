public import Vercel_Calls_1
public import Vercel_Contracts_5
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

    public func create(teamId: String? = nil, slug: String? = nil, cns: [String]? = nil) async throws(Vercel.Failure) -> Vercel.GetCertByIdReply {
        try await self.contract.v8.certs.create(VercelContracts5.V8.Certs.Request.CreateQuery(teamId: teamId, slug: slug), VercelContracts5.V8.Certs.Request.Create(cns: cns))
    }

    public func replace(ca: String, key: String, cert: String, teamId: String? = nil, slug: String? = nil, skipValidation: Bool? = nil) async throws(Vercel.Failure) -> Vercel.GetCertByIdReply {
        try await self.contract.v8.certs.replace(
            VercelContracts5.V8.Certs.Request.ReplaceQuery(teamId: teamId, slug: slug),
            VercelContracts5.V8.Certs.Request.Replace(ca: ca, key: key, cert: cert, skipValidation: skipValidation)
        )
    }
}
