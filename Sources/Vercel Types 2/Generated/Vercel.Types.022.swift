public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Schemas: Hashable, Sendable, JSON.Coded {
        public var aiGateway: JSON?
        public var analytics: JSON?
        public var auditLog: JSON?
        public var cdnRequest: JSON?
        public var connect: JSON?
        public var log: JSON?
        public var speedInsights: JSON?
        public var trace: JSON?

        public init(
            aiGateway: JSON? = nil,
            analytics: JSON? = nil,
            auditLog: JSON? = nil,
            cdnRequest: JSON? = nil,
            connect: JSON? = nil,
            log: JSON? = nil,
            speedInsights: JSON? = nil,
            trace: JSON? = nil
        ) {
            self.aiGateway = aiGateway
            self.analytics = analytics
            self.auditLog = auditLog
            self.cdnRequest = cdnRequest
            self.connect = connect
            self.log = log
            self.speedInsights = speedInsights
            self.trace = trace
        }
    }
}
