import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Version: Hashable, Sendable, JSON.Coded {
        @Named("createdBy")
        public var createdBy: String
        public var id: String
        public var key: String
        @Named("lastModified")
        public var lastModified: Double
        public var alias: String?
        public var creator: Vercel.Version.Creator?
        @Named("isLive")
        public var isLive: Bool?
        @Named("isStaging")
        public var isStaging: Bool?
        public var name: String?
        @Named("redirectCount")
        public var redirectCount: Double?

        public init(
            createdBy: String,
            id: String,
            key: String,
            lastModified: Double,
            alias: String? = nil,
            creator: Vercel.Version.Creator? = nil,
            isLive: Bool? = nil,
            isStaging: Bool? = nil,
            name: String? = nil,
            redirectCount: Double? = nil
        ) {
            self.createdBy = createdBy
            self.id = id
            self.key = key
            self.lastModified = lastModified
            self.alias = alias
            self.creator = creator
            self.isLive = isLive
            self.isStaging = isStaging
            self.name = name
            self.redirectCount = redirectCount
        }
    }
}

extension Vercel.Version {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Creator: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: String
        public var name: String?

        public init(id: String, type: String, name: String? = nil) {
            self.id = id
            self.type = type
            self.name = name
        }
    }
}
