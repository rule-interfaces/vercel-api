public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_2

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectConnectorList: Hashable, Sendable, JSON.Coded {
        public var connectors: [Vercel.ConnectConnector]
        public var pagination: Vercel.ConnectPagination

        public init(connectors: [Vercel.ConnectConnector], pagination: Vercel.ConnectPagination) {
            self.connectors = connectors
            self.pagination = pagination
        }
    }
}
