public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    public enum Source4: Hashable, Sendable, JSON.Coded {
        indirect case username(Vercel.Source4.Username)
        indirect case object(Vercel.Source4.Object)
        indirect case snapshotId(Vercel.Source4.SnapshotId)
        case other(JSON)
    }
}

extension Vercel.Source4 {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["type", "url"]) {
                    do throws(JSON.Error) {
                        return .username(try Vercel.Source4.Username.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Vercel.has(json, ["type", "url"]) { return .object(try Vercel.Source4.Object.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["type", "snapshotId"]) { return .snapshotId(try Vercel.Source4.SnapshotId.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .username(let value): try Vercel.Source4.Username.coder.json(value)
                case .object(let value): try Vercel.Source4.Object.coder.json(value)
                case .snapshotId(let value): try Vercel.Source4.SnapshotId.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Source4 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Username: Hashable, Sendable, JSON.Coded {
        public var type: JSON
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var username: String?
        public var password: String?
        public var depth: Int64?
        public var revision: String?

        public init(type: JSON, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>, username: String? = nil, password: String? = nil, depth: Int64? = nil, revision: String? = nil) {
            self.type = type
            self.url = url
            self.username = username
            self.password = password
            self.depth = depth
            self.revision = revision
        }
    }
}

extension Vercel.Source4 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var type: JSON
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>

        public init(type: JSON, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>) {
            self.type = type
            self.url = url
        }
    }
}

extension Vercel.Source4 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnapshotId: Hashable, Sendable, JSON.Coded {
        public var type: JSON
        @Named("snapshotId")
        public var snapshotId: String

        public init(type: JSON, snapshotId: String) {
            self.type = type
            self.snapshotId = snapshotId
        }
    }
}
