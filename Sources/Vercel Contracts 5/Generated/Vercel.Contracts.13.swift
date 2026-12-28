import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Vercel_Types

extension VercelContracts5.V1.Registrar.Tlds {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Price: Price.Interface, Sendable {
        public protocol Interface {
            func get(tld: String, _ query: VercelContracts5.V1.Registrar.Tlds.Price.Request.GetQuery) async throws(Vercel.Failure) -> VercelContracts5.V1.Registrar.Tlds.Price.Reply.Get
        }
    }
}

extension VercelContracts5.V1.Registrar.Tlds.Price: HTTP.Interface {}

extension VercelContracts5.V1.Registrar.Tlds.Price.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/registrar/tlds"
        \.tld
        "price"
        HTTP.Query.form(VercelContracts5.V1.Registrar.Tlds.Price.Request.GetQuery.self)
    }
}

extension VercelContracts5.V1.Registrar.Tlds.Price {
    public enum Request {}
}

extension VercelContracts5.V1.Registrar.Tlds.Price.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var years: String?
        @Named("teamId")
        public var teamId: String?

        public init(years: String? = nil, teamId: String? = nil) {
            self.years = years
            self.teamId = teamId
        }
    }
}

extension VercelContracts5.V1.Registrar.Tlds.Price {
    public enum Reply {}
}

extension VercelContracts5.V1.Registrar.Tlds.Price.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var years: Double
        @Named("purchasePrice")
        public var purchasePrice: VercelContracts5.V1.Registrar.Tlds.Price.Reply.Get.PurchasePrice
        @Named("renewalPrice")
        public var renewalPrice: VercelContracts5.V1.Registrar.Tlds.Price.Reply.Get.RenewalPrice
        @Named("transferPrice")
        public var transferPrice: VercelContracts5.V1.Registrar.Tlds.Price.Reply.Get.TransferPrice

        public init(
            years: Double,
            purchasePrice: VercelContracts5.V1.Registrar.Tlds.Price.Reply.Get.PurchasePrice,
            renewalPrice: VercelContracts5.V1.Registrar.Tlds.Price.Reply.Get.RenewalPrice,
            transferPrice: VercelContracts5.V1.Registrar.Tlds.Price.Reply.Get.TransferPrice
        ) {
            self.years = years
            self.purchasePrice = purchasePrice
            self.renewalPrice = renewalPrice
            self.transferPrice = transferPrice
        }
    }
}

extension VercelContracts5.V1.Registrar.Tlds.Price.Reply.Get.PurchasePrice {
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

extension VercelContracts5.V1.Registrar.Tlds.Price.Reply.Get.RenewalPrice {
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

extension VercelContracts5.V1.Registrar.Tlds.Price.Reply.Get.TransferPrice {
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

extension VercelContracts5.V1.Registrar.Tlds.Price.Reply.Get {
    public enum PurchasePrice: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Registrar.Tlds.Price.Reply.Get {
    public enum RenewalPrice: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Registrar.Tlds.Price.Reply.Get {
    public enum TransferPrice: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}
