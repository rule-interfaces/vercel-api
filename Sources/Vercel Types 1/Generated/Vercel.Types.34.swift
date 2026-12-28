public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectServiceSyncError: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var fields: [String]?
        public var vendor: JSON?

        public init(message: String, fields: [String]? = nil, vendor: JSON? = nil) {
            self.message = message
            self.fields = fields
            self.vendor = vendor
        }
    }
}
