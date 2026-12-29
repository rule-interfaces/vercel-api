public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake)
    public struct Pagination2: Hashable, Sendable, JSON.Coded {
        public var count: Double
        public var next: String?

        public init(count: Double, next: String? = nil) {
            self.count = count
            self.next = next
        }
    }
}
