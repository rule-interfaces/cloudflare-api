public import Cloudflare
import Interface_Test_Support

extension Cloudflare.API {
    public enum Laws {}
}

extension Cloudflare.API.Laws {
    public static func reads(_ call: Cloudflare.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Cloudflare.API.router)
    }

    public static func answers<Head: HTTP.Answered>(
        _ operation: Head.Type,
        _ input: Head.Input,
        at path: Interface.Path<Cloudflare.API, Head.Owner>,
        as implementation: Cloudflare.API
    ) async -> Bool
    where Head.Input: Copyable, Head.Output: Equatable & Copyable, Head.Failure: Equatable {
        await HTTP.Law.answers(operation, input, at: path, as: implementation)
    }

    public static func recorded<Head: HTTP.Answered>(
        _ operation: Head.Type,
        _ input: Head.Input,
        at path: Interface.Path<Cloudflare.API, Head.Owner>,
        as implementation: Cloudflare.API
    ) async -> Bool
    where Head.Input: Copyable, Head.Output: Equatable & Copyable, Head.Failure: Equatable {
        await Interface.Laws.recorded(operation, input, at: path, as: implementation)
    }
}
