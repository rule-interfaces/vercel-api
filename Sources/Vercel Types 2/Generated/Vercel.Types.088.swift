import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PasswordProtection: Hashable, Sendable, JSON.Coded {
        @Named("deploymentType")
        public var deploymentType: String

        public init(deploymentType: String) {
            self.deploymentType = deploymentType
        }
    }
}
