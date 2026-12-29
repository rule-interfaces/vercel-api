public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_2

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListTeamFlagsV2Reply: Hashable, Sendable, JSON.Coded {
        public var pagination: Vercel.Pagination5
        public var data: [Vercel.ListTeamFlagsV2Reply.Data]

        public init(pagination: Vercel.Pagination5, data: [Vercel.ListTeamFlagsV2Reply.Data]) {
            self.pagination = pagination
            self.data = data
        }
    }
}

extension Vercel.ListTeamFlagsV2Reply.Data {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["typeName"] == .string("flag") { return .flag(try Vercel.Flag.coder.parse(json: json)) }
                if json.isObject && json["typeName"] == .string("marketplaceFlag") { return .marketplaceFlag(try Vercel.MarketplaceFlag.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flag(let value): try Vercel.Flag.coder.json(value)
                case .marketplaceFlag(let value): try Vercel.MarketplaceFlag.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.ListTeamFlagsV2Reply {
    public enum Data: Hashable, Sendable, JSON.Coded {
        indirect case flag(Vercel.Flag)
        indirect case marketplaceFlag(Vercel.MarketplaceFlag)
        case other(JSON)
    }
}
