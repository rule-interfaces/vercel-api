import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Targets2: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var note: String?

        public init(value: String, note: String? = nil) {
            self.value = value
            self.note = note
        }
    }
}

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Version2: Hashable, Sendable, JSON.Coded {
        @Named("createdBy")
        public var createdBy: String
        public var id: String
        @Named("lastModified")
        public var lastModified: Double
        @Named("s3Key")
        public var s3Key: String
        public var alias: String?
        @Named("isLive")
        public var isLive: Bool?
        @Named("isStaging")
        public var isStaging: Bool?
        @Named("ruleCount")
        public var ruleCount: Double?

        public init(createdBy: String, id: String, lastModified: Double, s3Key: String, alias: String? = nil, isLive: Bool? = nil, isStaging: Bool? = nil, ruleCount: Double? = nil) {
            self.createdBy = createdBy
            self.id = id
            self.lastModified = lastModified
            self.s3Key = s3Key
            self.alias = alias
            self.isLive = isLive
            self.isStaging = isStaging
            self.ruleCount = ruleCount
        }
    }
}
