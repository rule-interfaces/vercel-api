public import Vercel_Calls_1
public import Vercel_Contracts_6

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
        teamId: String? = nil,
        slug: String? = nil,
        newProjectName: String? = nil,
        paidFeatures: VercelContracts6.Projects.TransferRequest.Request.Replace.PaidFeatures? = nil,
        acceptedPolicies: [String: VercelContracts6.Projects.TransferRequest.Request.Replace.AcceptedPolicies]? = nil
    ) async throws(Vercel.Failure) -> VercelContracts6.Projects.TransferRequest.Reply.Replace {
        try await self.contract.projects.transferRequest.replace(
            code: self.code,
            VercelContracts6.Projects.TransferRequest.Request.ReplaceQuery(teamId: teamId, slug: slug),
            VercelContracts6.Projects.TransferRequest.Request.Replace(newProjectName: newProjectName, paidFeatures: paidFeatures, acceptedPolicies: acceptedPolicies)
        )
    }
}
