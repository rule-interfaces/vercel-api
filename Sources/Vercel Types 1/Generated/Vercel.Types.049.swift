import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IpBuckets: Hashable, Sendable, JSON.Coded {
        public var bucket: String
        public var `default`: Bool?
        @Named("supportUntil")
        public var supportUntil: Double?

        public init(bucket: String, default: Bool? = nil, supportUntil: Double? = nil) {
            self.bucket = bucket
            self.`default` = `default`
            self.supportUntil = supportUntil
        }
    }
}
