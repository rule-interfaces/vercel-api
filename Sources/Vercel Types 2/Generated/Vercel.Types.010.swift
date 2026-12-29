import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Options2: Hashable, Sendable, JSON.Coded {
        @Named("productAlias")
        public var productAlias: String
        @Named("resourceIds")
        public var resourceIds: [String]

        public init(productAlias: String, resourceIds: [String]) {
            self.productAlias = productAlias
            self.resourceIds = resourceIds
        }
    }
}

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pagination4: Hashable, Sendable, JSON.Coded {
        @Named("numPages")
        public var numPages: Double
        public var page: Double
        public var perPage: Double

        public init(numPages: Double, page: Double, perPage: Double) {
            self.numPages = numPages
            self.page = page
            self.perPage = perPage
        }
    }
}
