import Cloudflare
import Interface
import Interface_Test_Support

extension Cloudflare.API.Accounts.Stream.Copy {
    static func holding(_ count: Int, account: String) -> Self {
        let held = Self(answering: Interface::Interface.Unimplemented.Answer<Self> { _ in })
        return Self(
            answering: Interface::Interface.Replaced(held, Create.self) { input throws(Cloudflare.Failure) in
                guard input.accountId == account else { throw .unknown }
                return .init(
                    errors: [],
                    messages: [],
                    result: .init(
                        allowedOrigins: input.request.allowedOrigins,
                        meta: input.request.meta,
                        readyToStream: false,
                        thumbnailTimestampPct: input.request.thumbnailTimestampPct,
                        uid: "v\(count + 1)"
                    )
                )
            }
        )
    }
}
