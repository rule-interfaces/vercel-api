public import Vercel_Calls_1
import Vercel_Contracts_4
import Vercel_Contracts_7
public import Vercel_Types_3

extension Vercel.Path.V1.Microfrontend {
    public struct Config: Sendable {
        package let contract: VercelContracts.API
        package let deploymentId: String
    }
}

extension Vercel.Path.V1.Microfrontend {
    public var config: Vercel.Path.V1.Microfrontend.Config { .init(contract: contract, deploymentId: deploymentId) }
}

extension Vercel.Path.V1.Microfrontend.Config {
    public func get(teamId: String? = nil, slug: String? = nil) async throws(Vercel.Failure) -> Vercel.GetMicrofrontendsConfigReply {
        try await self.contract.v1.microfrontends.config.get(deploymentId: self.deploymentId, VercelContracts4.V1.Microfrontends.Config.Request.GetQuery(teamId: teamId, slug: slug))
    }
}
