public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_4
public import Cloudflare_Types_7
public import Coder
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_3986
public import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension CloudflareContracts40.Zones.SecurityCenter.Partners {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ShadowHosts: ShadowHosts.Interface, Sendable {
        public protocol Interface {
            func get(
                zoneId: String,
                partner: String,
                _ query: CloudflareContracts40.Zones.SecurityCenter.Partners.ShadowHosts.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts40.Zones.SecurityCenter.Partners.ShadowHosts.Reply.GetHeaders, Cloudflare.SecurityCenterShadowHostsResponse>
        }
    }
}

extension CloudflareContracts40.Zones.SecurityCenter.Partners.ShadowHosts: HTTP.Interface {}

extension CloudflareContracts40.Zones.SecurityCenter.Partners.ShadowHosts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "security-center/partners"
        \.partner
        "shadow-hosts"
        HTTP.Query.form(CloudflareContracts40.Zones.SecurityCenter.Partners.ShadowHosts.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, CloudflareContracts40.Zones.SecurityCenter.Partners.ShadowHosts.Reply.GetHeaders>,
                HTTP.Reply.JSON<Cloudflare.SecurityCenterShadowHostsResponse.Codec>
            >,
            Cloudflare.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(CloudflareContracts40.Zones.SecurityCenter.Partners.ShadowHosts.Reply.GetHeaders.self),
                HTTP.Reply.JSON(Cloudflare.SecurityCenterShadowHostsResponse.coder)
            ),
            or: Cloudflare.Failure.Refusal(withinSuccess: true)
        )
    }
}

extension CloudflareContracts40.Zones.SecurityCenter.Partners.ShadowHosts {
    public enum Request {}
}

extension CloudflareContracts40.Zones.SecurityCenter.Partners.ShadowHosts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?
        public var perPage: Int64?

        public init(cursor: String? = nil, perPage: Int64? = nil) {
            self.cursor = cursor
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts40.Zones.SecurityCenter.Partners.ShadowHosts {
    public enum Reply {}
}

extension CloudflareContracts40.Zones.SecurityCenter.Partners.ShadowHosts.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var xCollectionTotal: Int64?
        public var xCollectionTruncated: Bool?
        public var xNextCursor: String?

        public init(xCollectionTotal: Int64? = nil, xCollectionTruncated: Bool? = nil, xNextCursor: String? = nil) {
            self.xCollectionTotal = xCollectionTotal
            self.xCollectionTruncated = xCollectionTruncated
            self.xNextCursor = xNextCursor
        }
    }
}

extension CloudflareContracts40.Zones.SecurityCenter.Partners.ShadowHosts.Reply.GetHeaders {
    public static var names: [String] { ["X-Collection-Total", "X-Collection-Truncated", "X-Next-Cursor"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xCollectionTotal: values.xCollectionTotal, xCollectionTruncated: values.xCollectionTruncated, xNextCursor: values.xNextCursor)
    }

    public var values: Values { .init(xCollectionTotal: xCollectionTotal, xCollectionTruncated: xCollectionTruncated, xNextCursor: xNextCursor) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts40.Zones.SecurityCenter.Partners.ShadowHosts.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Collection-Total")
        public var xCollectionTotal: Int64?
        @Named("X-Collection-Truncated")
        public var xCollectionTruncated: Bool?
        @Named("X-Next-Cursor")
        public var xNextCursor: String?

        public init(xCollectionTotal: Int64? = nil, xCollectionTruncated: Bool? = nil, xNextCursor: String? = nil) {
            self.xCollectionTotal = xCollectionTotal
            self.xCollectionTruncated = xCollectionTruncated
            self.xNextCursor = xNextCursor
        }
    }
}

extension CloudflareContracts40.Zones.SecurityCenter {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Partners: Partners.Interface, Sendable {
        public protocol Interface {
            var shadowHosts: CloudflareContracts40.Zones.SecurityCenter.Partners.ShadowHosts { get }
        }
    }
}

extension CloudflareContracts40.Zones.SecurityCenter.Partners: HTTP.Interface {}

extension CloudflareContracts40.Zones.SecurityCenter {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Securitytxt: Securitytxt.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String) async throws(Cloudflare.Failure) -> CloudflareContracts40.Zones.SecurityCenter.Securitytxt.Reply.Get
            func replace(
                zoneId: String,
                _ request: CloudflareContracts40.Zones.SecurityCenter.Securitytxt.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.SecurityCenterExternalApiResponseSingleNoTerraform
            func delete(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.SecurityCenterApiResponseSingle
        }
    }
}

extension CloudflareContracts40.Zones.SecurityCenter.Securitytxt: HTTP.Interface {}

extension CloudflareContracts40.Zones.SecurityCenter.Securitytxt.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "security-center/securitytxt"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts40.Zones.SecurityCenter.Securitytxt.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts40.Zones.SecurityCenter.Securitytxt.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts40.Zones.SecurityCenter.Securitytxt.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "security-center/securitytxt"
        HTTP.Body.json(CloudflareContracts40.Zones.SecurityCenter.Securitytxt.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SecurityCenterExternalApiResponseSingleNoTerraform.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SecurityCenterExternalApiResponseSingleNoTerraform.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts40.Zones.SecurityCenter.Securitytxt.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "security-center/securitytxt"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SecurityCenterApiResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SecurityCenterApiResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts40.Zones.SecurityCenter.Securitytxt {
    public enum Request {}
}

extension CloudflareContracts40.Zones.SecurityCenter.Securitytxt.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var contact: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]
        public var expires: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var acknowledgments: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]?
        public var canonical: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]?
        public var enabled: Bool?
        public var encryption: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]?
        public var hiring: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]?
        public var policy: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]?
        public var preferredLanguages: String?

        public init(
            contact: [Coder::Coder.Text<IETF.RFC.`3986`.URI>],
            expires: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            acknowledgments: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]? = nil,
            canonical: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]? = nil,
            enabled: Bool? = nil,
            encryption: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]? = nil,
            hiring: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]? = nil,
            policy: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]? = nil,
            preferredLanguages: String? = nil
        ) {
            self.contact = contact
            self.expires = expires
            self.acknowledgments = acknowledgments
            self.canonical = canonical
            self.enabled = enabled
            self.encryption = encryption
            self.hiring = hiring
            self.policy = policy
            self.preferredLanguages = preferredLanguages
        }
    }
}

extension CloudflareContracts40.Zones.SecurityCenter.Securitytxt {
    public enum Reply {}
}

extension CloudflareContracts40.Zones.SecurityCenter.Securitytxt.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts40.Zones.SecurityCenter.Securitytxt.Reply.Get.Success
        public var result: Cloudflare.SecurityCenterSecurityTxt?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.SecurityCenterSecurityTxt? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts40.Zones.SecurityCenter.Securitytxt.Reply.Get.Success,
            result: Cloudflare.SecurityCenterSecurityTxt?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts40.Zones.SecurityCenter.Securitytxt.Reply.Get.Success {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension CloudflareContracts40.Zones.SecurityCenter.Securitytxt.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
