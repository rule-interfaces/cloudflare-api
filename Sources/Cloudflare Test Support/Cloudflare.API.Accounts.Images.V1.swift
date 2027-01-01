public import Cloudflare
import Interface
import Interface_Test_Support

extension Cloudflare.API.Accounts.Images.V1 {
    public static func holding(_ images: [Cloudflare.ImagesImage], account: String) -> Self {
        var held = Self(answering: Interface::Interface.Unimplemented.Answer<Self> { _ in })
        held = Self(
            answering: Interface::Interface.Replaced(held, List.self) { input throws(Cloudflare.Failure) in
                guard input.accountId == account else { throw .unknown }
                let size = Int(input.query.perPage ?? 1_000)
                let start = (Int(input.query.page ?? 1) - 1) * size
                let page = start >= 0 && start < images.count ? Array(images[start..<min(start + size, images.count)]) : []
                return .init(errors: [], messages: [], result: .init(images: page))
            }
        )
        held = Self(
            answering: Interface::Interface.Replaced(held, Create.self) { input throws(Cloudflare.Failure) in
                guard input.accountId == account else { throw .unknown }
                let id = input.request.id ?? "i\(images.count + 1)"
                let name = input.request.file?.name ?? input.request.url?.split(separator: "/").last.map(String.init)
                return .init(
                    errors: [],
                    messages: [],
                    result: .init(
                        creator: input.request.creator,
                        filename: name,
                        id: id,
                        meta: input.request.metadata?.value,
                        variants: [.init(text: "https://imagedelivery.net/hash/\(id)/public")]
                    )
                )
            }
        )
        return held
    }
}
