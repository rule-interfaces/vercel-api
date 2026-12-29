import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Endpoint2: Hashable, Sendable, JSON.Coded {
        @Named("awsServiceName")
        public var awsServiceName: String
        public var id: String
        public var name: String
        @Named("projectId")
        public var projectId: String
        @Named("vercelRegion")
        public var vercelRegion: String
        @Named("privateDnsNames")
        public var privateDnsNames: [String]?

        public init(awsServiceName: String, id: String, name: String, projectId: String, vercelRegion: String, privateDnsNames: [String]? = nil) {
            self.awsServiceName = awsServiceName
            self.id = id
            self.name = name
            self.projectId = projectId
            self.vercelRegion = vercelRegion
            self.privateDnsNames = privateDnsNames
        }
    }
}
