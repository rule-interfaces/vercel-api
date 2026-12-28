#if HTTPClient
    public import HTTP
    public import HTTP_Client
    public import IETF_RFC_3986
    import IETF_RFC_6750
    public import IETF_RFC_9110
    public import Vercel

    extension Vercel {
        public static func client(token: String, over client: HTTP.Client) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            let origin: IETF.RFC.`3986`.URI
            do throws(IETF.RFC.`3986`.Error) {
                origin = try IETF.RFC.`3986`.URI(Vercel.origin())
            } catch {
                throw .invalidFieldValue(value: "", reason: error.description)
            }
            return try Vercel.client(token: token, at: origin, over: client)
        }

        public static func client(token: String, at origin: IETF.RFC.`3986`.URI, over client: HTTP.Client) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            let bearer: IETF.RFC.`6750`.Bearer
            do throws(IETF.RFC.`6750`.Bearer.Error) {
                bearer = try IETF.RFC.`6750`.Bearer(token: token)
            } catch {
                throw .invalidFieldValue(value: "", reason: error.description)
            }
            return try client.origin(origin).bearer(bearer)
        }
    }
#endif
