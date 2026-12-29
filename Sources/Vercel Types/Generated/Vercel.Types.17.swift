public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_2
public import Vercel_Types_4

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateSandboxesV2Reply: Hashable, Sendable, JSON.Coded {
        public var routes: [Vercel.SandboxPublicRoute]
        public var sandbox: Vercel.NamedSandbox
        public var session: Vercel.Session

        @inline(never)
        public init(routes: [Vercel.SandboxPublicRoute], sandbox: Vercel.NamedSandbox, session: Vercel.Session) {
            self.routes = routes
            self.sandbox = sandbox
            self.session = session
        }
    }
}
