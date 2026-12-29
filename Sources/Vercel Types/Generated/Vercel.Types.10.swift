import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_3
public import Vercel_Types_4

extension Vercel {
    public enum ListPageIntegrityItemsReply: Hashable, Sendable, JSON.Coded {
        indirect case script(Vercel.ListPageIntegrityItemsReply.Script)
        indirect case header(Vercel.ListPageIntegrityItemsReply.Header)
        indirect case connectSrc(Vercel.ListPageIntegrityItemsReply.ConnectSrc)
        case other(JSON)
    }
}

extension Vercel.ListPageIntegrityItemsReply.Script.ApprovalScope {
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

extension Vercel.ListPageIntegrityItemsReply.Script.Kind {
    public var description: String { rawValue }
}

extension Vercel.ListPageIntegrityItemsReply.Script.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto-imported": .autoImported
            case "crawler": .crawler
            case "csp-report": .cspReport
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .autoImported: "auto-imported"
        case .crawler: "crawler"
        case .cspReport: "csp-report"
        case .other(let value): value
        }
    }
}

extension Vercel.ListPageIntegrityItemsReply.Script.StaticSignals {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Obfuscation: Hashable, Sendable, JSON.Coded {
        @Named("computedMemberRatio")
        public var computedMemberRatio: Double
        @Named("encodedExecutionDensity")
        public var encodedExecutionDensity: Double
        @Named("hexIdentifierRatio")
        public var hexIdentifierRatio: Double
        @Named("highEntropyLiteralRatio")
        public var highEntropyLiteralRatio: Double
        @Named("indirectExecutionChain")
        public var indirectExecutionChain: Double
        @Named("stringArrayIndirection")
        public var stringArrayIndirection: Double

        public init(
            computedMemberRatio: Double,
            encodedExecutionDensity: Double,
            hexIdentifierRatio: Double,
            highEntropyLiteralRatio: Double,
            indirectExecutionChain: Double,
            stringArrayIndirection: Double
        ) {
            self.computedMemberRatio = computedMemberRatio
            self.encodedExecutionDensity = encodedExecutionDensity
            self.hexIdentifierRatio = hexIdentifierRatio
            self.highEntropyLiteralRatio = highEntropyLiteralRatio
            self.indirectExecutionChain = indirectExecutionChain
            self.stringArrayIndirection = stringArrayIndirection
        }
    }
}

extension Vercel.ListPageIntegrityItemsReply.Script.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "approved": .approved
            case "pending": .pending
            case "rejected": .rejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approved: "approved"
        case .pending: "pending"
        case .rejected: "rejected"
        case .other(let value): value
        }
    }
}

extension Vercel.ListPageIntegrityItemsReply.Script {
    public enum ApprovalScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case preview
        case other(String)
    }
}

extension Vercel.ListPageIntegrityItemsReply.Script {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case script
    }
}

extension Vercel.ListPageIntegrityItemsReply.Script {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case autoImported
        case crawler
        case cspReport
        case other(String)
    }
}

extension Vercel.ListPageIntegrityItemsReply.Script {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StaticSignals: Hashable, Sendable, JSON.Coded {
        @Named("destinationHosts")
        public var destinationHosts: [String]
        @Named("hasDynamicDestinations")
        public var hasDynamicDestinations: Bool
        @Named("inputCapture")
        public var inputCapture: [String]
        @Named("networkApis")
        public var networkApis: [String]
        @Named("targetingKeywords")
        public var targetingKeywords: [String]
        public var obfuscation: Vercel.ListPageIntegrityItemsReply.Script.StaticSignals.Obfuscation?

        public init(
            destinationHosts: [String],
            hasDynamicDestinations: Bool,
            inputCapture: [String],
            networkApis: [String],
            targetingKeywords: [String],
            obfuscation: Vercel.ListPageIntegrityItemsReply.Script.StaticSignals.Obfuscation? = nil
        ) {
            self.destinationHosts = destinationHosts
            self.hasDynamicDestinations = hasDynamicDestinations
            self.inputCapture = inputCapture
            self.networkApis = networkApis
            self.targetingKeywords = targetingKeywords
            self.obfuscation = obfuscation
        }
    }
}

extension Vercel.ListPageIntegrityItemsReply.Script {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case pending
        case rejected
        case other(String)
    }
}

extension Vercel.ListPageIntegrityItemsReply.Header.Kind {
    public var description: String { rawValue }
}

extension Vercel.ListPageIntegrityItemsReply.Header {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case header
    }
}

extension Vercel.ListPageIntegrityItemsReply.Header {
    @Coded(keys: .snake)
    public struct Pending: Hashable, Sendable, JSON.Coded {
        @Named("decisionHistory")
        public var decisionHistory: [Vercel.DecisionHistory]
        @Named("firstSeen")
        public var firstSeen: Double
        public var hash: String
        @Named("lastSeen")
        public var lastSeen: Double
        @Named("observationCount")
        public var observationCount: Double
        @Named("sampleDeploymentId")
        public var sampleDeploymentId: String?
        @Named("samplePath")
        public var samplePath: String?
        public var value: String?

        public init(
            decisionHistory: [Vercel.DecisionHistory],
            firstSeen: Double,
            hash: String,
            lastSeen: Double,
            observationCount: Double,
            sampleDeploymentId: String? = nil,
            samplePath: String? = nil,
            value: String? = nil
        ) {
            self.decisionHistory = decisionHistory
            self.firstSeen = firstSeen
            self.hash = hash
            self.lastSeen = lastSeen
            self.observationCount = observationCount
            self.sampleDeploymentId = sampleDeploymentId
            self.samplePath = samplePath
            self.value = value
        }
    }
}

extension Vercel.ListPageIntegrityItemsReply.ConnectSrc.AllowlistScope {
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

extension Vercel.ListPageIntegrityItemsReply.ConnectSrc.ApprovalScope {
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

extension Vercel.ListPageIntegrityItemsReply.ConnectSrc.Kind {
    public var description: String { rawValue }
}

extension Vercel.ListPageIntegrityItemsReply.ConnectSrc.Normalization.RuleSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "default": .`default`
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`default`: "default"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension Vercel.ListPageIntegrityItemsReply.ConnectSrc.Normalization {
    public enum RuleSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case user
        case other(String)
    }
}

extension Vercel.ListPageIntegrityItemsReply.ConnectSrc.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto-imported": .autoImported
            case "crawler": .crawler
            case "csp-report": .cspReport
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .autoImported: "auto-imported"
        case .crawler: "crawler"
        case .cspReport: "csp-report"
        case .other(let value): value
        }
    }
}

extension Vercel.ListPageIntegrityItemsReply.ConnectSrc.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "approved": .approved
            case "pending": .pending
            case "rejected": .rejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approved: "approved"
        case .pending: "pending"
        case .rejected: "rejected"
        case .other(let value): value
        }
    }
}

extension Vercel.ListPageIntegrityItemsReply.ConnectSrc {
    public enum AllowlistScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case origin
        case url
        case other(String)
    }
}

extension Vercel.ListPageIntegrityItemsReply.ConnectSrc {
    public enum ApprovalScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case preview
        case other(String)
    }
}

extension Vercel.ListPageIntegrityItemsReply.ConnectSrc {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case connectSrc
    }
}

extension Vercel.ListPageIntegrityItemsReply.ConnectSrc {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Normalization: Hashable, Sendable, JSON.Coded {
        public var normalized: Bool
        @Named("appliedDomain")
        public var appliedDomain: String?
        public var justification: String?
        @Named("pathPattern")
        public var pathPattern: String?
        @Named("ruleSource")
        public var ruleSource: Vercel.ListPageIntegrityItemsReply.ConnectSrc.Normalization.RuleSource?

        public init(
            normalized: Bool,
            appliedDomain: String? = nil,
            justification: String? = nil,
            pathPattern: String? = nil,
            ruleSource: Vercel.ListPageIntegrityItemsReply.ConnectSrc.Normalization.RuleSource? = nil
        ) {
            self.normalized = normalized
            self.appliedDomain = appliedDomain
            self.justification = justification
            self.pathPattern = pathPattern
            self.ruleSource = ruleSource
        }
    }
}

extension Vercel.ListPageIntegrityItemsReply.ConnectSrc {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case autoImported
        case crawler
        case cspReport
        case other(String)
    }
}

extension Vercel.ListPageIntegrityItemsReply.ConnectSrc {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case pending
        case rejected
        case other(String)
    }
}

extension Vercel.ListPageIntegrityItemsReply {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("script") { return .script(try Vercel.ListPageIntegrityItemsReply.Script.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("connectSrc") { return .connectSrc(try Vercel.ListPageIntegrityItemsReply.ConnectSrc.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("header") { return .header(try Vercel.ListPageIntegrityItemsReply.Header.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .script(let value): try Vercel.ListPageIntegrityItemsReply.Script.coder.json(value)
                case .header(let value): try Vercel.ListPageIntegrityItemsReply.Header.coder.json(value)
                case .connectSrc(let value): try Vercel.ListPageIntegrityItemsReply.ConnectSrc.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.ListPageIntegrityItemsReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Script: Hashable, Sendable, JSON.Coded {
        @Named("decisionHistory")
        public var decisionHistory: [Vercel.DecisionHistory]
        @Named("firstSeen")
        public var firstSeen: Double
        public var id: String
        public let kind: Vercel.ListPageIntegrityItemsReply.Script.Kind
        @Named("lastChecked")
        public var lastChecked: Double
        @Named("lastSeen")
        public var lastSeen: Double
        @Named("seenInPreview")
        public var seenInPreview: Bool
        @Named("seenInProduction")
        public var seenInProduction: Bool
        @Named("seenOnPages")
        public var seenOnPages: [String]
        public var source: Vercel.ListPageIntegrityItemsReply.Script.Source
        public var status: Vercel.ListPageIntegrityItemsReply.Script.Status
        @Named("approvalRuleKey")
        public var approvalRuleKey: String?
        @Named("approvalScope")
        public var approvalScope: Vercel.ListPageIntegrityItemsReply.Script.ApprovalScope?
        @Named("astHash")
        public var astHash: String?
        @Named("contentHash")
        public var contentHash: String?
        public var justification: String?
        @Named("modifiedAt")
        public var modifiedAt: Double?
        @Named("modifiedBy")
        public var modifiedBy: String?
        public var modifier: Vercel.Creator5?
        @Named("staticSignals")
        public var staticSignals: Vercel.ListPageIntegrityItemsReply.Script.StaticSignals?

        public init(
            decisionHistory: [Vercel.DecisionHistory],
            firstSeen: Double,
            id: String,
            lastChecked: Double,
            lastSeen: Double,
            seenInPreview: Bool,
            seenInProduction: Bool,
            seenOnPages: [String],
            source: Vercel.ListPageIntegrityItemsReply.Script.Source,
            status: Vercel.ListPageIntegrityItemsReply.Script.Status,
            approvalRuleKey: String? = nil,
            approvalScope: Vercel.ListPageIntegrityItemsReply.Script.ApprovalScope? = nil,
            astHash: String? = nil,
            contentHash: String? = nil,
            justification: String? = nil,
            modifiedAt: Double? = nil,
            modifiedBy: String? = nil,
            modifier: Vercel.Creator5? = nil,
            staticSignals: Vercel.ListPageIntegrityItemsReply.Script.StaticSignals? = nil
        ) {
            self.decisionHistory = decisionHistory
            self.firstSeen = firstSeen
            self.id = id
            self.lastChecked = lastChecked
            self.lastSeen = lastSeen
            self.seenInPreview = seenInPreview
            self.seenInProduction = seenInProduction
            self.seenOnPages = seenOnPages
            self.source = source
            self.status = status
            self.approvalRuleKey = approvalRuleKey
            self.approvalScope = approvalScope
            self.astHash = astHash
            self.contentHash = contentHash
            self.justification = justification
            self.modifiedAt = modifiedAt
            self.modifiedBy = modifiedBy
            self.modifier = modifier
            self.staticSignals = staticSignals
            self.kind = .script
        }

        private init(
            decisionHistory: [Vercel.DecisionHistory],
            firstSeen: Double,
            id: String,
            kind: Vercel.ListPageIntegrityItemsReply.Script.Kind,
            lastChecked: Double,
            lastSeen: Double,
            seenInPreview: Bool,
            seenInProduction: Bool,
            seenOnPages: [String],
            source: Vercel.ListPageIntegrityItemsReply.Script.Source,
            status: Vercel.ListPageIntegrityItemsReply.Script.Status,
            approvalRuleKey: String?,
            approvalScope: Vercel.ListPageIntegrityItemsReply.Script.ApprovalScope?,
            astHash: String?,
            contentHash: String?,
            justification: String?,
            modifiedAt: Double?,
            modifiedBy: String?,
            modifier: Vercel.Creator5?,
            staticSignals: Vercel.ListPageIntegrityItemsReply.Script.StaticSignals?
        ) {
            self.decisionHistory = decisionHistory
            self.firstSeen = firstSeen
            self.id = id
            self.kind = kind
            self.lastChecked = lastChecked
            self.lastSeen = lastSeen
            self.seenInPreview = seenInPreview
            self.seenInProduction = seenInProduction
            self.seenOnPages = seenOnPages
            self.source = source
            self.status = status
            self.approvalRuleKey = approvalRuleKey
            self.approvalScope = approvalScope
            self.astHash = astHash
            self.contentHash = contentHash
            self.justification = justification
            self.modifiedAt = modifiedAt
            self.modifiedBy = modifiedBy
            self.modifier = modifier
            self.staticSignals = staticSignals
        }
    }
}

extension Vercel.ListPageIntegrityItemsReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Header: Hashable, Sendable, JSON.Coded {
        public var approved: [Vercel.Approved]
        @Named("headerName")
        public var headerName: String
        public var id: String
        public let kind: Vercel.ListPageIntegrityItemsReply.Header.Kind
        public var pending: [Vercel.ListPageIntegrityItemsReply.Header.Pending]
        public var rejected: [Vercel.Approved]

        public init(approved: [Vercel.Approved], headerName: String, id: String, pending: [Vercel.ListPageIntegrityItemsReply.Header.Pending], rejected: [Vercel.Approved]) {
            self.approved = approved
            self.headerName = headerName
            self.id = id
            self.pending = pending
            self.rejected = rejected
            self.kind = .header
        }

        private init(
            approved: [Vercel.Approved],
            headerName: String,
            id: String,
            kind: Vercel.ListPageIntegrityItemsReply.Header.Kind,
            pending: [Vercel.ListPageIntegrityItemsReply.Header.Pending],
            rejected: [Vercel.Approved]
        ) {
            self.approved = approved
            self.headerName = headerName
            self.id = id
            self.kind = kind
            self.pending = pending
            self.rejected = rejected
        }
    }
}

extension Vercel.ListPageIntegrityItemsReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectSrc: Hashable, Sendable, JSON.Coded {
        @Named("decisionHistory")
        public var decisionHistory: [Vercel.DecisionHistory]
        @Named("firstSeen")
        public var firstSeen: Double
        public var id: String
        @Named("initiatingScripts")
        public var initiatingScripts: [String]
        public let kind: Vercel.ListPageIntegrityItemsReply.ConnectSrc.Kind
        @Named("lastSeen")
        public var lastSeen: Double
        @Named("seenInPreview")
        public var seenInPreview: Bool
        @Named("seenInProduction")
        public var seenInProduction: Bool
        @Named("seenOnPages")
        public var seenOnPages: [String]
        public var source: Vercel.ListPageIntegrityItemsReply.ConnectSrc.Source
        public var status: Vercel.ListPageIntegrityItemsReply.ConnectSrc.Status
        @Named("allowlistedValue")
        public var allowlistedValue: String?
        @Named("allowlistScope")
        public var allowlistScope: Vercel.ListPageIntegrityItemsReply.ConnectSrc.AllowlistScope?
        @Named("approvalScope")
        public var approvalScope: Vercel.ListPageIntegrityItemsReply.ConnectSrc.ApprovalScope?
        public var justification: String?
        @Named("modifiedAt")
        public var modifiedAt: Double?
        @Named("modifiedBy")
        public var modifiedBy: String?
        public var modifier: Vercel.Creator5?
        public var normalization: Vercel.ListPageIntegrityItemsReply.ConnectSrc.Normalization?

        public init(
            decisionHistory: [Vercel.DecisionHistory],
            firstSeen: Double,
            id: String,
            initiatingScripts: [String],
            lastSeen: Double,
            seenInPreview: Bool,
            seenInProduction: Bool,
            seenOnPages: [String],
            source: Vercel.ListPageIntegrityItemsReply.ConnectSrc.Source,
            status: Vercel.ListPageIntegrityItemsReply.ConnectSrc.Status,
            allowlistedValue: String? = nil,
            allowlistScope: Vercel.ListPageIntegrityItemsReply.ConnectSrc.AllowlistScope? = nil,
            approvalScope: Vercel.ListPageIntegrityItemsReply.ConnectSrc.ApprovalScope? = nil,
            justification: String? = nil,
            modifiedAt: Double? = nil,
            modifiedBy: String? = nil,
            modifier: Vercel.Creator5? = nil,
            normalization: Vercel.ListPageIntegrityItemsReply.ConnectSrc.Normalization? = nil
        ) {
            self.decisionHistory = decisionHistory
            self.firstSeen = firstSeen
            self.id = id
            self.initiatingScripts = initiatingScripts
            self.lastSeen = lastSeen
            self.seenInPreview = seenInPreview
            self.seenInProduction = seenInProduction
            self.seenOnPages = seenOnPages
            self.source = source
            self.status = status
            self.allowlistedValue = allowlistedValue
            self.allowlistScope = allowlistScope
            self.approvalScope = approvalScope
            self.justification = justification
            self.modifiedAt = modifiedAt
            self.modifiedBy = modifiedBy
            self.modifier = modifier
            self.normalization = normalization
            self.kind = .connectSrc
        }

        private init(
            decisionHistory: [Vercel.DecisionHistory],
            firstSeen: Double,
            id: String,
            initiatingScripts: [String],
            kind: Vercel.ListPageIntegrityItemsReply.ConnectSrc.Kind,
            lastSeen: Double,
            seenInPreview: Bool,
            seenInProduction: Bool,
            seenOnPages: [String],
            source: Vercel.ListPageIntegrityItemsReply.ConnectSrc.Source,
            status: Vercel.ListPageIntegrityItemsReply.ConnectSrc.Status,
            allowlistedValue: String?,
            allowlistScope: Vercel.ListPageIntegrityItemsReply.ConnectSrc.AllowlistScope?,
            approvalScope: Vercel.ListPageIntegrityItemsReply.ConnectSrc.ApprovalScope?,
            justification: String?,
            modifiedAt: Double?,
            modifiedBy: String?,
            modifier: Vercel.Creator5?,
            normalization: Vercel.ListPageIntegrityItemsReply.ConnectSrc.Normalization?
        ) {
            self.decisionHistory = decisionHistory
            self.firstSeen = firstSeen
            self.id = id
            self.initiatingScripts = initiatingScripts
            self.kind = kind
            self.lastSeen = lastSeen
            self.seenInPreview = seenInPreview
            self.seenInProduction = seenInProduction
            self.seenOnPages = seenOnPages
            self.source = source
            self.status = status
            self.allowlistedValue = allowlistedValue
            self.allowlistScope = allowlistScope
            self.approvalScope = approvalScope
            self.justification = justification
            self.modifiedAt = modifiedAt
            self.modifiedBy = modifiedBy
            self.modifier = modifier
            self.normalization = normalization
        }
    }
}
