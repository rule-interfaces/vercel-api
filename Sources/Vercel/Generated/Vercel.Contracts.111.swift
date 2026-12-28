public import Byte
public import Vercel_Calls_1
public import Vercel_Contracts_10
public import Vercel_Types

extension Vercel.Path.V8 {
    public struct Artifact: Sendable {
        package let contract: VercelContracts.API
        package let hash: String
    }
}

extension Vercel.Path.V8 {
    public func artifact(_ hash: String) -> Vercel.Path.V8.Artifact { .init(contract: contract, hash: hash) }
}

extension Vercel.Path.V8.Artifact {
    public func get(_ query: VercelContracts10.V8.Artifacts.Request.GetQuery, _ headers: VercelContracts10.V8.Artifacts.Request.GetHeaders) async throws(Vercel.Failure) -> String {
        try await self.contract.v8.artifacts.get(hash: self.hash, query, headers)
    }

    public func replace(
        _ query: VercelContracts10.V8.Artifacts.Request.ReplaceQuery,
        _ headers: VercelContracts10.V8.Artifacts.Request.ReplaceHeaders,
        _ request: [Byte]
    ) async throws(Vercel.Failure) -> VercelContracts10.V8.Artifacts.Reply.Replace {
        try await self.contract.v8.artifacts.replace(hash: self.hash, query, headers, request)
    }

    public func head(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) {
        try await self.contract.v8.artifacts.head(hash: self.hash, VercelContracts10.V8.Artifacts.Request.HeadQuery(teamId: teamId, slug: slug))
    }
}
