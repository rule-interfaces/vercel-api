import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    public enum ConnectTriggerDestinationInput: Hashable, Sendable, JSON.Coded {
        indirect case defaultDeployment(Vercel.ConnectTriggerDestinationInput.DefaultDeployment)
        indirect case branch(Vercel.ConnectTriggerDestinationInput.Branch)
        indirect case customEnvironment(Vercel.ConnectTriggerDestinationInput.CustomEnvironment)
        case other(JSON)
    }
}

extension Vercel.ConnectTriggerDestinationInput {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["projectId", "branch"]) { return .branch(try Vercel.ConnectTriggerDestinationInput.Branch.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["projectId", "customEnvironmentId"]) {
                    return .customEnvironment(try Vercel.ConnectTriggerDestinationInput.CustomEnvironment.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["projectId"]) { return .defaultDeployment(try Vercel.ConnectTriggerDestinationInput.DefaultDeployment.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .defaultDeployment(let value): try Vercel.ConnectTriggerDestinationInput.DefaultDeployment.coder.json(value)
                case .branch(let value): try Vercel.ConnectTriggerDestinationInput.Branch.coder.json(value)
                case .customEnvironment(let value): try Vercel.ConnectTriggerDestinationInput.CustomEnvironment.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.ConnectTriggerDestinationInput {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DefaultDeployment: Hashable, Sendable, JSON.Coded {
        @Named("projectId")
        public var projectId: String
        public var path: String?

        public init(projectId: String, path: String? = nil) {
            self.projectId = projectId
            self.path = path
        }
    }
}

extension Vercel.ConnectTriggerDestinationInput {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Branch: Hashable, Sendable, JSON.Coded {
        @Named("projectId")
        public var projectId: String
        public var branch: String
        public var path: String?

        public init(projectId: String, branch: String, path: String? = nil) {
            self.projectId = projectId
            self.branch = branch
            self.path = path
        }
    }
}

extension Vercel.ConnectTriggerDestinationInput {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomEnvironment: Hashable, Sendable, JSON.Coded {
        @Named("projectId")
        public var projectId: String
        @Named("customEnvironmentId")
        public var customEnvironmentId: String
        public var path: String?

        public init(projectId: String, customEnvironmentId: String, path: String? = nil) {
            self.projectId = projectId
            self.customEnvironmentId = customEnvironmentId
            self.path = path
        }
    }
}
