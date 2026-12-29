import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProtectionConfig: Hashable, Sendable, JSON.Coded {
        @Named("sandboxUrls")
        public var sandboxUrls: Vercel.ProtectionConfig.SandboxUrls?

        public init(sandboxUrls: Vercel.ProtectionConfig.SandboxUrls? = nil) {
            self.sandboxUrls = sandboxUrls
        }
    }
}

extension Vercel.ProtectionConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxUrls: Hashable, Sendable, JSON.Coded {
        @Named("inheritDeploymentProtection")
        public var inheritDeploymentProtection: Bool?

        public init(inheritDeploymentProtection: Bool? = nil) {
            self.inheritDeploymentProtection = inheritDeploymentProtection
        }
    }
}
