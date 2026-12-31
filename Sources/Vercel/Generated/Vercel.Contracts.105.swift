public import Byte
public import Vercel_Calls_1
public import Vercel_Contracts_5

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
    public func get(teamId: String? = nil, slug: String? = nil, xArtifactClientCi: String? = nil, xArtifactClientInteractive: Int64? = nil) async throws(Vercel.Failure) -> String {
        try await self.contract.v8.artifacts.get(
            hash: self.hash,
            VercelContracts5.V8.Artifacts.Request.GetQuery(teamId: teamId, slug: slug),
            VercelContracts5.V8.Artifacts.Request.GetHeaders(xArtifactClientCi: xArtifactClientCi, xArtifactClientInteractive: xArtifactClientInteractive)
        )
    }

    public func replace(
        _ query: VercelContracts5.V8.Artifacts.Request.ReplaceQuery,
        _ headers: VercelContracts5.V8.Artifacts.Request.ReplaceHeaders,
        _ request: [Byte]
    ) async throws(Vercel.Failure) -> VercelContracts5.V8.Artifacts.Reply.Replace {
        try await self.contract.v8.artifacts.replace(hash: self.hash, query, headers, request)
    }

    public func head(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) {
        try await self.contract.v8.artifacts.head(hash: self.hash, VercelContracts5.V8.Artifacts.Request.HeadQuery(teamId: teamId, slug: slug))
    }
}
