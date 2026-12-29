public import JSON
public import JSON_Macros

extension Vercel {
    public enum Filter: Hashable, Sendable, JSON.Coded {
        indirect case project(Vercel.Filter.Project)
        indirect case text(Vercel.Filter.Text)
        case other(JSON)
    }
}

extension Vercel.Filter.Project.Log.Sources {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "build": .build
            case "edge": .edge
            case "lambda": .lambda
            case "static": .`static`
            case "external": .external
            case "firewall": .firewall
            case "redirect": .redirect
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .build: "build"
        case .edge: "edge"
        case .lambda: "lambda"
        case .`static`: "static"
        case .external: "external"
        case .firewall: "firewall"
        case .redirect: "redirect"
        case .other(let value): value
        }
    }
}

extension Vercel.Filter.Project.Log {
    public enum Sources: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case build
        case edge
        case lambda
        case `static`
        case external
        case firewall
        case redirect
        case other(String)
    }
}

extension Vercel.Filter.Project.Deployment.Environments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "production": .production
            case "preview": .preview
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .production: "production"
        case .preview: "preview"
        case .other(let value): value
        }
    }
}

extension Vercel.Filter.Project.Deployment {
    public enum Environments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case production
        case preview
        case other(String)
    }
}

extension Vercel.Filter.Project {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectValue: Hashable, Sendable, JSON.Coded {
        public var ids: [String]?

        public init(ids: [String]? = nil) {
            self.ids = ids
        }
    }
}

extension Vercel.Filter.Project {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Log: Hashable, Sendable, JSON.Coded {
        public var sources: [Vercel.Filter.Project.Log.Sources]?

        public init(sources: [Vercel.Filter.Project.Log.Sources]? = nil) {
            self.sources = sources
        }
    }
}

extension Vercel.Filter.Project {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Deployment: Hashable, Sendable, JSON.Coded {
        public var environments: [Vercel.Filter.Project.Deployment.Environments]?

        public init(environments: [Vercel.Filter.Project.Deployment.Environments]? = nil) {
            self.environments = environments
        }
    }
}

extension Vercel.Filter {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["type", "text"]) { return .text(try Vercel.Filter.Text.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["type"]) { return .project(try Vercel.Filter.Project.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .project(let value): try Vercel.Filter.Project.coder.json(value)
                case .text(let value): try Vercel.Filter.Text.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Filter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Project: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var project: Vercel.Filter.Project.ProjectValue?
        public var log: Vercel.Filter.Project.Log?
        public var deployment: Vercel.Filter.Project.Deployment?

        public init(type: String, project: Vercel.Filter.Project.ProjectValue? = nil, log: Vercel.Filter.Project.Log? = nil, deployment: Vercel.Filter.Project.Deployment? = nil) {
            self.type = type
            self.project = project
            self.log = log
            self.deployment = deployment
        }
    }
}

extension Vercel.Filter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Text: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var text: String

        public init(type: String, text: String) {
            self.type = type
            self.text = text
        }
    }
}
