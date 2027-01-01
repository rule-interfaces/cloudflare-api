public import Cloudflare

extension Cloudflare.ImagesImage {
    public static func invented(_ number: Int) -> Self {
        Self(
            filename: "image-\(number).png",
            id: "i\(number)",
            variants: [.init(text: "https://imagedelivery.net/hash/i\(number)/public")]
        )
    }
}
