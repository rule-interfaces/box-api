public import Box

extension Box.API {
    public enum Laws {}
}

extension Box.API.Laws {
    public static func reads(_ call: Box.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Box.API.router)
    }
}
