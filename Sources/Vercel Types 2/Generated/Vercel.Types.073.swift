import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Records: Hashable, Sendable, JSON.Coded {
        public var creator: String
        public var id: String
        public var name: String
        public var slug: String
        public var type: Vercel.Records.TypeValue
        public var value: String
        public var comment: String?
        public var created: Double?
        @Named("createdAt")
        public var createdAt: Double?
        @Named("mxPriority")
        public var mxPriority: Double?
        public var priority: Double?
        public var ttl: Double?
        public var updated: Double?
        @Named("updatedAt")
        public var updatedAt: Double?

        public init(
            creator: String,
            id: String,
            name: String,
            slug: String,
            type: Vercel.Records.TypeValue,
            value: String,
            comment: String? = nil,
            created: Double? = nil,
            createdAt: Double? = nil,
            mxPriority: Double? = nil,
            priority: Double? = nil,
            ttl: Double? = nil,
            updated: Double? = nil,
            updatedAt: Double? = nil
        ) {
            self.creator = creator
            self.id = id
            self.name = name
            self.slug = slug
            self.type = type
            self.value = value
            self.comment = comment
            self.created = created
            self.createdAt = createdAt
            self.mxPriority = mxPriority
            self.priority = priority
            self.ttl = ttl
            self.updated = updated
            self.updatedAt = updatedAt
        }
    }
}

extension Vercel.Records.TypeValue {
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

extension Vercel.Records {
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
