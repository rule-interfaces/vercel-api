import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuySingleDomainReply: Hashable, Sendable, JSON.Coded {
        @Named("orderId")
        public var orderId: String
        @Named("_links")
        public var links: [String: Vercel.BuySingleDomainReply.Links]

        public init(orderId: String, links: [String: Vercel.BuySingleDomainReply.Links]) {
            self.orderId = orderId
            self.links = links
        }
    }
}

extension Vercel.BuySingleDomainReply.Links.Method {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GET": .get
            case "POST": .post
            case "PUT": .put
            case "DELETE": .delete
            case "PATCH": .patch
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .get: "GET"
        case .post: "POST"
        case .put: "PUT"
        case .delete: "DELETE"
        case .patch: "PATCH"
        case .other(let value): value
        }
    }
}

extension Vercel.BuySingleDomainReply.Links {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case put
        case delete
        case patch
        case other(String)
    }
}

extension Vercel.BuySingleDomainReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String
        public var method: Vercel.BuySingleDomainReply.Links.Method

        public init(href: String, method: Vercel.BuySingleDomainReply.Links.Method) {
            self.href = href
            self.method = method
        }
    }
}
