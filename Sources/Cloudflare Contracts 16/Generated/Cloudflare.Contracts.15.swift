public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Coder
public import Domain
public import Form
import Form_Domain
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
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

extension CloudflareContracts16.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CustomNs: CustomNs.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.DnsCustomNameserversAcnsResponseCollection
            func create(accountId: String, _ request: CloudflareContracts16.Accounts.CustomNs.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.DnsCustomNameserversAcnsResponseSingle
            func delete(accountId: String, customNsId: Coder::Coder.Text<Domain::Domain>) async throws(Cloudflare.Failure) -> Cloudflare.DnsCustomNameserversEmptyResponse
        }
    }
}

extension CloudflareContracts16.Accounts.CustomNs: HTTP.Interface {}

extension CloudflareContracts16.Accounts.CustomNs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "custom_ns"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DnsCustomNameserversAcnsResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DnsCustomNameserversAcnsResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts16.Accounts.CustomNs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "custom_ns"
        HTTP.Body.json(CloudflareContracts16.Accounts.CustomNs.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DnsCustomNameserversAcnsResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DnsCustomNameserversAcnsResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts16.Accounts.CustomNs.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "custom_ns"
        HTTP.Segment.form(Coder::Coder.Text<Domain::Domain>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DnsCustomNameserversEmptyResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DnsCustomNameserversEmptyResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts16.Accounts.CustomNs {
    public enum Request {}
}

extension CloudflareContracts16.Accounts.CustomNs.Request {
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

extension CloudflareContracts16.Accounts.CustomPages {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Assets: Assets.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, _ query: CloudflareContracts16.Accounts.CustomPages.Assets.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.CustomPagesCustomAssetResultList
            func create(accountId: String, _ request: CloudflareContracts16.Accounts.CustomPages.Assets.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.CustomPagesCustomAssetResult
            func get(accountId: String, assetName: String) async throws(Cloudflare.Failure) -> Cloudflare.CustomPagesCustomAssetResult
            func replace(
                accountId: String,
                assetName: String,
                _ request: CloudflareContracts16.Accounts.CustomPages.Assets.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.CustomPagesCustomAssetResult
            func delete(accountId: String, assetName: String) async throws(Cloudflare.Failure)
        }
    }
}

extension CloudflareContracts16.Accounts.CustomPages.Assets: HTTP.Interface {}

extension CloudflareContracts16.Accounts.CustomPages.Assets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "custom_pages/assets"
        HTTP.Query.form(CloudflareContracts16.Accounts.CustomPages.Assets.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CustomPagesCustomAssetResultList.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CustomPagesCustomAssetResultList.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts16.Accounts.CustomPages.Assets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "custom_pages/assets"
        HTTP.Body.json(CloudflareContracts16.Accounts.CustomPages.Assets.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CustomPagesCustomAssetResult.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CustomPagesCustomAssetResult.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts16.Accounts.CustomPages.Assets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "custom_pages/assets"
        \.assetName
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CustomPagesCustomAssetResult.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CustomPagesCustomAssetResult.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts16.Accounts.CustomPages.Assets.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "custom_pages/assets"
        \.assetName
        HTTP.Body.json(CloudflareContracts16.Accounts.CustomPages.Assets.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CustomPagesCustomAssetResult.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CustomPagesCustomAssetResult.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts16.Accounts.CustomPages.Assets.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "custom_pages/assets"
        \.assetName
    }
}

extension CloudflareContracts16.Accounts.CustomPages.Assets {
    public enum Request {}
}

extension CloudflareContracts16.Accounts.CustomPages.Assets.Request {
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

extension CloudflareContracts16.Accounts.CustomPages.Assets.Request {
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

extension CloudflareContracts16.Accounts.CustomPages.Assets.Request {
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
