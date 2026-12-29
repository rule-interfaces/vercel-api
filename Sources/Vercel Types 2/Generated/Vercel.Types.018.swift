public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake)
    public struct Pagination5: Hashable, Sendable, JSON.Coded {
        public var next: String?

        public init(next: String? = nil) {
            self.next = next
        }
    }
}

extension Vercel {
    @Coded(keys: .snake)
    public struct Pagination: Hashable, Sendable, JSON.Coded {
        public var count: Double
        public var next: Double?
        public var prev: Double?

        public init(count: Double, next: Double? = nil, prev: Double? = nil) {
            self.count = count
            self.next = next
            self.prev = prev
        }
    }
}
