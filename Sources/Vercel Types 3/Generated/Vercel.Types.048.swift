import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_2

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DefaultProjectJobs: Hashable, Sendable, JSON.Coded {
        @Named("flag-definitions-present")
        public var flagDefinitionsPresent: Vercel.Next?
        @Named("health-check")
        public var healthCheck: Vercel.Next?
        public var lint: Vercel.Next?
        @Named("mfe-config-present")
        public var mfeConfigPresent: Vercel.Next?
        public var typecheck: Vercel.Next?

        public init(flagDefinitionsPresent: Vercel.Next? = nil, healthCheck: Vercel.Next? = nil, lint: Vercel.Next? = nil, mfeConfigPresent: Vercel.Next? = nil, typecheck: Vercel.Next? = nil) {
            self.flagDefinitionsPresent = flagDefinitionsPresent
            self.healthCheck = healthCheck
            self.lint = lint
            self.mfeConfigPresent = mfeConfigPresent
            self.typecheck = typecheck
        }
    }
}
