public import HTTP
public import HTTP_Router_Interface
public import Interface

extension VercelContracts5.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EdgeCache: EdgeCache.Interface, Sendable {
        public protocol Interface {
            var invalidateByTags: VercelContracts5.V1.EdgeCache.InvalidateByTags { get }
            var dangerouslyDeleteByTags: VercelContracts5.V1.EdgeCache.DangerouslyDeleteByTags { get }
            var invalidateBySrcImages: VercelContracts5.V1.EdgeCache.InvalidateBySrcImages { get }
            var dangerouslyDeleteBySrcImages: VercelContracts5.V1.EdgeCache.DangerouslyDeleteBySrcImages { get }
        }
    }
}

extension VercelContracts5.V1.EdgeCache: HTTP.Interface {}
