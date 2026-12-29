public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_3

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectConnectorProjectConnectionList: Hashable, Sendable, JSON.Coded {
        public var pagination: Vercel.ConnectPagination
        public var projects: [Vercel.ConnectProjectConnection]

        public init(pagination: Vercel.ConnectPagination, projects: [Vercel.ConnectProjectConnection]) {
            self.pagination = pagination
            self.projects = projects
        }
    }
}
