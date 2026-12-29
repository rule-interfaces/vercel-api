public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Resources2: Hashable, Sendable, JSON.Coded {
        public var vcpus: Int64?
        public var memory: Int64?

        public init(vcpus: Int64? = nil, memory: Int64? = nil) {
            self.vcpus = vcpus
            self.memory = memory
        }
    }
}
