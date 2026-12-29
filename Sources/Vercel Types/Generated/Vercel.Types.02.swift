public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_2

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListTeamFlagsReply: Hashable, Sendable, JSON.Coded {
        public var data: [Vercel.Flag]
        public var pagination: Vercel.Pagination5

        public init(data: [Vercel.Flag], pagination: Vercel.Pagination5) {
            self.data = data
            self.pagination = pagination
        }
    }
}
