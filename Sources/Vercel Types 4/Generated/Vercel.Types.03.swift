import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_3

extension Vercel {
    @Coded(keys: .snake)
    public struct GetRollingReleaseReply: Hashable, Sendable, JSON.Coded {
        @Named("rollingRelease")
        public var rollingRelease: Vercel.RollingRelease2?

        public init(rollingRelease: Vercel.RollingRelease2? = nil) {
            self.rollingRelease = rollingRelease
        }
    }
}

extension Vercel {
    @Coded(keys: .snake)
    public struct GetProjectTrustedSourcesReply: Hashable, Sendable, JSON.Coded {
        @Named("trustedSources")
        public var trustedSources: Vercel.TrustedSources?

        public init(trustedSources: Vercel.TrustedSources? = nil) {
            self.trustedSources = trustedSources
        }
    }
}
