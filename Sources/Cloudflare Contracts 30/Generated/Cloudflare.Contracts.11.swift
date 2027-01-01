public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_5
public import Cloudflare_Types_9
public import Coder
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CloudflareContracts30.Accounts.Zerotrust {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ConnectivitySettings: ConnectivitySettings.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.TunnelZeroTrustConnectivitySettingsResponse
            func update(
                accountId: String,
                _ request: CloudflareContracts30.Accounts.Zerotrust.ConnectivitySettings.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.TunnelZeroTrustConnectivitySettingsResponse
        }
    }
}

extension CloudflareContracts30.Accounts.Zerotrust.ConnectivitySettings: HTTP.Interface {}

extension CloudflareContracts30.Accounts.Zerotrust.ConnectivitySettings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "zerotrust/connectivity_settings"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TunnelZeroTrustConnectivitySettingsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TunnelZeroTrustConnectivitySettingsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.Zerotrust.ConnectivitySettings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "zerotrust/connectivity_settings"
        HTTP.Body.json(CloudflareContracts30.Accounts.Zerotrust.ConnectivitySettings.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TunnelZeroTrustConnectivitySettingsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TunnelZeroTrustConnectivitySettingsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.Zerotrust.ConnectivitySettings {
    public enum Request {}
}

extension CloudflareContracts30.Accounts.Zerotrust.ConnectivitySettings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var icmpProxyEnabled: Bool?
        public var offrampWarpEnabled: Bool?

        public init(icmpProxyEnabled: Bool? = nil, offrampWarpEnabled: Bool? = nil) {
            self.icmpProxyEnabled = icmpProxyEnabled
            self.offrampWarpEnabled = offrampWarpEnabled
        }
    }
}

extension CloudflareContracts30.Accounts.Zerotrust {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Region: Region.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.TunnelActiveAccountRegionResponseSingle
            func replace(
                accountId: String,
                _ request: CloudflareContracts30.Accounts.Zerotrust.Region.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.TunnelActiveAccountRegionResponseSingle
            func delete(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.TunnelActiveAccountRegionResponseSingle
        }
    }
}

extension CloudflareContracts30.Accounts.Zerotrust.Region: HTTP.Interface {}

extension CloudflareContracts30.Accounts.Zerotrust.Region.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "zerotrust/region"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TunnelActiveAccountRegionResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TunnelActiveAccountRegionResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.Zerotrust.Region.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "zerotrust/region"
        HTTP.Body.json(CloudflareContracts30.Accounts.Zerotrust.Region.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TunnelActiveAccountRegionResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TunnelActiveAccountRegionResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.Zerotrust.Region.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "zerotrust/region"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TunnelActiveAccountRegionResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TunnelActiveAccountRegionResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.Zerotrust.Region {
    public enum Request {}
}

extension CloudflareContracts30.Accounts.Zerotrust.Region.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var regionKey: String

        public init(regionKey: String) {
            self.regionKey = regionKey
        }
    }
}

extension CloudflareContracts30.Accounts.Zerotrust {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Regions: Regions.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.TunnelAccountRegionResponseCollection
        }
    }
}

extension CloudflareContracts30.Accounts.Zerotrust.Regions: HTTP.Interface {}

extension CloudflareContracts30.Accounts.Zerotrust.Regions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "zerotrust/regions"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TunnelAccountRegionResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TunnelAccountRegionResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.Zerotrust.Routes.Hostname {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Resolve: Resolve.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, hostname: String) async throws(Cloudflare.Failure) -> Cloudflare.TunnelHostnameRouteResolutionResponse
        }
    }
}

extension CloudflareContracts30.Accounts.Zerotrust.Routes.Hostname.Resolve: HTTP.Interface {}

extension CloudflareContracts30.Accounts.Zerotrust.Routes.Hostname.Resolve.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "zerotrust/routes/hostname/resolve"
        \.hostname
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TunnelHostnameRouteResolutionResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TunnelHostnameRouteResolutionResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.Zerotrust.Routes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Hostname: Hostname.Interface, Sendable {
        public protocol Interface {
            var resolve: CloudflareContracts30.Accounts.Zerotrust.Routes.Hostname.Resolve { get }
            func list(
                accountId: String,
                _ query: CloudflareContracts30.Accounts.Zerotrust.Routes.Hostname.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.TunnelHostnameRouteResponseCollection
            func create(
                accountId: String,
                _ request: CloudflareContracts30.Accounts.Zerotrust.Routes.Hostname.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.TunnelHostnameRouteResponseSingle
            func get(accountId: String, hostnameRouteId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.TunnelHostnameRouteResponseSingle
            func update(
                accountId: String,
                hostnameRouteId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts30.Accounts.Zerotrust.Routes.Hostname.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.TunnelHostnameRouteResponseSingle
            func delete(accountId: String, hostnameRouteId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.TunnelHostnameRouteResponseSingle
        }
    }
}

extension CloudflareContracts30.Accounts.Zerotrust.Routes.Hostname: HTTP.Interface {}

extension CloudflareContracts30.Accounts.Zerotrust.Routes.Hostname.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "zerotrust/routes/hostname"
        HTTP.Query.form(CloudflareContracts30.Accounts.Zerotrust.Routes.Hostname.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TunnelHostnameRouteResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TunnelHostnameRouteResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.Zerotrust.Routes.Hostname.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "zerotrust/routes/hostname"
        HTTP.Body.json(CloudflareContracts30.Accounts.Zerotrust.Routes.Hostname.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TunnelHostnameRouteResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TunnelHostnameRouteResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.Zerotrust.Routes.Hostname.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "zerotrust/routes/hostname"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TunnelHostnameRouteResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TunnelHostnameRouteResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.Zerotrust.Routes.Hostname.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "zerotrust/routes/hostname"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(CloudflareContracts30.Accounts.Zerotrust.Routes.Hostname.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TunnelHostnameRouteResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TunnelHostnameRouteResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.Zerotrust.Routes.Hostname.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "zerotrust/routes/hostname"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TunnelHostnameRouteResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TunnelHostnameRouteResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.Zerotrust.Routes.Hostname {
    public enum Request {}
}

extension CloudflareContracts30.Accounts.Zerotrust.Routes.Hostname.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var hostname: String?
        public var matchType: CloudflareContracts30.Accounts.Zerotrust.Routes.Hostname.Request.ListQuery.MatchType?
        public var hostnameSuffix: String?
        public var tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var comment: String?
        public var existedAt: String?
        public var isDeleted: Bool?
        public var perPage: Int64?
        public var page: Double?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            hostname: String? = nil,
            matchType: CloudflareContracts30.Accounts.Zerotrust.Routes.Hostname.Request.ListQuery.MatchType? = nil,
            hostnameSuffix: String? = nil,
            tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            comment: String? = nil,
            existedAt: String? = nil,
            isDeleted: Bool? = nil,
            perPage: Int64? = nil,
            page: Double? = nil
        ) {
            self.id = id
            self.hostname = hostname
            self.matchType = matchType
            self.hostnameSuffix = hostnameSuffix
            self.tunnelId = tunnelId
            self.comment = comment
            self.existedAt = existedAt
            self.isDeleted = isDeleted
            self.perPage = perPage
            self.page = page
        }
    }
}

extension CloudflareContracts30.Accounts.Zerotrust.Routes.Hostname.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var comment: String?
        public var hostname: String?
        public var matchType: CloudflareContracts30.Accounts.Zerotrust.Routes.Hostname.Request.Create.MatchType?
        public var tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            comment: String? = nil,
            hostname: String? = nil,
            matchType: CloudflareContracts30.Accounts.Zerotrust.Routes.Hostname.Request.Create.MatchType? = nil,
            tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.comment = comment
            self.hostname = hostname
            self.matchType = matchType
            self.tunnelId = tunnelId
        }
    }
}

extension CloudflareContracts30.Accounts.Zerotrust.Routes.Hostname.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var comment: String?
        public var hostname: String?
        public var matchType: CloudflareContracts30.Accounts.Zerotrust.Routes.Hostname.Request.Update.MatchType?
        public var tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            comment: String? = nil,
            hostname: String? = nil,
            matchType: CloudflareContracts30.Accounts.Zerotrust.Routes.Hostname.Request.Update.MatchType? = nil,
            tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.comment = comment
            self.hostname = hostname
            self.matchType = matchType
            self.tunnelId = tunnelId
        }
    }
}

extension CloudflareContracts30.Accounts.Zerotrust.Routes.Hostname.Request.ListQuery.MatchType {
    public var description: String { rawValue }
}

extension CloudflareContracts30.Accounts.Zerotrust.Routes.Hostname.Request.ListQuery {
    public enum MatchType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case suffix
        case exact
    }
}

extension CloudflareContracts30.Accounts.Zerotrust.Routes.Hostname.Request.Create.MatchType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "suffix": .suffix
            case "exact": .exact
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .suffix: "suffix"
        case .exact: "exact"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts30.Accounts.Zerotrust.Routes.Hostname.Request.Create {
    public enum MatchType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case suffix
        case exact
        case other(String)
    }
}

extension CloudflareContracts30.Accounts.Zerotrust.Routes.Hostname.Request.Update.MatchType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "suffix": .suffix
            case "exact": .exact
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .suffix: "suffix"
        case .exact: "exact"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts30.Accounts.Zerotrust.Routes.Hostname.Request.Update {
    public enum MatchType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case suffix
        case exact
        case other(String)
    }
}
