public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_8
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts27.Accounts.Rum.SiteInfo {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct List: List.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, _ query: CloudflareContracts27.Accounts.Rum.SiteInfo.List.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.RumSitesResponseCollection
        }
    }
}

extension CloudflareContracts27.Accounts.Rum.SiteInfo.List: HTTP.Interface {}

extension CloudflareContracts27.Accounts.Rum.SiteInfo.List.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "rum/site_info/list"
        HTTP.Query.form(CloudflareContracts27.Accounts.Rum.SiteInfo.List.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RumSitesResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RumSitesResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.Rum.SiteInfo.List {
    public enum Request {}
}

extension CloudflareContracts27.Accounts.Rum.SiteInfo.List.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var page: Int64?
        public var orderBy: CloudflareContracts27.Accounts.Rum.SiteInfo.List.Request.ListQuery.OrderBy?

        public init(perPage: Int64? = nil, page: Int64? = nil, orderBy: CloudflareContracts27.Accounts.Rum.SiteInfo.List.Request.ListQuery.OrderBy? = nil) {
            self.perPage = perPage
            self.page = page
            self.orderBy = orderBy
        }
    }
}

extension CloudflareContracts27.Accounts.Rum.SiteInfo.List.Request.ListQuery.OrderBy {
    public var description: String { rawValue }
}

extension CloudflareContracts27.Accounts.Rum.SiteInfo.List.Request.ListQuery {
    public enum OrderBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case host
        case created
    }
}

extension CloudflareContracts27.Accounts.Rum.SiteInfo.SiteTag {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct List: List.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, _ query: CloudflareContracts27.Accounts.Rum.SiteInfo.SiteTag.List.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.RumSiteTagListResponse
        }
    }
}

extension CloudflareContracts27.Accounts.Rum.SiteInfo.SiteTag.List: HTTP.Interface {}

extension CloudflareContracts27.Accounts.Rum.SiteInfo.SiteTag.List.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "rum/site_info/site_tag/list"
        HTTP.Query.form(CloudflareContracts27.Accounts.Rum.SiteInfo.SiteTag.List.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RumSiteTagListResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RumSiteTagListResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.Rum.SiteInfo.SiteTag.List {
    public enum Request {}
}

extension CloudflareContracts27.Accounts.Rum.SiteInfo.SiteTag.List.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var all: Bool?

        public init(all: Bool? = nil) {
            self.all = all
        }
    }
}

extension CloudflareContracts27.Accounts.Rum.SiteInfo {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SiteTag: SiteTag.Interface, Sendable {
        public protocol Interface {
            var list: CloudflareContracts27.Accounts.Rum.SiteInfo.SiteTag.List { get }
        }
    }
}

extension CloudflareContracts27.Accounts.Rum.SiteInfo.SiteTag: HTTP.Interface {}

extension CloudflareContracts27.Accounts.Rum.SiteInfo {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Validate: Validate.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, hostname: String) async throws(Cloudflare.Failure) -> Cloudflare.RumEmptyResponse
        }
    }
}

extension CloudflareContracts27.Accounts.Rum.SiteInfo.Validate: HTTP.Interface {}

extension CloudflareContracts27.Accounts.Rum.SiteInfo.Validate.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "rum/site_info/validate"
        \.hostname
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RumEmptyResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RumEmptyResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.Rum.SiteInfo.ZoneTag {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct List: List.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.RumZoneTagListResponse
        }
    }
}

extension CloudflareContracts27.Accounts.Rum.SiteInfo.ZoneTag.List: HTTP.Interface {}

extension CloudflareContracts27.Accounts.Rum.SiteInfo.ZoneTag.List.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "rum/site_info/zone_tag/list"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RumZoneTagListResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RumZoneTagListResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.Rum.SiteInfo {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ZoneTag: ZoneTag.Interface, Sendable {
        public protocol Interface {
            var list: CloudflareContracts27.Accounts.Rum.SiteInfo.ZoneTag.List { get }
        }
    }
}

extension CloudflareContracts27.Accounts.Rum.SiteInfo.ZoneTag: HTTP.Interface {}

extension CloudflareContracts27.Accounts.Rum {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SiteInfo: SiteInfo.Interface, Sendable {
        public protocol Interface {
            var list: CloudflareContracts27.Accounts.Rum.SiteInfo.List { get }
            var siteTag: CloudflareContracts27.Accounts.Rum.SiteInfo.SiteTag { get }
            var validate: CloudflareContracts27.Accounts.Rum.SiteInfo.Validate { get }
            var zoneTag: CloudflareContracts27.Accounts.Rum.SiteInfo.ZoneTag { get }
            func create(accountId: String, _ request: CloudflareContracts27.Accounts.Rum.SiteInfo.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.RumSiteResponseSingle
            func get(accountId: String, siteId: String) async throws(Cloudflare.Failure) -> Cloudflare.RumSiteResponseSingle
            func replace(accountId: String, siteId: String, _ request: CloudflareContracts27.Accounts.Rum.SiteInfo.Request.Replace) async throws(Cloudflare.Failure) -> Cloudflare.RumSiteResponseSingle
            func delete(accountId: String, siteId: String) async throws(Cloudflare.Failure) -> Cloudflare.RumSiteTagResponseSingle
        }
    }
}

extension CloudflareContracts27.Accounts.Rum.SiteInfo: HTTP.Interface {}

extension CloudflareContracts27.Accounts.Rum.SiteInfo.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "rum/site_info"
        HTTP.Body.json(CloudflareContracts27.Accounts.Rum.SiteInfo.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RumSiteResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RumSiteResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.Rum.SiteInfo.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/rum/site_info/list")
        "client/v4/accounts"
        \.accountId
        "rum/site_info"
        \.siteId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RumSiteResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RumSiteResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.Rum.SiteInfo.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "rum/site_info"
        \.siteId
        HTTP.Body.json(CloudflareContracts27.Accounts.Rum.SiteInfo.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RumSiteResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RumSiteResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.Rum.SiteInfo.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "rum/site_info"
        \.siteId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RumSiteTagResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RumSiteTagResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.Rum.SiteInfo {
    public enum Request {}
}

extension CloudflareContracts27.Accounts.Rum.SiteInfo.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var autoInstall: Bool?
        public var host: String?
        public var zoneTag: String?

        public init(autoInstall: Bool? = nil, host: String? = nil, zoneTag: String? = nil) {
            self.autoInstall = autoInstall
            self.host = host
            self.zoneTag = zoneTag
        }
    }
}

extension CloudflareContracts27.Accounts.Rum.SiteInfo.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var autoInstall: Bool?
        public var enabled: Bool?
        public var host: String?
        public var lite: Bool?
        public var zoneTag: String?

        public init(autoInstall: Bool? = nil, enabled: Bool? = nil, host: String? = nil, lite: Bool? = nil, zoneTag: String? = nil) {
            self.autoInstall = autoInstall
            self.enabled = enabled
            self.host = host
            self.lite = lite
            self.zoneTag = zoneTag
        }
    }
}
