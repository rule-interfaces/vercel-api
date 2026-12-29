import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetTldPriceReply: Hashable, Sendable, JSON.Coded {
        public var years: Double
        @Named("purchasePrice")
        public var purchasePrice: Vercel.GetTldPriceReply.PurchasePrice
        @Named("renewalPrice")
        public var renewalPrice: Vercel.GetTldPriceReply.RenewalPrice
        @Named("transferPrice")
        public var transferPrice: Vercel.GetTldPriceReply.TransferPrice

        public init(years: Double, purchasePrice: Vercel.GetTldPriceReply.PurchasePrice, renewalPrice: Vercel.GetTldPriceReply.RenewalPrice, transferPrice: Vercel.GetTldPriceReply.TransferPrice) {
            self.years = years
            self.purchasePrice = purchasePrice
            self.renewalPrice = renewalPrice
            self.transferPrice = transferPrice
        }
    }
}

extension Vercel.GetTldPriceReply.PurchasePrice {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.GetTldPriceReply.RenewalPrice {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.GetTldPriceReply.TransferPrice {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.GetTldPriceReply {
    public enum PurchasePrice: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension Vercel.GetTldPriceReply {
    public enum RenewalPrice: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension Vercel.GetTldPriceReply {
    public enum TransferPrice: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}
