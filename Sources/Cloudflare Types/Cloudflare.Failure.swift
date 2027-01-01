public import Cloudflare_Namespace
public import Cloudflare_Types_7
public import IETF_RFC_9110

extension Cloudflare {
    @frozen public enum Failure: Swift.Error, Hashable, Sendable {
        case refused([Cloudflare.Error], IETF.RFC.`9110`.Status)
        case unreachable
        case unreadable
    }
}
