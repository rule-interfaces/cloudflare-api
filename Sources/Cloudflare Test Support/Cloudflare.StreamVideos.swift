public import Cloudflare

extension Cloudflare.StreamVideos {
    public static func invented(_ number: Int) -> Self {
        Self(
            allowedOrigins: ["example.com"],
            duration: 60.5,
            meta: ["name": .string("e\(number).mp4")],
            publicDetails: .init(title: "Episode \(number)"),
            readyToStream: true,
            size: 1_000,
            uid: "v\(number)"
        )
    }
}
