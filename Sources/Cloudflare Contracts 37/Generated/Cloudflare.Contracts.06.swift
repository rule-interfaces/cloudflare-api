public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_2
public import Coder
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
import JSON_IETF_RFC_3986
public import JSON_Macros

extension CloudflareContracts37.Zones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CustomNs: CustomNs.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.DnsCustomNameserversGetResponse
            func replace(zoneId: String, _ request: CloudflareContracts37.Zones.CustomNs.Request.Replace) async throws(Cloudflare.Failure) -> Cloudflare.DnsCustomNameserversEmptyResponse2
        }
    }
}

extension CloudflareContracts37.Zones.CustomNs: HTTP.Interface {}

extension CloudflareContracts37.Zones.CustomNs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "custom_ns"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DnsCustomNameserversGetResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DnsCustomNameserversGetResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.CustomNs.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "custom_ns"
        HTTP.Body.json(CloudflareContracts37.Zones.CustomNs.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DnsCustomNameserversEmptyResponse2.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DnsCustomNameserversEmptyResponse2.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.CustomNs {
    public enum Request {}
}

extension CloudflareContracts37.Zones.CustomNs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var nsSet: Int64?

        public init(enabled: Bool? = nil, nsSet: Int64? = nil) {
            self.enabled = enabled
            self.nsSet = nsSet
        }
    }
}

extension CloudflareContracts37.Zones.CustomPages {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Assets: Assets.Interface, Sendable {
        public protocol Interface {
            func list(zoneId: String, _ query: CloudflareContracts37.Zones.CustomPages.Assets.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.CustomPagesCustomAssetResultList
            func create(zoneId: String, _ request: CloudflareContracts37.Zones.CustomPages.Assets.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.CustomPagesCustomAssetResult
            func get(zoneId: String, assetName: String) async throws(Cloudflare.Failure) -> Cloudflare.CustomPagesCustomAssetResult
            func replace(
                zoneId: String,
                assetName: String,
                _ request: CloudflareContracts37.Zones.CustomPages.Assets.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.CustomPagesCustomAssetResult
            func delete(zoneId: String, assetName: String) async throws(Cloudflare.Failure)
        }
    }
}

extension CloudflareContracts37.Zones.CustomPages.Assets: HTTP.Interface {}

extension CloudflareContracts37.Zones.CustomPages.Assets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "custom_pages/assets"
        HTTP.Query.form(CloudflareContracts37.Zones.CustomPages.Assets.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CustomPagesCustomAssetResultList.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CustomPagesCustomAssetResultList.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.CustomPages.Assets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "custom_pages/assets"
        HTTP.Body.json(CloudflareContracts37.Zones.CustomPages.Assets.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CustomPagesCustomAssetResult.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CustomPagesCustomAssetResult.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.CustomPages.Assets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "custom_pages/assets"
        \.assetName
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CustomPagesCustomAssetResult.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CustomPagesCustomAssetResult.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.CustomPages.Assets.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "custom_pages/assets"
        \.assetName
        HTTP.Body.json(CloudflareContracts37.Zones.CustomPages.Assets.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CustomPagesCustomAssetResult.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CustomPagesCustomAssetResult.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.CustomPages.Assets.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "custom_pages/assets"
        \.assetName
    }
}

extension CloudflareContracts37.Zones.CustomPages.Assets {
    public enum Request {}
}

extension CloudflareContracts37.Zones.CustomPages.Assets.Request {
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

extension CloudflareContracts37.Zones.CustomPages.Assets.Request {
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

extension CloudflareContracts37.Zones.CustomPages.Assets.Request {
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

extension CloudflareContracts37.Zones.CustomPages {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PreviewTokens: PreviewTokens.Interface, Sendable {
        public protocol Interface {
            func create(zoneId: String, _ request: CloudflareContracts37.Zones.CustomPages.PreviewTokens.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.CustomPagesPreviewTokenResult
        }
    }
}

extension CloudflareContracts37.Zones.CustomPages.PreviewTokens: HTTP.Interface {}

extension CloudflareContracts37.Zones.CustomPages.PreviewTokens.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "custom_pages/preview_tokens"
        HTTP.Body.json(CloudflareContracts37.Zones.CustomPages.PreviewTokens.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CustomPagesPreviewTokenResult.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CustomPagesPreviewTokenResult.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.CustomPages.PreviewTokens {
    public enum Request {}
}

extension CloudflareContracts37.Zones.CustomPages.PreviewTokens.Request {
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

extension CloudflareContracts37.Zones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CustomPages: CustomPages.Interface, Sendable {
        public protocol Interface {
            var assets: CloudflareContracts37.Zones.CustomPages.Assets { get }
            var previewTokens: CloudflareContracts37.Zones.CustomPages.PreviewTokens { get }
            func list(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.CustomPagesCustomPageResultList
            func get(zoneId: String, identifier: String) async throws(Cloudflare.Failure) -> Cloudflare.CustomPagesCustomPage
            func replace(
                zoneId: String,
                identifier: String,
                _ request: CloudflareContracts37.Zones.CustomPages.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.CustomPagesCustomPageResult
        }
    }
}

extension CloudflareContracts37.Zones.CustomPages: HTTP.Interface {}

extension CloudflareContracts37.Zones.CustomPages.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "custom_pages"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CustomPagesCustomPageResultList.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CustomPagesCustomPageResultList.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.CustomPages.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/zones/{}/custom_pages/assets")
        "client/v4/zones"
        \.zoneId
        "custom_pages"
        \.identifier
    }
}

extension CloudflareContracts37.Zones.CustomPages.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "custom_pages"
        \.identifier
        HTTP.Body.json(CloudflareContracts37.Zones.CustomPages.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CustomPagesCustomPageResult.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CustomPagesCustomPageResult.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.CustomPages {
    public enum Request {}
}

extension CloudflareContracts37.Zones.CustomPages.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var state: CloudflareContracts37.Zones.CustomPages.Request.Replace.State
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>

        public init(state: CloudflareContracts37.Zones.CustomPages.Request.Replace.State, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>) {
            self.state = state
            self.url = url
        }
    }
}

extension CloudflareContracts37.Zones.CustomPages.Request.Replace.State {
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

extension CloudflareContracts37.Zones.CustomPages.Request.Replace {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case customized
        case other(String)
    }
}
