public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_4291
import Form_IETF_RFC_791
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_4291
public import IETF_RFC_791
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_4291
import JSON_IETF_RFC_791
public import JSON_Macros
public import Vercel_Types

extension VercelContracts5.V2.Domains {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Records: Records.Interface, Sendable {
        public protocol Interface {
            func create(
                domain: String,
                _ query: VercelContracts5.V2.Domains.Records.Request.CreateQuery,
                _ request: VercelContracts5.V2.Domains.Records.Request.Create
            ) async throws(Vercel.Failure) -> VercelContracts5.V2.Domains.Records.Reply.Create
            func delete(domain: String, recordId: String, _ query: VercelContracts5.V2.Domains.Records.Request.DeleteQuery) async throws(Vercel.Failure) -> JSON
        }
    }
}

extension VercelContracts5.V2.Domains.Records: HTTP.Interface {}

extension VercelContracts5.V2.Domains.Records.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/domains"
        \.domain
        "records"
        HTTP.Query.form(VercelContracts5.V2.Domains.Records.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts5.V2.Domains.Records.Request.Create.self)
    }
}

extension VercelContracts5.V2.Domains.Records.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/domains"
        \.domain
        "records"
        \.recordId
        HTTP.Query.form(VercelContracts5.V2.Domains.Records.Request.DeleteQuery.self)
    }
}

extension VercelContracts5.V2.Domains.Records {
    public enum Request {}
}

extension VercelContracts5.V2.Domains.Records.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts5.V2.Domains.Records.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var type: VercelContracts5.V2.Domains.Records.Request.Create.TypeValue
        public var name: String
        public var ttl: Double?
        public var value: VercelContracts5.V2.Domains.Records.Request.Create.Value?
        public var comment: String?
        @Named("mxPriority")
        public var mxPriority: Double?
        public var srv: VercelContracts5.V2.Domains.Records.Request.Create.Srv?
        public var https: VercelContracts5.V2.Domains.Records.Request.Create.Https?

        public init(
            type: VercelContracts5.V2.Domains.Records.Request.Create.TypeValue,
            name: String,
            ttl: Double? = nil,
            value: VercelContracts5.V2.Domains.Records.Request.Create.Value? = nil,
            comment: String? = nil,
            mxPriority: Double? = nil,
            srv: VercelContracts5.V2.Domains.Records.Request.Create.Srv? = nil,
            https: VercelContracts5.V2.Domains.Records.Request.Create.Https? = nil
        ) {
            self.type = type
            self.name = name
            self.ttl = ttl
            self.value = value
            self.comment = comment
            self.mxPriority = mxPriority
            self.srv = srv
            self.https = https
        }
    }
}

extension VercelContracts5.V2.Domains.Records.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts5.V2.Domains.Records {
    public enum Reply {}
}

extension VercelContracts5.V2.Domains.Records.Reply {
    public enum Create: Hashable, Sendable, JSON.Coded {
        indirect case updated(VercelContracts5.V2.Domains.Records.Reply.Create.Updated)
        indirect case object(VercelContracts5.V2.Domains.Records.Reply.Create.Object)
        case other(JSON)
    }
}

extension VercelContracts5.V2.Domains.Records.Request.Create.TypeValue {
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

extension VercelContracts5.V2.Domains.Records.Request.Create.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .ipv4(try Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>.coder.parse(json: json))
                    } catch {}
                }
                if json.isString {
                    do throws(JSON.Error) {
                        return .ipv6(try Coder::Coder.Text<IETF.RFC.`4291`.IPv6.Address>.coder.parse(json: json))
                    } catch {}
                }
                if json.isString {
                    do throws(JSON.Error) {
                        return .text(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString {
                    do throws(JSON.Error) {
                        return .text2(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString {
                    do throws(JSON.Error) {
                        return .text3(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString {
                    do throws(JSON.Error) {
                        return .text4(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString {
                    do throws(JSON.Error) {
                        return .text5(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .text6(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .ipv4(let value): try Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>.coder.json(value)
                case .ipv6(let value): try Coder::Coder.Text<IETF.RFC.`4291`.IPv6.Address>.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .text2(let value): try String.coder.json(value)
                case .text3(let value): try String.coder.json(value)
                case .text4(let value): try String.coder.json(value)
                case .text5(let value): try String.coder.json(value)
                case .text6(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V2.Domains.Records.Request.Create {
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

extension VercelContracts5.V2.Domains.Records.Request.Create {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case ipv4(Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>)
        indirect case ipv6(Coder::Coder.Text<IETF.RFC.`4291`.IPv6.Address>)
        indirect case text(String)
        indirect case text2(String)
        indirect case text3(String)
        indirect case text4(String)
        indirect case text5(String)
        indirect case text6(String)
        case other(JSON)
    }
}

extension VercelContracts5.V2.Domains.Records.Request.Create {
    @Coded(keys: .snake)
    public struct Srv: Hashable, Sendable, JSON.Coded {
        public var target: String
        public var priority: Double?
        public var weight: Double?
        public var port: Double?

        public init(target: String, priority: Double? = nil, weight: Double? = nil, port: Double? = nil) {
            self.target = target
            self.priority = priority
            self.weight = weight
            self.port = port
        }
    }
}

extension VercelContracts5.V2.Domains.Records.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Https: Hashable, Sendable, JSON.Coded {
        public var target: String
        public var priority: Double?
        public var params: String?

        public init(target: String, priority: Double? = nil, params: String? = nil) {
            self.target = target
            self.priority = priority
            self.params = params
        }
    }
}

extension VercelContracts5.V2.Domains.Records.Reply.Create {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["updated"]) { return .updated(try VercelContracts5.V2.Domains.Records.Reply.Create.Updated.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["uid"]) { return .object(try VercelContracts5.V2.Domains.Records.Reply.Create.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .updated(let value): try VercelContracts5.V2.Domains.Records.Reply.Create.Updated.coder.json(value)
                case .object(let value): try VercelContracts5.V2.Domains.Records.Reply.Create.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V2.Domains.Records.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Updated: Hashable, Sendable, JSON.Coded {
        public var updated: Double
        public var uid: String?

        public init(updated: Double, uid: String? = nil) {
            self.updated = updated
            self.uid = uid
        }
    }
}

extension VercelContracts5.V2.Domains.Records.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var uid: String

        public init(uid: String) {
            self.uid = uid
        }
    }
}
