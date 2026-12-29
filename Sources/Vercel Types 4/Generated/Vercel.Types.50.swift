import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_2

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxNetworkPolicy: Hashable, Sendable, JSON.Coded {
        public var mode: Vercel.SandboxNetworkPolicy.Mode
        @Named("allowedCIDRs")
        public var allowedCidrs: [String]?
        @Named("allowedDomains")
        public var allowedDomains: [String]?
        @Named("deniedCIDRs")
        public var deniedCidrs: [String]?
        @Named("forwardRules")
        public var forwardRules: [Vercel.SandboxForwardRule]?
        @Named("injectionRules")
        public var injectionRules: [Vercel.SandboxInjectionRule]?
        @Named("responseRules")
        public var responseRules: [Vercel.SandboxResponseRule]?

        public init(
            mode: Vercel.SandboxNetworkPolicy.Mode,
            allowedCidrs: [String]? = nil,
            allowedDomains: [String]? = nil,
            deniedCidrs: [String]? = nil,
            forwardRules: [Vercel.SandboxForwardRule]? = nil,
            injectionRules: [Vercel.SandboxInjectionRule]? = nil,
            responseRules: [Vercel.SandboxResponseRule]? = nil
        ) {
            self.mode = mode
            self.allowedCidrs = allowedCidrs
            self.allowedDomains = allowedDomains
            self.deniedCidrs = deniedCidrs
            self.forwardRules = forwardRules
            self.injectionRules = injectionRules
            self.responseRules = responseRules
        }
    }
}

extension Vercel.SandboxNetworkPolicy.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow-all": .allowAll
            case "custom": .custom
            case "deny-all": .denyAll
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allowAll: "allow-all"
        case .custom: "custom"
        case .denyAll: "deny-all"
        case .other(let value): value
        }
    }
}

extension Vercel.SandboxNetworkPolicy {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allowAll
        case custom
        case denyAll
        case other(String)
    }
}
