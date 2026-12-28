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

extension VercelContracts4.V1.Domains {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Records: Records.Interface, Sendable {
        public protocol Interface {
            func update(
                recordId: String,
                _ query: VercelContracts4.V1.Domains.Records.Request.UpdateQuery,
                _ request: VercelContracts4.V1.Domains.Records.Request.Update
            ) async throws(Vercel.Failure) -> VercelContracts4.V1.Domains.Records.Reply.Update
        }
    }
}

extension VercelContracts4.V1.Domains.Records: HTTP.Interface {}

extension VercelContracts4.V1.Domains.Records.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/domains/records"
        \.recordId
        HTTP.Query.form(VercelContracts4.V1.Domains.Records.Request.UpdateQuery.self)
        HTTP.Body.json(VercelContracts4.V1.Domains.Records.Request.Update.self)
    }
}

extension VercelContracts4.V1.Domains.Records {
    public enum Request {}
}

extension VercelContracts4.V1.Domains.Records.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts4.V1.Domains.Records.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var value: String?
        public var type: VercelContracts4.V1.Domains.Records.Request.Update.TypeValue?
        public var ttl: Int64?
        @Named("mxPriority")
        public var mxPriority: Int64?
        public var srv: VercelContracts4.V1.Domains.Records.Request.Update.Srv?
        public var https: VercelContracts4.V1.Domains.Records.Request.Update.Https?
        public var comment: String?

        public init(
            name: String? = nil,
            value: String? = nil,
            type: VercelContracts4.V1.Domains.Records.Request.Update.TypeValue? = nil,
            ttl: Int64? = nil,
            mxPriority: Int64? = nil,
            srv: VercelContracts4.V1.Domains.Records.Request.Update.Srv? = nil,
            https: VercelContracts4.V1.Domains.Records.Request.Update.Https? = nil,
            comment: String? = nil
        ) {
            self.name = name
            self.value = value
            self.type = type
            self.ttl = ttl
            self.mxPriority = mxPriority
            self.srv = srv
            self.https = https
            self.comment = comment
        }
    }
}

extension VercelContracts4.V1.Domains.Records {
    public enum Reply {}
}

extension VercelContracts4.V1.Domains.Records.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var creator: String
        public var domain: String
        public var id: String
        public var name: String
        @Named("recordType")
        public var recordType: VercelContracts4.V1.Domains.Records.Reply.Update.RecordType
        public var type: VercelContracts4.V1.Domains.Records.Reply.Update.TypeValue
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
            recordType: VercelContracts4.V1.Domains.Records.Reply.Update.RecordType,
            type: VercelContracts4.V1.Domains.Records.Reply.Update.TypeValue,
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

extension VercelContracts4.V1.Domains.Records.Request.Update.TypeValue {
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
            case "SRV": .srv
            case "TXT": .txt
            case "NS": .ns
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
        case .srv: "SRV"
        case .txt: "TXT"
        case .ns: "NS"
        case .other(let value): value
        }
    }
}

extension VercelContracts4.V1.Domains.Records.Request.Update {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case a
        case aaaa
        case alias
        case caa
        case cname
        case https
        case mx
        case srv
        case txt
        case ns
        case other(String)
    }
}

extension VercelContracts4.V1.Domains.Records.Request.Update {
    @Coded(keys: .snake)
    public struct Srv: Hashable, Sendable, JSON.Coded {
        public var target: String?
        public var weight: Int64?
        public var port: Int64?
        public var priority: Int64?

        public init(target: String? = nil, weight: Int64? = nil, port: Int64? = nil, priority: Int64? = nil) {
            self.target = target
            self.weight = weight
            self.port = port
            self.priority = priority
        }
    }
}

extension VercelContracts4.V1.Domains.Records.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Https: Hashable, Sendable, JSON.Coded {
        public var priority: Int64?
        public var target: String?
        public var params: String?

        public init(priority: Int64? = nil, target: String? = nil, params: String? = nil) {
            self.priority = priority
            self.target = target
            self.params = params
        }
    }
}

extension VercelContracts4.V1.Domains.Records.Reply.Update.RecordType {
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

extension VercelContracts4.V1.Domains.Records.Reply.Update.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "record": .record
            case "record-sys": .recordSys
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .record: "record"
        case .recordSys: "record-sys"
        case .other(let value): value
        }
    }
}

extension VercelContracts4.V1.Domains.Records.Reply.Update {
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

extension VercelContracts4.V1.Domains.Records.Reply.Update {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case record
        case recordSys
        case other(String)
    }
}
