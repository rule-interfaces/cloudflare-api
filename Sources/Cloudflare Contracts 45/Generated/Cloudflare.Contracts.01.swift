public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_12
public import Coder
public import Domain
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_Domain
import JSON_IETF_RFC_3986
public import JSON_Macros

extension CloudflareContracts45 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CustomCsrs: CustomCsrs.Interface, Sendable {
        public protocol Interface {
            func list(
                accountOrZone: String,
                accountOrZoneId: String,
                _ query: CloudflareContracts45.CustomCsrs.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCustomCsrResponseCollection2
            func create(
                accountOrZone: String,
                accountOrZoneId: String,
                _ request: CloudflareContracts45.CustomCsrs.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCustomCsrResponseSingle2
            func get(accountOrZone: String, accountOrZoneId: String, customCsrId: String) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCustomCsrResponseSingle2
            func delete(accountOrZone: String, accountOrZoneId: String, customCsrId: String) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCustomCsrResponseIdOnly
        }
    }
}

extension CloudflareContracts45.CustomCsrs: HTTP.Interface {}

extension CloudflareContracts45.CustomCsrs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except(
            "client/v4/accounts/{}/custom_csrs",
            "client/v4/billing/rate_plans/{}",
            "client/v4/radar/annotations/{}",
            "client/v4/radar/bots/{}",
            "client/v4/radar/cves/{}",
            "client/v4/radar/datasets/{}",
            "client/v4/radar/geolocations/{}",
            "client/v4/radar/origins/{}",
            "client/v4/radar/tlds/{}",
            "client/v4/radar/traffic_anomalies/{}",
            "client/v4/user/invites/{}",
            "client/v4/user/memberships/{}",
            "client/v4/user/organizations/{}",
            "client/v4/user/subscriptions/{}",
            "client/v4/user/tokens/{}",
            "client/v4/zones/{}/custom_csrs"
        )
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "custom_csrs"
        HTTP.Query.form(CloudflareContracts45.CustomCsrs.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesCustomCsrResponseCollection2.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesCustomCsrResponseCollection2.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts45.CustomCsrs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("client/v4/accounts/{}/custom_csrs", "client/v4/zones/{}/custom_csrs")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "custom_csrs"
        HTTP.Body.json(CloudflareContracts45.CustomCsrs.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesCustomCsrResponseSingle2.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesCustomCsrResponseSingle2.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts45.CustomCsrs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/custom_csrs/{}", "client/v4/radar/cves/{}/epss", "client/v4/zones/{}/custom_csrs/{}")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "custom_csrs"
        \.customCsrId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesCustomCsrResponseSingle2.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesCustomCsrResponseSingle2.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts45.CustomCsrs.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("client/v4/accounts/{}/custom_csrs/{}", "client/v4/zones/{}/custom_csrs/{}")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "custom_csrs"
        \.customCsrId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesCustomCsrResponseIdOnly.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesCustomCsrResponseIdOnly.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts45.CustomCsrs {
    public enum Request {}
}

extension CloudflareContracts45.CustomCsrs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var order: CloudflareContracts45.CustomCsrs.Request.ListQuery.Order?
        public var direction: CloudflareContracts45.CustomCsrs.Request.ListQuery.Direction?

        public init(
            page: Int64? = nil,
            perPage: Int64? = nil,
            order: CloudflareContracts45.CustomCsrs.Request.ListQuery.Order? = nil,
            direction: CloudflareContracts45.CustomCsrs.Request.ListQuery.Direction? = nil
        ) {
            self.page = page
            self.perPage = perPage
            self.order = order
            self.direction = direction
        }
    }
}

extension CloudflareContracts45.CustomCsrs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var commonName: String
        public var country: String
        public var locality: String
        public var organization: String
        public var sans: [String]
        public var state: String
        public var description: String?
        public var keyType: CloudflareContracts45.CustomCsrs.Request.Create.KeyType?
        public var name: String?
        public var organizationalUnit: String?

        public init(
            commonName: String,
            country: String,
            locality: String,
            organization: String,
            sans: [String],
            state: String,
            description: String? = nil,
            keyType: CloudflareContracts45.CustomCsrs.Request.Create.KeyType? = nil,
            name: String? = nil,
            organizationalUnit: String? = nil
        ) {
            self.commonName = commonName
            self.country = country
            self.locality = locality
            self.organization = organization
            self.sans = sans
            self.state = state
            self.description = description
            self.keyType = keyType
            self.name = name
            self.organizationalUnit = organizationalUnit
        }
    }
}

extension CloudflareContracts45.CustomCsrs.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension CloudflareContracts45.CustomCsrs.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts45.CustomCsrs.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case name
        case accountTag = "account_tag"
        case createdAt = "created_at"
    }
}

extension CloudflareContracts45.CustomCsrs.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts45.CustomCsrs.Request.Create.KeyType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "rsa2048": .rsa2048
            case "p256v1": .p256v1
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rsa2048: "rsa2048"
        case .p256v1: "p256v1"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts45.CustomCsrs.Request.Create {
    public enum KeyType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rsa2048
        case p256v1
        case other(String)
    }
}

extension CloudflareContracts45 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CustomNs: CustomNs.Interface, Sendable {
        public protocol Interface {
            func list(accountOrZone: String, accountOrZoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.DnsCustomNameserversAcnsResponseCollection
            func create(
                accountOrZone: String,
                accountOrZoneId: String,
                _ request: CloudflareContracts45.CustomNs.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.DnsCustomNameserversAcnsResponseSingle
        }
    }
}

extension CloudflareContracts45.CustomNs: HTTP.Interface {}

extension CloudflareContracts45.CustomNs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except(
            "client/v4/accounts/{}/custom_ns",
            "client/v4/billing/rate_plans/{}",
            "client/v4/radar/annotations/{}",
            "client/v4/radar/bots/{}",
            "client/v4/radar/cves/{}",
            "client/v4/radar/datasets/{}",
            "client/v4/radar/geolocations/{}",
            "client/v4/radar/origins/{}",
            "client/v4/radar/tlds/{}",
            "client/v4/radar/traffic_anomalies/{}",
            "client/v4/tenants/{}/custom_ns",
            "client/v4/user/invites/{}",
            "client/v4/user/memberships/{}",
            "client/v4/user/organizations/{}",
            "client/v4/user/subscriptions/{}",
            "client/v4/user/tokens/{}",
            "client/v4/zones/{}/custom_ns"
        )
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "custom_ns"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DnsCustomNameserversAcnsResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DnsCustomNameserversAcnsResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts45.CustomNs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("client/v4/accounts/{}/custom_ns", "client/v4/tenants/{}/custom_ns")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "custom_ns"
        HTTP.Body.json(CloudflareContracts45.CustomNs.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DnsCustomNameserversAcnsResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DnsCustomNameserversAcnsResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts45.CustomNs {
    public enum Request {}
}

extension CloudflareContracts45.CustomNs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var nsName: Coder::Coder.Text<Domain::Domain>
        public var nsSet: Int64?

        public init(nsName: Coder::Coder.Text<Domain::Domain>, nsSet: Int64? = nil) {
            self.nsName = nsName
            self.nsSet = nsSet
        }
    }
}

extension CloudflareContracts45.CustomPages {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Assets: Assets.Interface, Sendable {
        public protocol Interface {
            func list(
                accountOrZone: String,
                accountOrZoneId: String,
                _ query: CloudflareContracts45.CustomPages.Assets.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.CustomPagesCustomAssetResultList
            func create(
                accountOrZone: String,
                accountOrZoneId: String,
                _ request: CloudflareContracts45.CustomPages.Assets.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.CustomPagesCustomAssetResult
            func get(accountOrZone: String, accountOrZoneId: String, assetName: String) async throws(Cloudflare.Failure) -> Cloudflare.CustomPagesCustomAssetResult
            func replace(
                accountOrZone: String,
                accountOrZoneId: String,
                assetName: String,
                _ request: CloudflareContracts45.CustomPages.Assets.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.CustomPagesCustomAssetResult
            func delete(accountOrZone: String, accountOrZoneId: String, assetName: String) async throws(Cloudflare.Failure)
        }
    }
}

extension CloudflareContracts45.CustomPages.Assets: HTTP.Interface {}

extension CloudflareContracts45.CustomPages.Assets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/custom_pages/assets", "client/v4/accounts/{}/custom_pages/{}", "client/v4/zones/{}/custom_pages/assets", "client/v4/zones/{}/custom_pages/{}")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "custom_pages/assets"
        HTTP.Query.form(CloudflareContracts45.CustomPages.Assets.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CustomPagesCustomAssetResultList.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CustomPagesCustomAssetResultList.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts45.CustomPages.Assets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("client/v4/accounts/{}/custom_pages/assets", "client/v4/zones/{}/custom_pages/assets")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "custom_pages/assets"
        HTTP.Body.json(CloudflareContracts45.CustomPages.Assets.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CustomPagesCustomAssetResult.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CustomPagesCustomAssetResult.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts45.CustomPages.Assets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/custom_pages/assets/{}", "client/v4/zones/{}/custom_pages/assets/{}")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "custom_pages/assets"
        \.assetName
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CustomPagesCustomAssetResult.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CustomPagesCustomAssetResult.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts45.CustomPages.Assets.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("client/v4/accounts/{}/custom_pages/assets/{}", "client/v4/zones/{}/custom_pages/assets/{}")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "custom_pages/assets"
        \.assetName
        HTTP.Body.json(CloudflareContracts45.CustomPages.Assets.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CustomPagesCustomAssetResult.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CustomPagesCustomAssetResult.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts45.CustomPages.Assets.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("client/v4/accounts/{}/custom_pages/assets/{}", "client/v4/zones/{}/custom_pages/assets/{}")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "custom_pages/assets"
        \.assetName
    }
}

extension CloudflareContracts45.CustomPages.Assets {
    public enum Request {}
}

extension CloudflareContracts45.CustomPages.Assets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?

        public init(page: Int64? = nil, perPage: Int64? = nil) {
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts45.CustomPages.Assets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var name: String
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>

        public init(description: String, name: String, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>) {
            self.description = description
            self.name = name
            self.url = url
        }
    }
}

extension CloudflareContracts45.CustomPages.Assets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>

        public init(description: String, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>) {
            self.description = description
            self.url = url
        }
    }
}

extension CloudflareContracts45.CustomPages {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PreviewTokens: PreviewTokens.Interface, Sendable {
        public protocol Interface {
            func create(
                accountOrZone: String,
                accountOrZoneId: String,
                _ request: CloudflareContracts45.CustomPages.PreviewTokens.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.CustomPagesPreviewTokenResult
        }
    }
}

extension CloudflareContracts45.CustomPages.PreviewTokens: HTTP.Interface {}

extension CloudflareContracts45.CustomPages.PreviewTokens.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("client/v4/accounts/{}/custom_pages/preview_tokens", "client/v4/zones/{}/custom_pages/preview_tokens")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "custom_pages/preview_tokens"
        HTTP.Body.json(CloudflareContracts45.CustomPages.PreviewTokens.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CustomPagesPreviewTokenResult.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CustomPagesPreviewTokenResult.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts45.CustomPages.PreviewTokens {
    public enum Request {}
}

extension CloudflareContracts45.CustomPages.PreviewTokens.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var act: String
        public var target: String
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>

        public init(act: String, target: String, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>) {
            self.act = act
            self.target = target
            self.url = url
        }
    }
}

extension CloudflareContracts45 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CustomPages: CustomPages.Interface, Sendable {
        public protocol Interface {
            var assets: CloudflareContracts45.CustomPages.Assets { get }
            var previewTokens: CloudflareContracts45.CustomPages.PreviewTokens { get }
            func list(accountOrZone: String, accountOrZoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.CustomPagesCustomPageResultList
            func get(accountOrZone: String, accountOrZoneId: String, identifier: String) async throws(Cloudflare.Failure) -> Cloudflare.CustomPagesCustomPageResult
            func replace(
                accountOrZone: String,
                accountOrZoneId: String,
                identifier: String,
                _ request: CloudflareContracts45.CustomPages.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.CustomPagesCustomPageResult
        }
    }
}

extension CloudflareContracts45.CustomPages: HTTP.Interface {}

extension CloudflareContracts45.CustomPages.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except(
            "client/v4/accounts/{}/custom_pages",
            "client/v4/billing/rate_plans/{}",
            "client/v4/radar/annotations/{}",
            "client/v4/radar/bots/{}",
            "client/v4/radar/cves/{}",
            "client/v4/radar/datasets/{}",
            "client/v4/radar/geolocations/{}",
            "client/v4/radar/origins/{}",
            "client/v4/radar/tlds/{}",
            "client/v4/radar/traffic_anomalies/{}",
            "client/v4/user/invites/{}",
            "client/v4/user/memberships/{}",
            "client/v4/user/organizations/{}",
            "client/v4/user/subscriptions/{}",
            "client/v4/user/tokens/{}",
            "client/v4/zones/{}/custom_pages"
        )
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "custom_pages"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CustomPagesCustomPageResultList.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CustomPagesCustomPageResultList.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts45.CustomPages.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except(
            "client/v4/accounts/{}/custom_pages/assets",
            "client/v4/accounts/{}/custom_pages/{}",
            "client/v4/radar/cves/{}/epss",
            "client/v4/zones/{}/custom_pages/assets",
            "client/v4/zones/{}/custom_pages/{}",
            "client/v4/{}/{}/custom_pages/assets"
        )
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "custom_pages"
        \.identifier
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CustomPagesCustomPageResult.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CustomPagesCustomPageResult.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts45.CustomPages.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("client/v4/accounts/{}/custom_pages/{}", "client/v4/user/tokens/{}/value", "client/v4/zones/{}/custom_pages/{}")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "custom_pages"
        \.identifier
        HTTP.Body.json(CloudflareContracts45.CustomPages.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CustomPagesCustomPageResult.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CustomPagesCustomPageResult.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts45.CustomPages {
    public enum Request {}
}

extension CloudflareContracts45.CustomPages.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var state: CloudflareContracts45.CustomPages.Request.Replace.State
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>

        public init(state: CloudflareContracts45.CustomPages.Request.Replace.State, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>) {
            self.state = state
            self.url = url
        }
    }
}

extension CloudflareContracts45.CustomPages.Request.Replace.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "default": .`default`
            case "customized": .customized
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`default`: "default"
        case .customized: "customized"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts45.CustomPages.Request.Replace {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case customized
        case other(String)
    }
}

extension CloudflareContracts45.DnsRecords {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Usage: Usage.Interface, Sendable {
        public protocol Interface {
            func get(accountOrZone: String, accountOrZoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.DnsRecordsDnsResponseAccountUsage
        }
    }
}

extension CloudflareContracts45.DnsRecords.Usage: HTTP.Interface {}

extension CloudflareContracts45.DnsRecords.Usage.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/dns_records/usage", "client/v4/zones/{}/dns_records/usage", "client/v4/zones/{}/dns_records/{}")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "dns_records/usage"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DnsRecordsDnsResponseAccountUsage.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DnsRecordsDnsResponseAccountUsage.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts45 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DnsRecords: DnsRecords.Interface, Sendable {
        public protocol Interface {
            var usage: CloudflareContracts45.DnsRecords.Usage { get }
        }
    }
}

extension CloudflareContracts45.DnsRecords: HTTP.Interface {}
