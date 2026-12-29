import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Endpoint: Hashable, Sendable, JSON.Coded {
        @Named("awsServiceName")
        public var awsServiceName: String
        @Named("configurationId")
        public var configurationId: String
        public var id: String
        public var name: String
        @Named("vercelRegion")
        public var vercelRegion: String
        @Named("privateDnsNames")
        public var privateDnsNames: [String]?

        public init(awsServiceName: String, configurationId: String, id: String, name: String, vercelRegion: String, privateDnsNames: [String]? = nil) {
            self.awsServiceName = awsServiceName
            self.configurationId = configurationId
            self.id = id
            self.name = name
            self.vercelRegion = vercelRegion
            self.privateDnsNames = privateDnsNames
        }
    }
}
