import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LineItems: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var id: String
        public var name: String
        @Named("productId")
        public var productId: String
        public var quantity: String
        @Named("unitAmount")
        public var unitAmount: String
        public var metadata: [String: String]?
        @Named("productAlias")
        public var productAlias: String?
        public var refund: String?

        public init(
            description: String,
            id: String,
            name: String,
            productId: String,
            quantity: String,
            unitAmount: String,
            metadata: [String: String]? = nil,
            productAlias: String? = nil,
            refund: String? = nil
        ) {
            self.description = description
            self.id = id
            self.name = name
            self.productId = productId
            self.quantity = quantity
            self.unitAmount = unitAmount
            self.metadata = metadata
            self.productAlias = productAlias
            self.refund = refund
        }
    }
}
