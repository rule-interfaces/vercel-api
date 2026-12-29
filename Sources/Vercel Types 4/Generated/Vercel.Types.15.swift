import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_3

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentPolicy: Hashable, Sendable, JSON.Coded {
        @Named("deploymentSources")
        public var deploymentSources: [Vercel.DeploymentSources]?
        @Named("gitSources")
        public var gitSources: [Vercel.GitSources]?

        public init(deploymentSources: [Vercel.DeploymentSources]? = nil, gitSources: [Vercel.GitSources]? = nil) {
            self.deploymentSources = deploymentSources
            self.gitSources = gitSources
        }
    }
}
