public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_4

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExtendSessionTimeoutReply: Hashable, Sendable, JSON.Coded {
        public var session: Vercel.Session

        public init(session: Vercel.Session) {
            self.session = session
        }
    }
}
