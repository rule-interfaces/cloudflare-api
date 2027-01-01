public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
import JSON

extension CloudflareContracts27.Accounts.SecurityCenter.Partners.ShadowZones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Hosts: Hosts.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                partner: String,
                domain: String,
                _ query: CloudflareContracts27.Accounts.SecurityCenter.Partners.ShadowZones.Hosts.Request.GetQuery
            ) async throws(Cloudflare.Failure)
                -> HTTP.Reply.Message<CloudflareContracts27.Accounts.SecurityCenter.Partners.ShadowZones.Hosts.Reply.GetHeaders, Cloudflare.SecurityCenterShadowHostsResponse>
        }
    }
}

extension CloudflareContracts27.Accounts.SecurityCenter.Partners.ShadowZones.Hosts: HTTP.Interface {}

extension CloudflareContracts27.Accounts.SecurityCenter.Partners.ShadowZones.Hosts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "security-center/partners"
        \.partner
        "shadow-zones"
        \.domain
        "hosts"
        HTTP.Query.form(CloudflareContracts27.Accounts.SecurityCenter.Partners.ShadowZones.Hosts.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, CloudflareContracts27.Accounts.SecurityCenter.Partners.ShadowZones.Hosts.Reply.GetHeaders>,
                HTTP.Reply.JSON<Cloudflare.SecurityCenterShadowHostsResponse.Codec>
            >,
            Cloudflare.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(CloudflareContracts27.Accounts.SecurityCenter.Partners.ShadowZones.Hosts.Reply.GetHeaders.self),
                HTTP.Reply.JSON(Cloudflare.SecurityCenterShadowHostsResponse.coder)
            ),
            or: Cloudflare.Failure.Refusal(withinSuccess: true)
        )
    }
}

extension CloudflareContracts27.Accounts.SecurityCenter.Partners.ShadowZones.Hosts {
    public enum Request {}
}

extension CloudflareContracts27.Accounts.SecurityCenter.Partners.ShadowZones.Hosts.Request {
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

extension CloudflareContracts27.Accounts.SecurityCenter.Partners.ShadowZones.Hosts {
    public enum Reply {}
}

extension CloudflareContracts27.Accounts.SecurityCenter.Partners.ShadowZones.Hosts.Reply {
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

extension CloudflareContracts27.Accounts.SecurityCenter.Partners.ShadowZones.Hosts.Reply.GetHeaders {
    public static var names: [String] { ["X-Collection-Total", "X-Collection-Truncated", "X-Next-Cursor"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xCollectionTotal: values.xCollectionTotal, xCollectionTruncated: values.xCollectionTruncated, xNextCursor: values.xNextCursor)
    }

    public var values: Values { .init(xCollectionTotal: xCollectionTotal, xCollectionTruncated: xCollectionTruncated, xNextCursor: xNextCursor) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts27.Accounts.SecurityCenter.Partners.ShadowZones.Hosts.Reply.GetHeaders {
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

extension CloudflareContracts27.Accounts.SecurityCenter.Partners {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ShadowZones: ShadowZones.Interface, Sendable {
        public protocol Interface {
            var hosts: CloudflareContracts27.Accounts.SecurityCenter.Partners.ShadowZones.Hosts { get }
            func get(
                accountId: String,
                partner: String,
                _ query: CloudflareContracts27.Accounts.SecurityCenter.Partners.ShadowZones.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts27.Accounts.SecurityCenter.Partners.ShadowZones.Reply.GetHeaders, Cloudflare.SecurityCenterShadowZonesResponse>
        }
    }
}

extension CloudflareContracts27.Accounts.SecurityCenter.Partners.ShadowZones: HTTP.Interface {}

extension CloudflareContracts27.Accounts.SecurityCenter.Partners.ShadowZones.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "security-center/partners"
        \.partner
        "shadow-zones"
        HTTP.Query.form(CloudflareContracts27.Accounts.SecurityCenter.Partners.ShadowZones.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, CloudflareContracts27.Accounts.SecurityCenter.Partners.ShadowZones.Reply.GetHeaders>,
                HTTP.Reply.JSON<Cloudflare.SecurityCenterShadowZonesResponse.Codec>
            >,
            Cloudflare.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(CloudflareContracts27.Accounts.SecurityCenter.Partners.ShadowZones.Reply.GetHeaders.self),
                HTTP.Reply.JSON(Cloudflare.SecurityCenterShadowZonesResponse.coder)
            ),
            or: Cloudflare.Failure.Refusal(withinSuccess: true)
        )
    }
}

extension CloudflareContracts27.Accounts.SecurityCenter.Partners.ShadowZones {
    public enum Request {}
}

extension CloudflareContracts27.Accounts.SecurityCenter.Partners.ShadowZones.Request {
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

extension CloudflareContracts27.Accounts.SecurityCenter.Partners.ShadowZones {
    public enum Reply {}
}

extension CloudflareContracts27.Accounts.SecurityCenter.Partners.ShadowZones.Reply {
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

extension CloudflareContracts27.Accounts.SecurityCenter.Partners.ShadowZones.Reply.GetHeaders {
    public static var names: [String] { ["X-Collection-Total", "X-Collection-Truncated", "X-Next-Cursor"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xCollectionTotal: values.xCollectionTotal, xCollectionTruncated: values.xCollectionTruncated, xNextCursor: values.xNextCursor)
    }

    public var values: Values { .init(xCollectionTotal: xCollectionTotal, xCollectionTruncated: xCollectionTruncated, xNextCursor: xNextCursor) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts27.Accounts.SecurityCenter.Partners.ShadowZones.Reply.GetHeaders {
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

extension CloudflareContracts27.Accounts.SecurityCenter {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Partners: Partners.Interface, Sendable {
        public protocol Interface {
            var settings: CloudflareContracts27.Accounts.SecurityCenter.Partners.Settings { get }
            var shadowZones: CloudflareContracts27.Accounts.SecurityCenter.Partners.ShadowZones { get }
        }
    }
}

extension CloudflareContracts27.Accounts.SecurityCenter.Partners: HTTP.Interface {}
