import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_3

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VcrImageList: Hashable, Sendable, JSON.Coded {
        public var images: [Vercel.VcrImageListItem]
        @Named("nextCursor")
        public var nextCursor: String?

        public init(images: [Vercel.VcrImageListItem], nextCursor: String? = nil) {
            self.images = images
            self.nextCursor = nextCursor
        }
    }
}
