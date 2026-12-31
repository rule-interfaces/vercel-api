public import Coder
public import IETF_RFC_3986
public import JSON
public import Vercel_Calls_1
public import Vercel_Contracts_5
public import Vercel_Types_4

extension Vercel.Path.V2.Deployment {
    public struct CheckRun: Sendable {
        package let contract: VercelContracts.API
        package let deploymentId: String
        package let checkRunId: String
    }
}

extension Vercel.Path.V2.Deployment {
    public func checkRun(_ checkRunId: String) -> Vercel.Path.V2.Deployment.CheckRun { .init(contract: contract, deploymentId: deploymentId, checkRunId: checkRunId) }
}

extension Vercel.Path.V2.Deployment.CheckRun {
    public func get(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> Vercel.Runs {
        try await self.contract.v2.deployments.checkRuns.get(
            deploymentId: self.deploymentId,
            checkRunId: self.checkRunId,
            VercelContracts5.V2.Deployments.CheckRuns.Request.GetQuery(teamId: teamId, slug: slug)
        )
    }

    public func update(
        teamId: String? = nil,
        slug: String? = nil,
        externalId: String? = nil,
        externalUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        status: VercelContracts5.V2.Deployments.CheckRuns.Request.Update.Status? = nil,
        output: JSON? = nil,
        completedAt: Double? = nil,
        conclusion: VercelContracts5.V2.Deployments.CheckRuns.Request.Update.Conclusion? = nil,
        conclusionText: String? = nil
    ) async throws(Vercel.Failure) -> Vercel.Runs {
        try await self.contract.v2.deployments.checkRuns.update(
            deploymentId: self.deploymentId,
            checkRunId: self.checkRunId,
            VercelContracts5.V2.Deployments.CheckRuns.Request.UpdateQuery(teamId: teamId, slug: slug),
            VercelContracts5.V2.Deployments.CheckRuns.Request.Update(
                externalId: externalId,
                externalUrl: externalUrl,
                status: status,
                output: output,
                completedAt: completedAt,
                conclusion: conclusion,
                conclusionText: conclusionText
            )
        )
    }
}
