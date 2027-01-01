public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Coder
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension CloudflareContracts16.Accounts.CustomPages {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PreviewTokens: PreviewTokens.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: CloudflareContracts16.Accounts.CustomPages.PreviewTokens.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.CustomPagesPreviewTokenResult
        }
    }
}

extension CloudflareContracts16.Accounts.CustomPages.PreviewTokens: HTTP.Interface {}

extension CloudflareContracts16.Accounts.CustomPages.PreviewTokens.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "custom_pages/preview_tokens"
        HTTP.Body.json(CloudflareContracts16.Accounts.CustomPages.PreviewTokens.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CustomPagesPreviewTokenResult.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CustomPagesPreviewTokenResult.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts16.Accounts.CustomPages.PreviewTokens {
    public enum Request {}
}

extension CloudflareContracts16.Accounts.CustomPages.PreviewTokens.Request {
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

extension CloudflareContracts16.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CustomPages: CustomPages.Interface, Sendable {
        public protocol Interface {
            var assets: CloudflareContracts16.Accounts.CustomPages.Assets { get }
            var previewTokens: CloudflareContracts16.Accounts.CustomPages.PreviewTokens { get }
            func list(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.CustomPagesCustomPageResultList
            func get(accountId: String, identifier: String) async throws(Cloudflare.Failure) -> Cloudflare.CustomPagesCustomPageResult
            func replace(
                accountId: String,
                identifier: String,
                _ request: CloudflareContracts16.Accounts.CustomPages.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.CustomPagesCustomPageResult
        }
    }
}

extension CloudflareContracts16.Accounts.CustomPages: HTTP.Interface {}

extension CloudflareContracts16.Accounts.CustomPages.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "custom_pages"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CustomPagesCustomPageResultList.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CustomPagesCustomPageResultList.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts16.Accounts.CustomPages.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/custom_pages/assets")
        "client/v4/accounts"
        \.accountId
        "custom_pages"
        \.identifier
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CustomPagesCustomPageResult.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CustomPagesCustomPageResult.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts16.Accounts.CustomPages.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "custom_pages"
        \.identifier
        HTTP.Body.json(CloudflareContracts16.Accounts.CustomPages.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CustomPagesCustomPageResult.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CustomPagesCustomPageResult.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts16.Accounts.CustomPages {
    public enum Request {}
}

extension CloudflareContracts16.Accounts.CustomPages.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var state: CloudflareContracts16.Accounts.CustomPages.Request.Replace.State
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>

        public init(state: CloudflareContracts16.Accounts.CustomPages.Request.Replace.State, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>) {
            self.state = state
            self.url = url
        }
    }
}

extension CloudflareContracts16.Accounts.CustomPages.Request.Replace.State {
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

extension CloudflareContracts16.Accounts.CustomPages.Request.Replace {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case customized
        case other(String)
    }
}
