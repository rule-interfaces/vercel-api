import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Application: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("clientId")
        public var clientId: String
        public var name: String
        public var description: String?
        public var developer: String?
        @Named("developerUrl")
        public var developerUrl: String?
        @Named("imageUrl")
        public var imageUrl: String?
        @Named("redirectUris")
        public var redirectUris: [String]?
        public var distribution: String?
        @Named("webhookResourceTypes")
        public var webhookResourceTypes: [String]?
        @Named("webhookUrl")
        public var webhookUrl: String?
        @Named("webhookEnabled")
        public var webhookEnabled: Bool?
        @Named("createdAt")
        public var createdAt: String?
        @Named("updatedAt")
        public var updatedAt: String?

        public init(
            id: String,
            clientId: String,
            name: String,
            description: String? = nil,
            developer: String? = nil,
            developerUrl: String? = nil,
            imageUrl: String? = nil,
            redirectUris: [String]? = nil,
            distribution: String? = nil,
            webhookResourceTypes: [String]? = nil,
            webhookUrl: String? = nil,
            webhookEnabled: Bool? = nil,
            createdAt: String? = nil,
            updatedAt: String? = nil
        ) {
            self.id = id
            self.clientId = clientId
            self.name = name
            self.description = description
            self.developer = developer
            self.developerUrl = developerUrl
            self.imageUrl = imageUrl
            self.redirectUris = redirectUris
            self.distribution = distribution
            self.webhookResourceTypes = webhookResourceTypes
            self.webhookUrl = webhookUrl
            self.webhookEnabled = webhookEnabled
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}
