public import Cloudflare

extension Cloudflare.ImagesImage {
    public static func invented(_ id: String) -> Self {
        Self(
            filename: "\(id).png",
            id: id,
            variants: [.init(text: "https://imagedelivery.net/hash/\(id)/public")]
        )
    }
}
