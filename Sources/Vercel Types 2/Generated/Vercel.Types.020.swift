public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Schemas2: Hashable, Sendable, JSON.Coded {
        public var version: String

        public init(version: String) {
            self.version = version
        }
    }
}
