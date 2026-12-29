public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Perimeter2: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var version: Double

        public init(id: String, name: String, version: Double) {
            self.id = id
            self.name = name
            self.version = version
        }
    }
}
