public import Cloudflare
import Interface

extension Cloudflare.API {
    public static func holding(
        _ videos: [Cloudflare.StreamVideos] = [],
        images: [Cloudflare.ImagesImage] = [],
        account: String
    ) -> Self {
        var api = Self(answering: Interface::Interface.Unimplemented.Answer<Self> { _ in })
        api.accounts.stream = .holding(videos, account: account)
        api.accounts.images.v1 = .holding(images, account: account)
        return api
    }

    public static func served(_ api: Cloudflare.API) -> @Sendable (HTTP.Router.Request) async -> HTTP.Router.Response {
        { request in await HTTP.answer(request, with: api) }
    }
}
