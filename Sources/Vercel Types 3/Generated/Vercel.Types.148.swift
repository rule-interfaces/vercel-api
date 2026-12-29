import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Geolocation: Hashable, Sendable, JSON.Coded {
        public var country: Vercel.City
        public var city: Vercel.City?
        public var mostSpecificSubdivision: Vercel.City?
        @Named("regionName")
        public var regionName: String?

        public init(country: Vercel.City, city: Vercel.City? = nil, mostSpecificSubdivision: Vercel.City? = nil, regionName: String? = nil) {
            self.country = country
            self.city = city
            self.mostSpecificSubdivision = mostSpecificSubdivision
            self.regionName = regionName
        }
    }
}
