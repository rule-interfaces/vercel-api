import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rules2: Hashable, Sendable, JSON.Coded {
        @Named("approvedRowCount")
        public var approvedRowCount: Double
        @Named("createdAt")
        public var createdAt: Double
        @Named("createdBy")
        public var createdBy: String
        public var creator: Vercel.Creator5
        public var justification: String
        public var pattern: String
        @Named("reconciliationStatus")
        public var reconciliationStatus: String
        public var scope: Vercel.Rules2.Scope

        public init(
            approvedRowCount: Double,
            createdAt: Double,
            createdBy: String,
            creator: Vercel.Creator5,
            justification: String,
            pattern: String,
            reconciliationStatus: String,
            scope: Vercel.Rules2.Scope
        ) {
            self.approvedRowCount = approvedRowCount
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.creator = creator
            self.justification = justification
            self.pattern = pattern
            self.reconciliationStatus = reconciliationStatus
            self.scope = scope
        }
    }
}

extension Vercel.Rules2.Scope {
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

extension Vercel.Rules2 {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case preview
        case other(String)
    }
}
