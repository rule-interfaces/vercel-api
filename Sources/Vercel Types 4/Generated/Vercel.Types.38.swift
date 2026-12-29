public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_3

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectProjectConnectorConnectionList: Hashable, Sendable, JSON.Coded {
        public var connectors: [Vercel.ConnectProjectConnection]
        public var pagination: Vercel.ConnectPagination

        public init(connectors: [Vercel.ConnectProjectConnection], pagination: Vercel.ConnectPagination) {
            self.connectors = connectors
            self.pagination = pagination
        }
    }
}
