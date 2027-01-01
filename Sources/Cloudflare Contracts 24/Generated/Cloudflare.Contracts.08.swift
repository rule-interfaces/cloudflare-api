public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
import JSON

extension CloudflareContracts24.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Pages: Pages.Interface, Sendable {
        public protocol Interface {
            var projects: CloudflareContracts24.Accounts.Pages.Projects { get }
        }
    }
}

extension CloudflareContracts24.Accounts.Pages: HTTP.Interface {}

extension CloudflareContracts24.Accounts.PayPerCrawl.Crawler {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stripe: Stripe.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.PayPerCrawlGetStripeConfigResponse
            func create(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.PayPerCrawlCreateStripeConfigResponse
            func delete(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.PayPerCrawlApiNoResultResponse
        }
    }
}

extension CloudflareContracts24.Accounts.PayPerCrawl.Crawler.Stripe: HTTP.Interface {}

extension CloudflareContracts24.Accounts.PayPerCrawl.Crawler.Stripe.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "pay-per-crawl/crawler/stripe"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PayPerCrawlGetStripeConfigResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PayPerCrawlGetStripeConfigResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.PayPerCrawl.Crawler.Stripe.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "pay-per-crawl/crawler/stripe"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PayPerCrawlCreateStripeConfigResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PayPerCrawlCreateStripeConfigResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.PayPerCrawl.Crawler.Stripe.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "pay-per-crawl/crawler/stripe"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PayPerCrawlApiNoResultResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PayPerCrawlApiNoResultResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.PayPerCrawl {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Crawler: Crawler.Interface, Sendable {
        public protocol Interface {
            var stripe: CloudflareContracts24.Accounts.PayPerCrawl.Crawler.Stripe { get }
        }
    }
}

extension CloudflareContracts24.Accounts.PayPerCrawl.Crawler: HTTP.Interface {}

extension CloudflareContracts24.Accounts.PayPerCrawl {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Crawlers: Crawlers.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.PayPerCrawlListCrawlersResponse
        }
    }
}

extension CloudflareContracts24.Accounts.PayPerCrawl.Crawlers: HTTP.Interface {}

extension CloudflareContracts24.Accounts.PayPerCrawl.Crawlers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "pay-per-crawl/crawlers"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PayPerCrawlListCrawlersResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PayPerCrawlListCrawlersResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.PayPerCrawl.Publisher {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stripe: Stripe.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.PayPerCrawlGetStripeConfigResponse
            func create(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.PayPerCrawlCreateStripeConfigResponse
            func delete(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.PayPerCrawlApiNoResultResponse
        }
    }
}

extension CloudflareContracts24.Accounts.PayPerCrawl.Publisher.Stripe: HTTP.Interface {}

extension CloudflareContracts24.Accounts.PayPerCrawl.Publisher.Stripe.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "pay-per-crawl/publisher/stripe"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PayPerCrawlGetStripeConfigResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PayPerCrawlGetStripeConfigResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.PayPerCrawl.Publisher.Stripe.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "pay-per-crawl/publisher/stripe"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PayPerCrawlCreateStripeConfigResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PayPerCrawlCreateStripeConfigResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.PayPerCrawl.Publisher.Stripe.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "pay-per-crawl/publisher/stripe"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PayPerCrawlApiNoResultResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PayPerCrawlApiNoResultResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.PayPerCrawl {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Publisher: Publisher.Interface, Sendable {
        public protocol Interface {
            var stripe: CloudflareContracts24.Accounts.PayPerCrawl.Publisher.Stripe { get }
        }
    }
}

extension CloudflareContracts24.Accounts.PayPerCrawl.Publisher: HTTP.Interface {}

extension CloudflareContracts24.Accounts.PayPerCrawl {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SignatureLink: SignatureLink.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.PayPerCrawlGetTermsSignatureLinkResponse
        }
    }
}

extension CloudflareContracts24.Accounts.PayPerCrawl.SignatureLink: HTTP.Interface {}

extension CloudflareContracts24.Accounts.PayPerCrawl.SignatureLink.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "pay-per-crawl/signature_link"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PayPerCrawlGetTermsSignatureLinkResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PayPerCrawlGetTermsSignatureLinkResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.PayPerCrawl.Terms {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Signature: Signature.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                _ query: CloudflareContracts24.Accounts.PayPerCrawl.Terms.Signature.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.PayPerCrawlGetTermsSignatureResponse
            func create(
                accountId: String,
                _ query: CloudflareContracts24.Accounts.PayPerCrawl.Terms.Signature.Request.CreateQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.PayPerCrawlApiNoResultResponse
        }
    }
}

extension CloudflareContracts24.Accounts.PayPerCrawl.Terms.Signature: HTTP.Interface {}

extension CloudflareContracts24.Accounts.PayPerCrawl.Terms.Signature.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "pay-per-crawl/terms/signature"
        HTTP.Query.form(CloudflareContracts24.Accounts.PayPerCrawl.Terms.Signature.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PayPerCrawlGetTermsSignatureResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PayPerCrawlGetTermsSignatureResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.PayPerCrawl.Terms.Signature.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "pay-per-crawl/terms/signature"
        HTTP.Query.form(CloudflareContracts24.Accounts.PayPerCrawl.Terms.Signature.Request.CreateQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PayPerCrawlApiNoResultResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PayPerCrawlApiNoResultResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.PayPerCrawl.Terms.Signature {
    public enum Request {}
}

extension CloudflareContracts24.Accounts.PayPerCrawl.Terms.Signature.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var remote: Bool?

        public init(remote: Bool? = nil) {
            self.remote = remote
        }
    }
}

extension CloudflareContracts24.Accounts.PayPerCrawl.Terms.Signature.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var eventType: CloudflareContracts24.Accounts.PayPerCrawl.Terms.Signature.Request.CreateQuery.EventType
        public var vid: String

        public init(eventType: CloudflareContracts24.Accounts.PayPerCrawl.Terms.Signature.Request.CreateQuery.EventType, vid: String) {
            self.eventType = eventType
            self.vid = vid
        }
    }
}

extension CloudflareContracts24.Accounts.PayPerCrawl.Terms.Signature.Request.CreateQuery.EventType {
    public var description: String { rawValue }
}

extension CloudflareContracts24.Accounts.PayPerCrawl.Terms.Signature.Request.CreateQuery {
    public enum EventType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case agreed
        case displayed
    }
}

extension CloudflareContracts24.Accounts.PayPerCrawl {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Terms: Terms.Interface, Sendable {
        public protocol Interface {
            var signature: CloudflareContracts24.Accounts.PayPerCrawl.Terms.Signature { get }
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.PayPerCrawlGetTermsResponse
        }
    }
}

extension CloudflareContracts24.Accounts.PayPerCrawl.Terms: HTTP.Interface {}

extension CloudflareContracts24.Accounts.PayPerCrawl.Terms.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "pay-per-crawl/terms"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PayPerCrawlGetTermsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PayPerCrawlGetTermsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}
