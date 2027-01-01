public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_5
public import Cloudflare_Types_6
public import Cloudflare_Types_7
public import Cloudflare_Types_8
public import Coder
import Coder_Macros
public import Form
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
import JSON_IETF_RFC_3986
public import JSON_Macros

extension CloudflareContracts14.Accounts.BrowserRendering {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Crawl: Crawl.Interface, Sendable {
        public protocol Interface {
            var records: CloudflareContracts14.Accounts.BrowserRendering.Crawl.Records { get }
            func create(
                accountId: String,
                _ query: CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.CreateQuery,
                _ request: CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.CreateBody
            ) async throws(Cloudflare.Failure) -> Cloudflare.BrapiPostBatchBrowserRenderingDeprecatedReply
            func get(
                accountId: String,
                jobId: String,
                _ query: CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.BrapiGetCrawlResultBrowserRenderingDeprecatedReply
            func delete(accountId: String, jobId: String) async throws(Cloudflare.Failure) -> Cloudflare.BrapiDeleteCancelCrawlBrowserRenderingDeprecatedReply
        }
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Crawl: HTTP.Interface {}

extension CloudflareContracts14.Accounts.BrowserRendering.Crawl.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "browser-rendering/crawl"
        HTTP.Query.form(CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.CreateQuery.self)
        HTTP.Body.json(CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.CreateBody.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.BrapiPostBatchBrowserRenderingDeprecatedReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.BrapiPostBatchBrowserRenderingDeprecatedReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Crawl.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "browser-rendering/crawl"
        \.jobId
        HTTP.Query.form(CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.BrapiGetCrawlResultBrowserRenderingDeprecatedReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.BrapiGetCrawlResultBrowserRenderingDeprecatedReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Crawl.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "browser-rendering/crawl"
        \.jobId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.BrapiDeleteCancelCrawlBrowserRenderingDeprecatedReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.BrapiDeleteCancelCrawlBrowserRenderingDeprecatedReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Crawl {
    public enum Request {}
}

extension CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("cacheTTL")
        public var cacheTtl: Int64?

        public init(cacheTtl: Int64? = nil) {
            self.cacheTtl = cacheTtl
        }
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request {
    public enum CreateBody: Hashable, Sendable, JSON.Coded {
        indirect case kitesurf(CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.CreateBody.Kitesurf)
        indirect case object(CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.CreateBody.Object)
        case other(JSON)
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("cacheTTL")
        public var cacheTtl: Int64?
        public var status: CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.GetQuery.Status?
        public var cursor: Double?
        public var limit: Int64?

        public init(cacheTtl: Int64? = nil, status: CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.GetQuery.Status? = nil, cursor: Double? = nil, limit: Int64? = nil) {
            self.cacheTtl = cacheTtl
            self.status = status
            self.cursor = cursor
            self.limit = limit
        }
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.CreateBody.Kitesurf.AllowResourceTypes {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("document")].contains(json) { return .document(try String.coder.parse(json: json)) }
                if json.isString && [.string("stylesheet")].contains(json) { return .stylesheet(try String.coder.parse(json: json)) }
                if json.isString && [.string("image")].contains(json) { return .image(try String.coder.parse(json: json)) }
                if json.isString && [.string("media")].contains(json) { return .media(try String.coder.parse(json: json)) }
                if json.isString && [.string("font")].contains(json) { return .font(try String.coder.parse(json: json)) }
                if json.isString && [.string("script")].contains(json) { return .script(try String.coder.parse(json: json)) }
                if json.isString && [.string("texttrack")].contains(json) { return .texttrack(try String.coder.parse(json: json)) }
                if json.isString && [.string("xhr")].contains(json) { return .xhr(try String.coder.parse(json: json)) }
                if json.isString && [.string("fetch")].contains(json) { return .fetch(try String.coder.parse(json: json)) }
                if json.isString && [.string("prefetch")].contains(json) { return .prefetch(try String.coder.parse(json: json)) }
                if json.isString && [.string("eventsource")].contains(json) { return .eventsource(try String.coder.parse(json: json)) }
                if json.isString && [.string("websocket")].contains(json) { return .websocket(try String.coder.parse(json: json)) }
                if json.isString && [.string("manifest")].contains(json) { return .manifest(try String.coder.parse(json: json)) }
                if json.isString && [.string("signedexchange")].contains(json) { return .signedexchange(try String.coder.parse(json: json)) }
                if json.isString && [.string("ping")].contains(json) { return .ping(try String.coder.parse(json: json)) }
                if json.isString && [.string("cspviolationreport")].contains(json) { return .cspviolationreport(try String.coder.parse(json: json)) }
                if json.isString && [.string("preflight")].contains(json) { return .preflight(try String.coder.parse(json: json)) }
                if json.isString && [.string("other")].contains(json) { return .otherValue(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .document(let value): try String.coder.json(value)
                case .stylesheet(let value): try String.coder.json(value)
                case .image(let value): try String.coder.json(value)
                case .media(let value): try String.coder.json(value)
                case .font(let value): try String.coder.json(value)
                case .script(let value): try String.coder.json(value)
                case .texttrack(let value): try String.coder.json(value)
                case .xhr(let value): try String.coder.json(value)
                case .fetch(let value): try String.coder.json(value)
                case .prefetch(let value): try String.coder.json(value)
                case .eventsource(let value): try String.coder.json(value)
                case .websocket(let value): try String.coder.json(value)
                case .manifest(let value): try String.coder.json(value)
                case .signedexchange(let value): try String.coder.json(value)
                case .ping(let value): try String.coder.json(value)
                case .cspviolationreport(let value): try String.coder.json(value)
                case .preflight(let value): try String.coder.json(value)
                case .otherValue(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.CreateBody.Kitesurf.ContentUse {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("reference")].contains(json) { return .reference(try String.coder.parse(json: json)) }
                if json.isString && [.string("full")].contains(json) { return .full(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .reference(let value): try String.coder.json(value)
                case .full(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.CreateBody.Kitesurf.CrawlPurposes {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("search")].contains(json) { return .search(try String.coder.parse(json: json)) }
                if json.isString && [.string("ai-input")].contains(json) { return .aiInput(try String.coder.parse(json: json)) }
                if json.isString && [.string("ai-train")].contains(json) { return .aiTrain(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .search(let value): try String.coder.json(value)
                case .aiInput(let value): try String.coder.json(value)
                case .aiTrain(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.CreateBody.Kitesurf.Formats {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "html": .html
            case "markdown": .markdown
            case "json": .json
            case "links": .links
            case "screenshot": .screenshot
            case "pdf": .pdf
            case "scrape": .scrape
            case "accessibilityTree": .accessibilityTree
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .html: "html"
        case .markdown: "markdown"
        case .json: "json"
        case .links: "links"
        case .screenshot: "screenshot"
        case .pdf: "pdf"
        case .scrape: "scrape"
        case .accessibilityTree: "accessibilityTree"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.CreateBody.Kitesurf.RejectResourceTypes {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("document")].contains(json) { return .document(try String.coder.parse(json: json)) }
                if json.isString && [.string("stylesheet")].contains(json) { return .stylesheet(try String.coder.parse(json: json)) }
                if json.isString && [.string("image")].contains(json) { return .image(try String.coder.parse(json: json)) }
                if json.isString && [.string("media")].contains(json) { return .media(try String.coder.parse(json: json)) }
                if json.isString && [.string("font")].contains(json) { return .font(try String.coder.parse(json: json)) }
                if json.isString && [.string("script")].contains(json) { return .script(try String.coder.parse(json: json)) }
                if json.isString && [.string("texttrack")].contains(json) { return .texttrack(try String.coder.parse(json: json)) }
                if json.isString && [.string("xhr")].contains(json) { return .xhr(try String.coder.parse(json: json)) }
                if json.isString && [.string("fetch")].contains(json) { return .fetch(try String.coder.parse(json: json)) }
                if json.isString && [.string("prefetch")].contains(json) { return .prefetch(try String.coder.parse(json: json)) }
                if json.isString && [.string("eventsource")].contains(json) { return .eventsource(try String.coder.parse(json: json)) }
                if json.isString && [.string("websocket")].contains(json) { return .websocket(try String.coder.parse(json: json)) }
                if json.isString && [.string("manifest")].contains(json) { return .manifest(try String.coder.parse(json: json)) }
                if json.isString && [.string("signedexchange")].contains(json) { return .signedexchange(try String.coder.parse(json: json)) }
                if json.isString && [.string("ping")].contains(json) { return .ping(try String.coder.parse(json: json)) }
                if json.isString && [.string("cspviolationreport")].contains(json) { return .cspviolationreport(try String.coder.parse(json: json)) }
                if json.isString && [.string("preflight")].contains(json) { return .preflight(try String.coder.parse(json: json)) }
                if json.isString && [.string("other")].contains(json) { return .otherValue(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .document(let value): try String.coder.json(value)
                case .stylesheet(let value): try String.coder.json(value)
                case .image(let value): try String.coder.json(value)
                case .media(let value): try String.coder.json(value)
                case .font(let value): try String.coder.json(value)
                case .script(let value): try String.coder.json(value)
                case .texttrack(let value): try String.coder.json(value)
                case .xhr(let value): try String.coder.json(value)
                case .fetch(let value): try String.coder.json(value)
                case .prefetch(let value): try String.coder.json(value)
                case .eventsource(let value): try String.coder.json(value)
                case .websocket(let value): try String.coder.json(value)
                case .manifest(let value): try String.coder.json(value)
                case .signedexchange(let value): try String.coder.json(value)
                case .ping(let value): try String.coder.json(value)
                case .cspviolationreport(let value): try String.coder.json(value)
                case .preflight(let value): try String.coder.json(value)
                case .otherValue(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.CreateBody.Kitesurf.Render {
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

extension CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.CreateBody.Kitesurf.Source {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("sitemaps")].contains(json) { return .sitemaps(try String.coder.parse(json: json)) }
                if json.isString && [.string("links")].contains(json) { return .links(try String.coder.parse(json: json)) }
                if json.isString && [.string("all")].contains(json) { return .all(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .sitemaps(let value): try String.coder.json(value)
                case .links(let value): try String.coder.json(value)
                case .all(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.CreateBody.Kitesurf {
    public enum AllowResourceTypes: Hashable, Sendable, JSON.Coded {
        indirect case document(String)
        indirect case stylesheet(String)
        indirect case image(String)
        indirect case media(String)
        indirect case font(String)
        indirect case script(String)
        indirect case texttrack(String)
        indirect case xhr(String)
        indirect case fetch(String)
        indirect case prefetch(String)
        indirect case eventsource(String)
        indirect case websocket(String)
        indirect case manifest(String)
        indirect case signedexchange(String)
        indirect case ping(String)
        indirect case cspviolationreport(String)
        indirect case preflight(String)
        indirect case otherValue(String)
        case other(JSON)
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.CreateBody.Kitesurf {
    public enum ContentUse: Hashable, Sendable, JSON.Coded {
        indirect case reference(String)
        indirect case full(String)
        case other(JSON)
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.CreateBody.Kitesurf {
    public enum CrawlPurposes: Hashable, Sendable, JSON.Coded {
        indirect case search(String)
        indirect case aiInput(String)
        indirect case aiTrain(String)
        case other(JSON)
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.CreateBody.Kitesurf {
    public enum Formats: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case html
        case markdown
        case json
        case links
        case screenshot
        case pdf
        case scrape
        case accessibilityTree
        case other(String)
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.CreateBody.Kitesurf {
    public enum RejectResourceTypes: Hashable, Sendable, JSON.Coded {
        indirect case document(String)
        indirect case stylesheet(String)
        indirect case image(String)
        indirect case media(String)
        indirect case font(String)
        indirect case script(String)
        indirect case texttrack(String)
        indirect case xhr(String)
        indirect case fetch(String)
        indirect case prefetch(String)
        indirect case eventsource(String)
        indirect case websocket(String)
        indirect case manifest(String)
        indirect case signedexchange(String)
        indirect case ping(String)
        indirect case cspviolationreport(String)
        indirect case preflight(String)
        indirect case otherValue(String)
        case other(JSON)
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.CreateBody.Kitesurf {
    public enum Render: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.CreateBody.Kitesurf {
    public enum Source: Hashable, Sendable, JSON.Coded {
        indirect case sitemaps(String)
        indirect case links(String)
        indirect case all(String)
        case other(JSON)
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.CreateBody.Object.ContentUse {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("reference")].contains(json) { return .reference(try String.coder.parse(json: json)) }
                if json.isString && [.string("full")].contains(json) { return .full(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .reference(let value): try String.coder.json(value)
                case .full(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.CreateBody.Object.CrawlPurposes {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("search")].contains(json) { return .search(try String.coder.parse(json: json)) }
                if json.isString && [.string("ai-input")].contains(json) { return .aiInput(try String.coder.parse(json: json)) }
                if json.isString && [.string("ai-train")].contains(json) { return .aiTrain(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .search(let value): try String.coder.json(value)
                case .aiInput(let value): try String.coder.json(value)
                case .aiTrain(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.CreateBody.Object.Formats {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "html": .html
            case "markdown": .markdown
            case "json": .json
            case "links": .links
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .html: "html"
        case .markdown: "markdown"
        case .json: "json"
        case .links: "links"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.CreateBody.Object.Render {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(false) else { throw .typeMismatch(expected: "false", got: "another value") }
                return .`false`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(false) }
        )
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.CreateBody.Object.Source {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("sitemaps")].contains(json) { return .sitemaps(try String.coder.parse(json: json)) }
                if json.isString && [.string("links")].contains(json) { return .links(try String.coder.parse(json: json)) }
                if json.isString && [.string("all")].contains(json) { return .all(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .sitemaps(let value): try String.coder.json(value)
                case .links(let value): try String.coder.json(value)
                case .all(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.CreateBody.Object {
    public enum ContentUse: Hashable, Sendable, JSON.Coded {
        indirect case reference(String)
        indirect case full(String)
        case other(JSON)
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.CreateBody.Object {
    public enum CrawlPurposes: Hashable, Sendable, JSON.Coded {
        indirect case search(String)
        indirect case aiInput(String)
        indirect case aiTrain(String)
        case other(JSON)
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.CreateBody.Object {
    public enum Formats: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case html
        case markdown
        case json
        case links
        case other(String)
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.CreateBody.Object {
    public enum Render: Hashable, Sendable, JSON.Coded {
        case `false`
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.CreateBody.Object {
    public enum Source: Hashable, Sendable, JSON.Coded {
        indirect case sitemaps(String)
        indirect case links(String)
        indirect case all(String)
        case other(JSON)
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.CreateBody {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["render"] == .bool(false) { return .object(try CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.CreateBody.Object.coder.parse(json: json)) }
                if json.isObject && json["render"] == .bool(true) { return .kitesurf(try CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.CreateBody.Kitesurf.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .kitesurf(let value): try CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.CreateBody.Kitesurf.coder.json(value)
                case .object(let value): try CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.CreateBody.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.CreateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Kitesurf: Hashable, Sendable, JSON.Coded {
        @Absent(CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.CreateBody.Kitesurf.Render.`true`)
        public let render: CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.CreateBody.Kitesurf.Render
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        @Named("actionTimeout")
        public var actionTimeout: Int64?
        @Named("addScriptTag")
        public var addScriptTag: [Cloudflare.AddScriptTag]?
        @Named("addStyleTag")
        public var addStyleTag: [Cloudflare.AddStyleTag]?
        @Named("allowRequestPattern")
        public var allowRequestPattern: [String]?
        @Named("allowResourceTypes")
        public var allowResourceTypes: [CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.CreateBody.Kitesurf.AllowResourceTypes]?
        public var authenticate: Cloudflare.Authenticate?
        @Named("bestAttempt")
        public var bestAttempt: Bool?
        public var browser: String?
        @Named("contentUse")
        public var contentUse: CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.CreateBody.Kitesurf.ContentUse?
        public var cookies: [Cloudflare.Cookies]?
        @Named("crawlPurposes")
        public var crawlPurposes: [CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.CreateBody.Kitesurf.CrawlPurposes]?
        public var depth: Int64?
        public var elements: [Cloudflare.Elements3]?
        @Named("emulateMediaType")
        public var emulateMediaType: String?
        public var formats: [CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.CreateBody.Kitesurf.Formats]?
        @Named("gotoOptions")
        public var gotoOptions: Cloudflare.GotoOptions?
        @Named("interestingOnly")
        public var interestingOnly: Bool?
        @Named("jsonOptions")
        public var jsonOptions: Cloudflare.JsonOptions?
        public var limit: Int64?
        @Named("maxAge")
        public var maxAge: Int64?
        @Named("modifiedSince")
        public var modifiedSince: Int64?
        public var options: Cloudflare.Options2?
        @Named("ownedZoneCrawl")
        public var ownedZoneCrawl: Bool?
        @Named("pdfOptions")
        public var pdfOptions: Cloudflare.PdfOptions?
        @Named("rejectRequestPattern")
        public var rejectRequestPattern: [String]?
        @Named("rejectResourceTypes")
        public var rejectResourceTypes: [CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.CreateBody.Kitesurf.RejectResourceTypes]?
        public var root: String?
        @Named("screenshotOptions")
        public var screenshotOptions: Cloudflare.ScreenshotOptions?
        @Named("scrollPage")
        public var scrollPage: Bool?
        public var selector: String?
        @Named("setExtraHTTPHeaders")
        public var setExtraHttpHeaders: [String: String]?
        @Named("setJavaScriptEnabled")
        public var setJavaScriptEnabled: Bool?
        public var source: CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.CreateBody.Kitesurf.Source?
        public var viewport: Cloudflare.Viewport?
        @Named("waitForSelector")
        public var waitForSelector: Cloudflare.WaitForSelector?
        @Named("waitForTimeout")
        public var waitForTimeout: Int64?

        @inline(never)
        public init(
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            actionTimeout: Int64? = nil,
            addScriptTag: [Cloudflare.AddScriptTag]? = nil,
            addStyleTag: [Cloudflare.AddStyleTag]? = nil,
            allowRequestPattern: [String]? = nil,
            allowResourceTypes: [CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.CreateBody.Kitesurf.AllowResourceTypes]? = nil,
            authenticate: Cloudflare.Authenticate? = nil,
            bestAttempt: Bool? = nil,
            browser: String? = nil,
            contentUse: CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.CreateBody.Kitesurf.ContentUse? = nil,
            cookies: [Cloudflare.Cookies]? = nil,
            crawlPurposes: [CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.CreateBody.Kitesurf.CrawlPurposes]? = nil,
            depth: Int64? = nil,
            elements: [Cloudflare.Elements3]? = nil,
            emulateMediaType: String? = nil,
            formats: [CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.CreateBody.Kitesurf.Formats]? = nil,
            gotoOptions: Cloudflare.GotoOptions? = nil,
            interestingOnly: Bool? = nil,
            jsonOptions: Cloudflare.JsonOptions? = nil,
            limit: Int64? = nil,
            maxAge: Int64? = nil,
            modifiedSince: Int64? = nil,
            options: Cloudflare.Options2? = nil,
            ownedZoneCrawl: Bool? = nil,
            pdfOptions: Cloudflare.PdfOptions? = nil,
            rejectRequestPattern: [String]? = nil,
            rejectResourceTypes: [CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.CreateBody.Kitesurf.RejectResourceTypes]? = nil,
            root: String? = nil,
            screenshotOptions: Cloudflare.ScreenshotOptions? = nil,
            scrollPage: Bool? = nil,
            selector: String? = nil,
            setExtraHttpHeaders: [String: String]? = nil,
            setJavaScriptEnabled: Bool? = nil,
            source: CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.CreateBody.Kitesurf.Source? = nil,
            viewport: Cloudflare.Viewport? = nil,
            waitForSelector: Cloudflare.WaitForSelector? = nil,
            waitForTimeout: Int64? = nil
        ) {
            self.url = url
            self.actionTimeout = actionTimeout
            self.addScriptTag = addScriptTag
            self.addStyleTag = addStyleTag
            self.allowRequestPattern = allowRequestPattern
            self.allowResourceTypes = allowResourceTypes
            self.authenticate = authenticate
            self.bestAttempt = bestAttempt
            self.browser = browser
            self.contentUse = contentUse
            self.cookies = cookies
            self.crawlPurposes = crawlPurposes
            self.depth = depth
            self.elements = elements
            self.emulateMediaType = emulateMediaType
            self.formats = formats
            self.gotoOptions = gotoOptions
            self.interestingOnly = interestingOnly
            self.jsonOptions = jsonOptions
            self.limit = limit
            self.maxAge = maxAge
            self.modifiedSince = modifiedSince
            self.options = options
            self.ownedZoneCrawl = ownedZoneCrawl
            self.pdfOptions = pdfOptions
            self.rejectRequestPattern = rejectRequestPattern
            self.rejectResourceTypes = rejectResourceTypes
            self.root = root
            self.screenshotOptions = screenshotOptions
            self.scrollPage = scrollPage
            self.selector = selector
            self.setExtraHttpHeaders = setExtraHttpHeaders
            self.setJavaScriptEnabled = setJavaScriptEnabled
            self.source = source
            self.viewport = viewport
            self.waitForSelector = waitForSelector
            self.waitForTimeout = waitForTimeout
            self.render = .`true`
        }

        private init(
            render: CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.CreateBody.Kitesurf.Render,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            actionTimeout: Int64?,
            addScriptTag: [Cloudflare.AddScriptTag]?,
            addStyleTag: [Cloudflare.AddStyleTag]?,
            allowRequestPattern: [String]?,
            allowResourceTypes: [CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.CreateBody.Kitesurf.AllowResourceTypes]?,
            authenticate: Cloudflare.Authenticate?,
            bestAttempt: Bool?,
            browser: String?,
            contentUse: CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.CreateBody.Kitesurf.ContentUse?,
            cookies: [Cloudflare.Cookies]?,
            crawlPurposes: [CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.CreateBody.Kitesurf.CrawlPurposes]?,
            depth: Int64?,
            elements: [Cloudflare.Elements3]?,
            emulateMediaType: String?,
            formats: [CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.CreateBody.Kitesurf.Formats]?,
            gotoOptions: Cloudflare.GotoOptions?,
            interestingOnly: Bool?,
            jsonOptions: Cloudflare.JsonOptions?,
            limit: Int64?,
            maxAge: Int64?,
            modifiedSince: Int64?,
            options: Cloudflare.Options2?,
            ownedZoneCrawl: Bool?,
            pdfOptions: Cloudflare.PdfOptions?,
            rejectRequestPattern: [String]?,
            rejectResourceTypes: [CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.CreateBody.Kitesurf.RejectResourceTypes]?,
            root: String?,
            screenshotOptions: Cloudflare.ScreenshotOptions?,
            scrollPage: Bool?,
            selector: String?,
            setExtraHttpHeaders: [String: String]?,
            setJavaScriptEnabled: Bool?,
            source: CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.CreateBody.Kitesurf.Source?,
            viewport: Cloudflare.Viewport?,
            waitForSelector: Cloudflare.WaitForSelector?,
            waitForTimeout: Int64?
        ) {
            self.render = render
            self.url = url
            self.actionTimeout = actionTimeout
            self.addScriptTag = addScriptTag
            self.addStyleTag = addStyleTag
            self.allowRequestPattern = allowRequestPattern
            self.allowResourceTypes = allowResourceTypes
            self.authenticate = authenticate
            self.bestAttempt = bestAttempt
            self.browser = browser
            self.contentUse = contentUse
            self.cookies = cookies
            self.crawlPurposes = crawlPurposes
            self.depth = depth
            self.elements = elements
            self.emulateMediaType = emulateMediaType
            self.formats = formats
            self.gotoOptions = gotoOptions
            self.interestingOnly = interestingOnly
            self.jsonOptions = jsonOptions
            self.limit = limit
            self.maxAge = maxAge
            self.modifiedSince = modifiedSince
            self.options = options
            self.ownedZoneCrawl = ownedZoneCrawl
            self.pdfOptions = pdfOptions
            self.rejectRequestPattern = rejectRequestPattern
            self.rejectResourceTypes = rejectResourceTypes
            self.root = root
            self.screenshotOptions = screenshotOptions
            self.scrollPage = scrollPage
            self.selector = selector
            self.setExtraHttpHeaders = setExtraHttpHeaders
            self.setJavaScriptEnabled = setJavaScriptEnabled
            self.source = source
            self.viewport = viewport
            self.waitForSelector = waitForSelector
            self.waitForTimeout = waitForTimeout
        }
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.CreateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public let render: CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.CreateBody.Object.Render
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        @Named("contentUse")
        public var contentUse: CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.CreateBody.Object.ContentUse?
        @Named("crawlPurposes")
        public var crawlPurposes: [CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.CreateBody.Object.CrawlPurposes]?
        public var depth: Int64?
        public var formats: [CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.CreateBody.Object.Formats]?
        @Named("jsonOptions")
        public var jsonOptions: Cloudflare.JsonOptions?
        public var limit: Int64?
        @Named("maxAge")
        public var maxAge: Int64?
        @Named("modifiedSince")
        public var modifiedSince: Int64?
        public var options: Cloudflare.Options2?
        @Named("ownedZoneCrawl")
        public var ownedZoneCrawl: Bool?
        public var source: CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.CreateBody.Object.Source?

        public init(
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            contentUse: CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.CreateBody.Object.ContentUse? = nil,
            crawlPurposes: [CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.CreateBody.Object.CrawlPurposes]? = nil,
            depth: Int64? = nil,
            formats: [CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.CreateBody.Object.Formats]? = nil,
            jsonOptions: Cloudflare.JsonOptions? = nil,
            limit: Int64? = nil,
            maxAge: Int64? = nil,
            modifiedSince: Int64? = nil,
            options: Cloudflare.Options2? = nil,
            ownedZoneCrawl: Bool? = nil,
            source: CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.CreateBody.Object.Source? = nil
        ) {
            self.url = url
            self.contentUse = contentUse
            self.crawlPurposes = crawlPurposes
            self.depth = depth
            self.formats = formats
            self.jsonOptions = jsonOptions
            self.limit = limit
            self.maxAge = maxAge
            self.modifiedSince = modifiedSince
            self.options = options
            self.ownedZoneCrawl = ownedZoneCrawl
            self.source = source
            self.render = .`false`
        }

        private init(
            render: CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.CreateBody.Object.Render,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            contentUse: CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.CreateBody.Object.ContentUse?,
            crawlPurposes: [CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.CreateBody.Object.CrawlPurposes]?,
            depth: Int64?,
            formats: [CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.CreateBody.Object.Formats]?,
            jsonOptions: Cloudflare.JsonOptions?,
            limit: Int64?,
            maxAge: Int64?,
            modifiedSince: Int64?,
            options: Cloudflare.Options2?,
            ownedZoneCrawl: Bool?,
            source: CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.CreateBody.Object.Source?
        ) {
            self.render = render
            self.url = url
            self.contentUse = contentUse
            self.crawlPurposes = crawlPurposes
            self.depth = depth
            self.formats = formats
            self.jsonOptions = jsonOptions
            self.limit = limit
            self.maxAge = maxAge
            self.modifiedSince = modifiedSince
            self.options = options
            self.ownedZoneCrawl = ownedZoneCrawl
            self.source = source
        }
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.GetQuery.Status {
    public var description: String { rawValue }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Crawl.Request.GetQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case queued
        case errored
        case completed
        case disallowed
        case skipped
        case cancelled
    }
}
