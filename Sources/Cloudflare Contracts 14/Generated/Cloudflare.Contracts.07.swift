public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_11
public import Cloudflare_Types_2
public import Cloudflare_Types_5
public import Cloudflare_Types_6
public import Cloudflare_Types_9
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

extension CloudflareContracts14.Accounts.BrowserRendering.Batch {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Records: Records.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, jobId: String, recordId: Int64, format: String) async throws(Cloudflare.Failure) -> String
        }
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Batch.Records: HTTP.Interface {}

extension CloudflareContracts14.Accounts.BrowserRendering.Batch.Records.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "browser-rendering/batch"
        \.jobId
        "records"
        \.recordId
        \.format
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Batch: Batch.Interface, Sendable {
        public protocol Interface {
            var records: CloudflareContracts14.Accounts.BrowserRendering.Batch.Records { get }
            func create(
                accountId: String,
                _ request: CloudflareContracts14.Accounts.BrowserRendering.Batch.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.BrapiPostBatchBrowserRenderingDeprecatedReply
            func get(
                accountId: String,
                jobId: String,
                _ query: CloudflareContracts14.Accounts.BrowserRendering.Batch.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.BrapiGetBatchResultBrowserRenderingDeprecatedReply
            func delete(accountId: String, jobId: String) async throws(Cloudflare.Failure) -> Cloudflare.BrapiDeleteCancelBatchBrowserRenderingDeprecatedReply
        }
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Batch: HTTP.Interface {}

extension CloudflareContracts14.Accounts.BrowserRendering.Batch.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "browser-rendering/batch"
        HTTP.Body.json(CloudflareContracts14.Accounts.BrowserRendering.Batch.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.BrapiPostBatchBrowserRenderingDeprecatedReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.BrapiPostBatchBrowserRenderingDeprecatedReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Batch.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "browser-rendering/batch"
        \.jobId
        HTTP.Query.form(CloudflareContracts14.Accounts.BrowserRendering.Batch.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.BrapiGetBatchResultBrowserRenderingDeprecatedReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.BrapiGetBatchResultBrowserRenderingDeprecatedReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Batch.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "browser-rendering/batch"
        \.jobId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.BrapiDeleteCancelBatchBrowserRenderingDeprecatedReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.BrapiDeleteCancelBatchBrowserRenderingDeprecatedReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Batch {
    public enum Request {}
}

extension CloudflareContracts14.Accounts.BrowserRendering.Batch.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var formats: [CloudflareContracts14.Accounts.BrowserRendering.Batch.Request.Create.Formats]
        public var urls: [Cloudflare.Urls]
        public var browser: String?
        @Named("contentUse")
        public var contentUse: CloudflareContracts14.Accounts.BrowserRendering.Batch.Request.Create.ContentUse?
        @Named("crawlPurposes")
        public var crawlPurposes: [CloudflareContracts14.Accounts.BrowserRendering.Batch.Request.Create.CrawlPurposes]?
        @Named("maxAge")
        public var maxAge: Int64?
        public var options: Cloudflare.Options?

        @inline(never)
        public init(
            formats: [CloudflareContracts14.Accounts.BrowserRendering.Batch.Request.Create.Formats],
            urls: [Cloudflare.Urls],
            browser: String? = nil,
            contentUse: CloudflareContracts14.Accounts.BrowserRendering.Batch.Request.Create.ContentUse? = nil,
            crawlPurposes: [CloudflareContracts14.Accounts.BrowserRendering.Batch.Request.Create.CrawlPurposes]? = nil,
            maxAge: Int64? = nil,
            options: Cloudflare.Options? = nil
        ) {
            self.formats = formats
            self.urls = urls
            self.browser = browser
            self.contentUse = contentUse
            self.crawlPurposes = crawlPurposes
            self.maxAge = maxAge
            self.options = options
        }
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Batch.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var status: CloudflareContracts14.Accounts.BrowserRendering.Batch.Request.GetQuery.Status?
        public var cursor: String?
        public var limit: Int64?

        public init(status: CloudflareContracts14.Accounts.BrowserRendering.Batch.Request.GetQuery.Status? = nil, cursor: String? = nil, limit: Int64? = nil) {
            self.status = status
            self.cursor = cursor
            self.limit = limit
        }
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Batch.Request.Create.ContentUse {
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

extension CloudflareContracts14.Accounts.BrowserRendering.Batch.Request.Create.CrawlPurposes {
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

extension CloudflareContracts14.Accounts.BrowserRendering.Batch.Request.Create.Formats {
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

extension CloudflareContracts14.Accounts.BrowserRendering.Batch.Request.Create {
    public enum ContentUse: Hashable, Sendable, JSON.Coded {
        indirect case reference(String)
        indirect case full(String)
        case other(JSON)
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Batch.Request.Create {
    public enum CrawlPurposes: Hashable, Sendable, JSON.Coded {
        indirect case search(String)
        indirect case aiInput(String)
        indirect case aiTrain(String)
        case other(JSON)
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Batch.Request.Create {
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

extension CloudflareContracts14.Accounts.BrowserRendering.Batch.Request.GetQuery.Status {
    public var description: String { rawValue }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Batch.Request.GetQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case queued
        case errored
        case completed
        case disallowed
        case skipped
        case cancelled
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Content: Content.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ query: CloudflareContracts14.Accounts.BrowserRendering.Content.Request.CreateQuery,
                _ request: CloudflareContracts14.Accounts.BrowserRendering.Content.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.BrapiPostContentBrowserRenderingDeprecatedReply
        }
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Content: HTTP.Interface {}

extension CloudflareContracts14.Accounts.BrowserRendering.Content.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "browser-rendering/content"
        HTTP.Query.form(CloudflareContracts14.Accounts.BrowserRendering.Content.Request.CreateQuery.self)
        HTTP.Body.json(CloudflareContracts14.Accounts.BrowserRendering.Content.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.BrapiPostContentBrowserRenderingDeprecatedReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.BrapiPostContentBrowserRenderingDeprecatedReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Content {
    public enum Request {}
}

extension CloudflareContracts14.Accounts.BrowserRendering.Content.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("cacheTTL")
        public var cacheTtl: Int64?
        public var browser: String?

        public init(cacheTtl: Int64? = nil, browser: String? = nil) {
            self.cacheTtl = cacheTtl
            self.browser = browser
        }
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Content.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("actionTimeout")
        public var actionTimeout: Int64?
        @Named("addScriptTag")
        public var addScriptTag: [Cloudflare.AddScriptTag]?
        @Named("addStyleTag")
        public var addStyleTag: [Cloudflare.AddStyleTag]?
        @Named("allowRequestPattern")
        public var allowRequestPattern: [String]?
        @Named("allowResourceTypes")
        public var allowResourceTypes: [CloudflareContracts14.Accounts.BrowserRendering.Content.Request.Create.AllowResourceTypes]?
        public var authenticate: Cloudflare.Authenticate?
        @Named("bestAttempt")
        public var bestAttempt: Bool?
        public var cookies: [Cloudflare.Cookies]?
        @Named("emulateMediaType")
        public var emulateMediaType: String?
        @Named("gotoOptions")
        public var gotoOptions: Cloudflare.GotoOptions?
        public var html: String?
        @Named("rejectRequestPattern")
        public var rejectRequestPattern: [String]?
        @Named("rejectResourceTypes")
        public var rejectResourceTypes: [CloudflareContracts14.Accounts.BrowserRendering.Content.Request.Create.RejectResourceTypes]?
        @Named("setExtraHTTPHeaders")
        public var setExtraHttpHeaders: [String: String]?
        @Named("setJavaScriptEnabled")
        public var setJavaScriptEnabled: Bool?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("userAgent")
        public var userAgent: String?
        public var viewport: Cloudflare.Viewport?
        @Named("waitForSelector")
        public var waitForSelector: Cloudflare.WaitForSelector?
        @Named("waitForTimeout")
        public var waitForTimeout: Int64?

        public init(
            actionTimeout: Int64? = nil,
            addScriptTag: [Cloudflare.AddScriptTag]? = nil,
            addStyleTag: [Cloudflare.AddStyleTag]? = nil,
            allowRequestPattern: [String]? = nil,
            allowResourceTypes: [CloudflareContracts14.Accounts.BrowserRendering.Content.Request.Create.AllowResourceTypes]? = nil,
            authenticate: Cloudflare.Authenticate? = nil,
            bestAttempt: Bool? = nil,
            cookies: [Cloudflare.Cookies]? = nil,
            emulateMediaType: String? = nil,
            gotoOptions: Cloudflare.GotoOptions? = nil,
            html: String? = nil,
            rejectRequestPattern: [String]? = nil,
            rejectResourceTypes: [CloudflareContracts14.Accounts.BrowserRendering.Content.Request.Create.RejectResourceTypes]? = nil,
            setExtraHttpHeaders: [String: String]? = nil,
            setJavaScriptEnabled: Bool? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            userAgent: String? = nil,
            viewport: Cloudflare.Viewport? = nil,
            waitForSelector: Cloudflare.WaitForSelector? = nil,
            waitForTimeout: Int64? = nil
        ) {
            self.actionTimeout = actionTimeout
            self.addScriptTag = addScriptTag
            self.addStyleTag = addStyleTag
            self.allowRequestPattern = allowRequestPattern
            self.allowResourceTypes = allowResourceTypes
            self.authenticate = authenticate
            self.bestAttempt = bestAttempt
            self.cookies = cookies
            self.emulateMediaType = emulateMediaType
            self.gotoOptions = gotoOptions
            self.html = html
            self.rejectRequestPattern = rejectRequestPattern
            self.rejectResourceTypes = rejectResourceTypes
            self.setExtraHttpHeaders = setExtraHttpHeaders
            self.setJavaScriptEnabled = setJavaScriptEnabled
            self.url = url
            self.userAgent = userAgent
            self.viewport = viewport
            self.waitForSelector = waitForSelector
            self.waitForTimeout = waitForTimeout
        }
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Content.Request.Create.AllowResourceTypes {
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

extension CloudflareContracts14.Accounts.BrowserRendering.Content.Request.Create.RejectResourceTypes {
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

extension CloudflareContracts14.Accounts.BrowserRendering.Content.Request.Create {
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

extension CloudflareContracts14.Accounts.BrowserRendering.Content.Request.Create {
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
