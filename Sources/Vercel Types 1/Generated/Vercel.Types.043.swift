import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Blobs: Hashable, Sendable, JSON.Coded {
        @Named("isDefaultApp")
        public var isDefaultApp: Bool?

        public init(isDefaultApp: Bool? = nil) {
            self.isDefaultApp = isDefaultApp
        }
    }
}

extension Vercel {
    @Coded(keys: .snake)
    public struct Crons2: Hashable, Sendable, JSON.Coded {
        public var definitions: [Vercel.Crons2.Definitions]
        @Named("enabledAt")
        public var enabledAt: Double
        @Named("updatedAt")
        public var updatedAt: Double
        @Named("deploymentId")
        public var deploymentId: String?
        @Named("disabledAt")
        public var disabledAt: Double?

        public init(definitions: [Vercel.Crons2.Definitions], enabledAt: Double, updatedAt: Double, deploymentId: String? = nil, disabledAt: Double? = nil) {
            self.definitions = definitions
            self.enabledAt = enabledAt
            self.updatedAt = updatedAt
            self.deploymentId = deploymentId
            self.disabledAt = disabledAt
        }
    }
}

extension Vercel.Crons2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Definitions: Hashable, Sendable, JSON.Coded {
        public var host: String
        public var path: String
        public var schedule: String
        public var description: String?
        @Named("hostInferred")
        public var hostInferred: Bool?
        public var source: String?

        public init(host: String, path: String, schedule: String, description: String? = nil, hostInferred: Bool? = nil, source: String? = nil) {
            self.host = host
            self.path = path
            self.schedule = schedule
            self.description = description
            self.hostInferred = hostInferred
            self.source = source
        }
    }
}
