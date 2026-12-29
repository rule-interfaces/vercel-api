import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    public enum ApprovePageIntegrityItemReply: Hashable, Sendable, JSON.Coded {
        indirect case script(Vercel.ApprovePageIntegrityItemReply.Script)
        indirect case header(Vercel.ApprovePageIntegrityItemReply.Header)
        indirect case connectSrc(Vercel.ApprovePageIntegrityItemReply.ConnectSrc)
        case other(JSON)
    }
}

extension Vercel.ApprovePageIntegrityItemReply.Script.ApprovalScope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "preview": .preview
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .preview: "preview"
        case .other(let value): value
        }
    }
}

extension Vercel.ApprovePageIntegrityItemReply.Script.Kind {
    public var description: String { rawValue }
}

extension Vercel.ApprovePageIntegrityItemReply.Script.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "approved": .approved
            case "rejected": .rejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approved: "approved"
        case .rejected: "rejected"
        case .other(let value): value
        }
    }
}

extension Vercel.ApprovePageIntegrityItemReply.Script {
    public enum ApprovalScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case preview
        case other(String)
    }
}

extension Vercel.ApprovePageIntegrityItemReply.Script {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case script
    }
}

extension Vercel.ApprovePageIntegrityItemReply.Script {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case rejected
        case other(String)
    }
}

extension Vercel.ApprovePageIntegrityItemReply.Header.Kind {
    public var description: String { rawValue }
}

extension Vercel.ApprovePageIntegrityItemReply.Header.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "approved": .approved
            case "rejected": .rejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approved: "approved"
        case .rejected: "rejected"
        case .other(let value): value
        }
    }
}

extension Vercel.ApprovePageIntegrityItemReply.Header {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case header
    }
}

extension Vercel.ApprovePageIntegrityItemReply.Header {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case rejected
        case other(String)
    }
}

extension Vercel.ApprovePageIntegrityItemReply.ConnectSrc.AllowlistScope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "origin": .origin
            case "url": .url
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .origin: "origin"
        case .url: "url"
        case .other(let value): value
        }
    }
}

extension Vercel.ApprovePageIntegrityItemReply.ConnectSrc.ApprovalScope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "preview": .preview
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .preview: "preview"
        case .other(let value): value
        }
    }
}

extension Vercel.ApprovePageIntegrityItemReply.ConnectSrc.Kind {
    public var description: String { rawValue }
}

extension Vercel.ApprovePageIntegrityItemReply.ConnectSrc.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "approved": .approved
            case "rejected": .rejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approved: "approved"
        case .rejected: "rejected"
        case .other(let value): value
        }
    }
}

extension Vercel.ApprovePageIntegrityItemReply.ConnectSrc {
    public enum AllowlistScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case origin
        case url
        case other(String)
    }
}

extension Vercel.ApprovePageIntegrityItemReply.ConnectSrc {
    public enum ApprovalScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case preview
        case other(String)
    }
}

extension Vercel.ApprovePageIntegrityItemReply.ConnectSrc {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case connectSrc
    }
}

extension Vercel.ApprovePageIntegrityItemReply.ConnectSrc {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case rejected
        case other(String)
    }
}

extension Vercel.ApprovePageIntegrityItemReply {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("connectSrc") { return .connectSrc(try Vercel.ApprovePageIntegrityItemReply.ConnectSrc.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("script") { return .script(try Vercel.ApprovePageIntegrityItemReply.Script.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("header") { return .header(try Vercel.ApprovePageIntegrityItemReply.Header.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .script(let value): try Vercel.ApprovePageIntegrityItemReply.Script.coder.json(value)
                case .header(let value): try Vercel.ApprovePageIntegrityItemReply.Header.coder.json(value)
                case .connectSrc(let value): try Vercel.ApprovePageIntegrityItemReply.ConnectSrc.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.ApprovePageIntegrityItemReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Script: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let kind: Vercel.ApprovePageIntegrityItemReply.Script.Kind
        @Named("modifiedBy")
        public var modifiedBy: String
        public var status: Vercel.ApprovePageIntegrityItemReply.Script.Status
        @Named("approvalScope")
        public var approvalScope: Vercel.ApprovePageIntegrityItemReply.Script.ApprovalScope?
        public var justification: String?
        public var modifier: Vercel.Creator5?

        public init(
            id: String,
            modifiedBy: String,
            status: Vercel.ApprovePageIntegrityItemReply.Script.Status,
            approvalScope: Vercel.ApprovePageIntegrityItemReply.Script.ApprovalScope? = nil,
            justification: String? = nil,
            modifier: Vercel.Creator5? = nil
        ) {
            self.id = id
            self.modifiedBy = modifiedBy
            self.status = status
            self.approvalScope = approvalScope
            self.justification = justification
            self.modifier = modifier
            self.kind = .script
        }

        private init(
            id: String,
            kind: Vercel.ApprovePageIntegrityItemReply.Script.Kind,
            modifiedBy: String,
            status: Vercel.ApprovePageIntegrityItemReply.Script.Status,
            approvalScope: Vercel.ApprovePageIntegrityItemReply.Script.ApprovalScope?,
            justification: String?,
            modifier: Vercel.Creator5?
        ) {
            self.id = id
            self.kind = kind
            self.modifiedBy = modifiedBy
            self.status = status
            self.approvalScope = approvalScope
            self.justification = justification
            self.modifier = modifier
        }
    }
}

extension Vercel.ApprovePageIntegrityItemReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Header: Hashable, Sendable, JSON.Coded {
        public var hash: String
        public var id: String
        public let kind: Vercel.ApprovePageIntegrityItemReply.Header.Kind
        public var status: Vercel.ApprovePageIntegrityItemReply.Header.Status
        public var justification: String?
        @Named("modifiedBy")
        public var modifiedBy: String?
        public var modifier: Vercel.Creator5?

        public init(hash: String, id: String, status: Vercel.ApprovePageIntegrityItemReply.Header.Status, justification: String? = nil, modifiedBy: String? = nil, modifier: Vercel.Creator5? = nil) {
            self.hash = hash
            self.id = id
            self.status = status
            self.justification = justification
            self.modifiedBy = modifiedBy
            self.modifier = modifier
            self.kind = .header
        }

        private init(
            hash: String,
            id: String,
            kind: Vercel.ApprovePageIntegrityItemReply.Header.Kind,
            status: Vercel.ApprovePageIntegrityItemReply.Header.Status,
            justification: String?,
            modifiedBy: String?,
            modifier: Vercel.Creator5?
        ) {
            self.hash = hash
            self.id = id
            self.kind = kind
            self.status = status
            self.justification = justification
            self.modifiedBy = modifiedBy
            self.modifier = modifier
        }
    }
}

extension Vercel.ApprovePageIntegrityItemReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectSrc: Hashable, Sendable, JSON.Coded {
        @Named("allowlistScope")
        public var allowlistScope: Vercel.ApprovePageIntegrityItemReply.ConnectSrc.AllowlistScope
        public var id: String
        public let kind: Vercel.ApprovePageIntegrityItemReply.ConnectSrc.Kind
        @Named("modifiedBy")
        public var modifiedBy: String
        public var status: Vercel.ApprovePageIntegrityItemReply.ConnectSrc.Status
        @Named("approvalScope")
        public var approvalScope: Vercel.ApprovePageIntegrityItemReply.ConnectSrc.ApprovalScope?
        public var justification: String?
        public var modifier: Vercel.Creator5?

        public init(
            allowlistScope: Vercel.ApprovePageIntegrityItemReply.ConnectSrc.AllowlistScope,
            id: String,
            modifiedBy: String,
            status: Vercel.ApprovePageIntegrityItemReply.ConnectSrc.Status,
            approvalScope: Vercel.ApprovePageIntegrityItemReply.ConnectSrc.ApprovalScope? = nil,
            justification: String? = nil,
            modifier: Vercel.Creator5? = nil
        ) {
            self.allowlistScope = allowlistScope
            self.id = id
            self.modifiedBy = modifiedBy
            self.status = status
            self.approvalScope = approvalScope
            self.justification = justification
            self.modifier = modifier
            self.kind = .connectSrc
        }

        private init(
            allowlistScope: Vercel.ApprovePageIntegrityItemReply.ConnectSrc.AllowlistScope,
            id: String,
            kind: Vercel.ApprovePageIntegrityItemReply.ConnectSrc.Kind,
            modifiedBy: String,
            status: Vercel.ApprovePageIntegrityItemReply.ConnectSrc.Status,
            approvalScope: Vercel.ApprovePageIntegrityItemReply.ConnectSrc.ApprovalScope?,
            justification: String?,
            modifier: Vercel.Creator5?
        ) {
            self.allowlistScope = allowlistScope
            self.id = id
            self.kind = kind
            self.modifiedBy = modifiedBy
            self.status = status
            self.approvalScope = approvalScope
            self.justification = justification
            self.modifier = modifier
        }
    }
}
