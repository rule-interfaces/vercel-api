import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    public enum RequestedBy: Hashable, Sendable, JSON.Coded {
        indirect case userId(Vercel.RequestedBy.UserId)
        indirect case staff(Vercel.RequestedBy.Staff)
        case other(JSON)
    }
}

extension Vercel.RequestedBy.Staff.StaffValue {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension Vercel.RequestedBy.Staff {
    public enum StaffValue: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Vercel.RequestedBy {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["staff"] == .bool(true) { return .staff(try Vercel.RequestedBy.Staff.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["userId"]) { return .userId(try Vercel.RequestedBy.UserId.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .userId(let value): try Vercel.RequestedBy.UserId.coder.json(value)
                case .staff(let value): try Vercel.RequestedBy.Staff.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.RequestedBy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserId: Hashable, Sendable, JSON.Coded {
        @Named("userId")
        public var userId: String

        public init(userId: String) {
            self.userId = userId
        }
    }
}

extension Vercel.RequestedBy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Staff: Hashable, Sendable, JSON.Coded {
        public let staff: Vercel.RequestedBy.Staff.StaffValue

        public init() {
            self.staff = .`true`
        }

        private init(staff: Vercel.RequestedBy.Staff.StaffValue) {
            self.staff = staff
        }
    }
}
