public import Vercel_Calls_1
public import Vercel_Contracts_10
public import Vercel_Types

extension Vercel.Path.V8 {
    public struct Certs: Sendable {
        package let contract: VercelContracts.API
    }
}

extension Vercel.Path.V8 {
    public var certs: Vercel.Path.V8.Certs { .init(contract: contract) }
}

extension Vercel.Path.V8.Certs {
    public func list(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> VercelContracts10.V8.Certs.Reply.List {
        try await self.contract.v8.certs.list(VercelContracts10.V8.Certs.Request.ListQuery(teamId: teamId, slug: slug))
    }

    public func create(
        _ query: VercelContracts10.V8.Certs.Request.CreateQuery,
        _ request: VercelContracts10.V8.Certs.Request.Create
    ) async throws(Vercel.Failure) -> VercelContracts10.V8.Certs.Reply.Create {
        try await self.contract.v8.certs.create(query, request)
    }

    public func replace(
        _ query: VercelContracts10.V8.Certs.Request.ReplaceQuery,
        _ request: VercelContracts10.V8.Certs.Request.Replace
    ) async throws(Vercel.Failure) -> VercelContracts10.V8.Certs.Reply.Replace {
        try await self.contract.v8.certs.replace(query, request)
    }
}
