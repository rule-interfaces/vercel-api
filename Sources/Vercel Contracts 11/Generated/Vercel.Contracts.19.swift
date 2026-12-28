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

extension VercelContracts11.Domains {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Records: Records.Interface, Sendable {
        public protocol Interface {
            func replace(domain: String, _ query: VercelContracts11.Domains.Records.Request.ReplaceQuery) async throws(Vercel.Failure) -> VercelContracts11.Domains.Records.Reply.Replace
            func get(recordId: String, _ query: VercelContracts11.Domains.Records.Request.GetQuery) async throws(Vercel.Failure) -> VercelContracts11.Domains.Records.Reply.Get
        }
    }
}

extension VercelContracts11.Domains.Records: HTTP.Interface {}

extension VercelContracts11.Domains.Records.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "domains"
        \.domain
        "records"
        HTTP.Query.form(VercelContracts11.Domains.Records.Request.ReplaceQuery.self)
    }
}

extension VercelContracts11.Domains.Records.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "domains/records"
        \.recordId
        HTTP.Query.form(VercelContracts11.Domains.Records.Request.GetQuery.self)
    }
}

extension VercelContracts11.Domains.Records {
    public enum Request {}
}

extension VercelContracts11.Domains.Records.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts11.Domains.Records.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts11.Domains.Records {
    public enum Reply {}
}

extension VercelContracts11.Domains.Records.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("recordIds")
        public var recordIds: [String]

        public init(recordIds: [String]) {
            self.recordIds = recordIds
        }
    }
}

extension VercelContracts11.Domains.Records.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var creator: String
        public var domain: String
        public var id: String
        public var name: String
        @Named("recordType")
        public var recordType: VercelContracts11.Domains.Records.Reply.Get.RecordType
        public var type: VercelContracts11.Domains.Records.Reply.Get.TypeValue
        public var value: String
        public var comment: String?
        @Named("createdAt")
        public var createdAt: Double?
        public var ttl: Double?

        public init(
            creator: String,
            domain: String,
            id: String,
            name: String,
            recordType: VercelContracts11.Domains.Records.Reply.Get.RecordType,
            type: VercelContracts11.Domains.Records.Reply.Get.TypeValue,
            value: String,
            comment: String? = nil,
            createdAt: Double? = nil,
            ttl: Double? = nil
        ) {
            self.creator = creator
            self.domain = domain
            self.id = id
            self.name = name
            self.recordType = recordType
            self.type = type
            self.value = value
            self.comment = comment
            self.createdAt = createdAt
            self.ttl = ttl
        }
    }
}

extension VercelContracts11.Domains.Records.Reply.Get.RecordType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "A": .a
            case "AAAA": .aaaa
            case "ALIAS": .alias
            case "CAA": .caa
            case "CNAME": .cname
            case "HTTPS": .https
            case "MX": .mx
            case "NS": .ns
            case "SRV": .srv
            case "TXT": .txt
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .a: "A"
        case .aaaa: "AAAA"
        case .alias: "ALIAS"
        case .caa: "CAA"
        case .cname: "CNAME"
        case .https: "HTTPS"
        case .mx: "MX"
        case .ns: "NS"
        case .srv: "SRV"
        case .txt: "TXT"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.Domains.Records.Reply.Get.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "A": .a
            case "AAAA": .aaaa
            case "ALIAS": .alias
            case "CAA": .caa
            case "CNAME": .cname
            case "HTTPS": .https
            case "MX": .mx
            case "NS": .ns
            case "SRV": .srv
            case "TXT": .txt
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .a: "A"
        case .aaaa: "AAAA"
        case .alias: "ALIAS"
        case .caa: "CAA"
        case .cname: "CNAME"
        case .https: "HTTPS"
        case .mx: "MX"
        case .ns: "NS"
        case .srv: "SRV"
        case .txt: "TXT"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.Domains.Records.Reply.Get {
    public enum RecordType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case a
        case aaaa
        case alias
        case caa
        case cname
        case https
        case mx
        case ns
        case srv
        case txt
        case other(String)
    }
}

extension VercelContracts11.Domains.Records.Reply.Get {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case a
        case aaaa
        case alias
        case caa
        case cname
        case https
        case mx
        case ns
        case srv
        case txt
        case other(String)
    }
}
