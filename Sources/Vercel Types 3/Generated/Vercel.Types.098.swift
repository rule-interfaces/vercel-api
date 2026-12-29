public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_2

extension Vercel {
    public enum Pagination7: Hashable, Sendable, JSON.Coded {
        indirect case object(Vercel.Pagination7.Object)
        indirect case pagination(Vercel.Pagination)
        case other(JSON)
    }
}

extension Vercel.Pagination7 {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["count"]) {
                    do throws(JSON.Error) {
                        return .object(try Vercel.Pagination7.Object.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Vercel.has(json, ["count"]) { return .pagination(try Vercel.Pagination.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try Vercel.Pagination7.Object.coder.json(value)
                case .pagination(let value): try Vercel.Pagination.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Pagination7 {
    @Coded(keys: .snake)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var count: Double
        public var next: String?

        public init(count: Double, next: String? = nil) {
            self.count = count
            self.next = next
        }
    }
}
