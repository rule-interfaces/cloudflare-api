public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_9
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts38.Zones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct LeakedCredentialChecks: LeakedCredentialChecks.Interface, Sendable {
        public protocol Interface {
            var detections: CloudflareContracts38.Zones.LeakedCredentialChecks.Detections { get }
            func get(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.WadPublicResponseStatus
            func create(zoneId: String, _ request: CloudflareContracts38.Zones.LeakedCredentialChecks.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.WadPublicResponseStatus
        }
    }
}

extension CloudflareContracts38.Zones.LeakedCredentialChecks: HTTP.Interface {}

extension CloudflareContracts38.Zones.LeakedCredentialChecks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "leaked-credential-checks"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WadPublicResponseStatus.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WadPublicResponseStatus.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts38.Zones.LeakedCredentialChecks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "leaked-credential-checks"
        HTTP.Body.json(CloudflareContracts38.Zones.LeakedCredentialChecks.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WadPublicResponseStatus.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WadPublicResponseStatus.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts38.Zones.LeakedCredentialChecks {
    public enum Request {}
}

extension CloudflareContracts38.Zones.LeakedCredentialChecks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}
