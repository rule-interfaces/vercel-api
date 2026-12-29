public import Vercel_Contracts_6
public import Vercel_Types

extension Vercel.Path.Projects {
    public struct TransferRequestStep: Sendable {
        package let contract: VercelContracts.API
        package let code: String
    }
}

extension Vercel.Path.Projects {
    public func transferRequest(_ code: String) -> Vercel.Path.Projects.TransferRequestStep { .init(contract: contract, code: code) }
}

extension Vercel.Path.Projects.TransferRequestStep {
    public func replace(
        _ query: VercelContracts6.Projects.TransferRequest.Request.ReplaceQuery,
        _ request: VercelContracts6.Projects.TransferRequest.Request.Replace
    ) async throws(Vercel.Failure) -> VercelContracts6.Projects.TransferRequest.Reply.Replace {
        try await self.contract.projects.transferRequest.replace(code: self.code, query, request)
    }
}
