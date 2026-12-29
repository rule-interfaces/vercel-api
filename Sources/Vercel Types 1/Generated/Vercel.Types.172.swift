public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct City: Hashable, Sendable, JSON.Coded {
        public var names: Vercel.City.Names

        public init(names: Vercel.City.Names) {
            self.names = names
        }
    }
}

extension Vercel.City {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Names: Hashable, Sendable, JSON.Coded {
        public var en: String

        public init(en: String) {
            self.en = en
        }
    }
}
