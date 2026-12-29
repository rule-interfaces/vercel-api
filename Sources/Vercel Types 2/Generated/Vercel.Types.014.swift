import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutProjectDaemonInstancesReply: Hashable, Sendable, JSON.Coded {
        public var ok: Bool

        public init(ok: Bool) {
            self.ok = ok
        }
    }
}

extension Vercel {
    @Coded(keys: .snake)
    public struct Pagination6: Hashable, Sendable, JSON.Coded {
        public var count: Double
        @Named("hasNext")
        public var hasNext: Bool
        public var next: Double?
        public var prev: Double?

        public init(count: Double, hasNext: Bool, next: Double? = nil, prev: Double? = nil) {
            self.count = count
            self.hasNext = hasNext
            self.next = next
            self.prev = prev
        }
    }
}

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Project3: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}
