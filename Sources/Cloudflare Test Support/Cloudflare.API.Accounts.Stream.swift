public import Cloudflare
import Interface
import Interface_Test_Support

extension Cloudflare.API.Accounts.Stream {
    public static func holding(_ videos: [Cloudflare.StreamVideos], account: String) -> Self {
        @Sendable func find(_ asked: String, _ id: String) throws(Cloudflare.Failure) -> Cloudflare.StreamVideos {
            guard asked == account else { throw .unknown }
            guard let video = videos.first(where: { $0.uid == id }) else { throw .missing }
            return video
        }
        var held = Self(answering: Interface::Interface.Unimplemented.Answer<Self> { _ in })
        held = Self(
            answering: Interface::Interface.Replaced(held, List.self) { input throws(Cloudflare.Failure) in
                guard input.accountId == account else { throw .unknown }
                let ordered = input.query.asc == true ? videos : videos.reversed()
                return .init(errors: [], messages: [], result: Array(ordered.prefix(Int(input.query.limit ?? 1_000))))
            }
        )
        held = Self(
            answering: Interface::Interface.Replaced(held, Get.self) { input throws(Cloudflare.Failure) in
                .init(errors: [], messages: [], result: try find(input.accountId, input.identifier))
            }
        )
        held = Self(
            answering: Interface::Interface.Replaced(held, Update.self) { input throws(Cloudflare.Failure) in
                var video = try find(input.accountId, input.identifier)
                if let meta = input.request.meta { video.meta = meta }
                if let origins = input.request.allowedOrigins { video.allowedOrigins = origins }
                if let thumbnail = input.request.thumbnailTimestampPct { video.thumbnailTimestampPct = thumbnail }
                if let details = input.request.publicDetails {
                    video.publicDetails = .init(channelLink: details.channelLink, logo: details.logo, shareLink: details.shareLink, title: details.title)
                }
                return .init(errors: [], messages: [], result: video)
            }
        )
        held.copy = .holding(videos.count, account: account)
        return held
    }
}
