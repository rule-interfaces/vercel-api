import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Destinations: Hashable, Sendable, JSON.Coded {
        public var email: Bool?
        @Named("emailRecipients")
        public var emailRecipients: [Vercel.Destinations.EmailRecipients]?
        @Named("inApp")
        public var inApp: Bool?
        public var push: Bool?
        public var slack: [Vercel.Destinations.Slack]?
        public var unavailable: [Vercel.Destinations.Unavailable]?
        public var webhooks: [Vercel.Destinations.Webhooks]?

        public init(
            email: Bool? = nil,
            emailRecipients: [Vercel.Destinations.EmailRecipients]? = nil,
            inApp: Bool? = nil,
            push: Bool? = nil,
            slack: [Vercel.Destinations.Slack]? = nil,
            unavailable: [Vercel.Destinations.Unavailable]? = nil,
            webhooks: [Vercel.Destinations.Webhooks]? = nil
        ) {
            self.email = email
            self.emailRecipients = emailRecipients
            self.inApp = inApp
            self.push = push
            self.slack = slack
            self.unavailable = unavailable
            self.webhooks = webhooks
        }
    }
}

extension Vercel.Destinations.EmailRecipients {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["userId"]) { return .object(try Vercel.Destinations.EmailRecipients.Object.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["maskedEmail"]) { return .object2(try Vercel.Destinations.EmailRecipients.Object2.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try Vercel.Destinations.EmailRecipients.Object.coder.json(value)
                case .object2(let value): try Vercel.Destinations.EmailRecipients.Object2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Destinations.EmailRecipients {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        @Named("userId")
        public var userId: String
        @Named("maskedEmail")
        public var maskedEmail: String?

        public init(userId: String, maskedEmail: String? = nil) {
            self.userId = userId
            self.maskedEmail = maskedEmail
        }
    }
}

extension Vercel.Destinations.EmailRecipients {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object2: Hashable, Sendable, JSON.Coded {
        @Named("maskedEmail")
        public var maskedEmail: String
        @Named("userId")
        public var userId: String?

        public init(maskedEmail: String, userId: String? = nil) {
            self.maskedEmail = maskedEmail
            self.userId = userId
        }
    }
}

extension Vercel.Destinations.Unavailable {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "slack": .slack
            case "webhooks": .webhooks
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .slack: "slack"
        case .webhooks: "webhooks"
        case .other(let value): value
        }
    }
}

extension Vercel.Destinations {
    public enum EmailRecipients: Hashable, Sendable, JSON.Coded {
        indirect case object(Vercel.Destinations.EmailRecipients.Object)
        indirect case object2(Vercel.Destinations.EmailRecipients.Object2)
        case other(JSON)
    }
}

extension Vercel.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Slack: Hashable, Sendable, JSON.Coded {
        @Named("channelId")
        public var channelId: String
        @Named("slackWorkspaceId")
        public var slackWorkspaceId: String
        @Named("configurationId")
        public var configurationId: String?

        public init(channelId: String, slackWorkspaceId: String, configurationId: String? = nil) {
            self.channelId = channelId
            self.slackWorkspaceId = slackWorkspaceId
            self.configurationId = configurationId
        }
    }
}

extension Vercel.Destinations {
    public enum Unavailable: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case slack
        case webhooks
        case other(String)
    }
}

extension Vercel.Destinations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Webhooks: Hashable, Sendable, JSON.Coded {
        @Named("webhookId")
        public var webhookId: String
        public var integration: String?

        public init(webhookId: String, integration: String? = nil) {
            self.webhookId = webhookId
            self.integration = integration
        }
    }
}
