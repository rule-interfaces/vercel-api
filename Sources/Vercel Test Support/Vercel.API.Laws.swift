public import Vercel

extension Vercel.API {
    public enum Laws {}
}

extension Vercel.API.Laws {
    public static func reads(_ call: Vercel.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Vercel.API.router)
    }
}
