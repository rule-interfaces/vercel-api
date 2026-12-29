import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Deployment: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var meta: [String: String]
        public var name: String
        public var url: String
        @Named("allowListedReadyStateReasonInternal")
        public var allowListedReadyStateReasonInternal: Vercel.Deployment.AllowListedReadyStateReasonInternal?
        @Named("readyState")
        public var readyState: String?

        public init(
            id: String,
            meta: [String: String],
            name: String,
            url: String,
            allowListedReadyStateReasonInternal: Vercel.Deployment.AllowListedReadyStateReasonInternal? = nil,
            readyState: String? = nil
        ) {
            self.id = id
            self.meta = meta
            self.name = name
            self.url = url
            self.allowListedReadyStateReasonInternal = allowListedReadyStateReasonInternal
            self.readyState = readyState
        }
    }
}

extension Vercel.Deployment.AllowListedReadyStateReasonInternal {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EARLY_IGNORE_STEP": .earlyIgnoreStep
            case "IGNORE_STEP": .ignoreStep
            case "NAMESPACE_PRUNED": .namespacePruned
            case "UNAFFECTED_PROJECT": .unaffectedProject
            case "UNVERIFIED_COMMIT": .unverifiedCommit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .earlyIgnoreStep: "EARLY_IGNORE_STEP"
        case .ignoreStep: "IGNORE_STEP"
        case .namespacePruned: "NAMESPACE_PRUNED"
        case .unaffectedProject: "UNAFFECTED_PROJECT"
        case .unverifiedCommit: "UNVERIFIED_COMMIT"
        case .other(let value): value
        }
    }
}

extension Vercel.Deployment {
    public enum AllowListedReadyStateReasonInternal: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case earlyIgnoreStep
        case ignoreStep
        case namespacePruned
        case unaffectedProject
        case unverifiedCommit
        case other(String)
    }
}
