public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_3

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StageRoutesReply: Hashable, Sendable, JSON.Coded {
        public var version: Vercel.Version2

        public init(version: Vercel.Version2) {
            self.version = version
        }
    }
}
