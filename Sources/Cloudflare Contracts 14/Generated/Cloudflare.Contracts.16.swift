public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_2
public import Cloudflare_Types_4
public import Cloudflare_Types_5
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
    public struct Snapshot: Snapshot.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ query: CloudflareContracts14.Accounts.BrowserRendering.Snapshot.Request.CreateQuery,
                _ request: CloudflareContracts14.Accounts.BrowserRendering.Snapshot.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.BrapiPostSnapshotBrowserRenderingDeprecatedReply
        }
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Snapshot: HTTP.Interface {}

extension CloudflareContracts14.Accounts.BrowserRendering.Snapshot.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "browser-rendering/snapshot"
        HTTP.Query.form(CloudflareContracts14.Accounts.BrowserRendering.Snapshot.Request.CreateQuery.self)
        HTTP.Body.json(CloudflareContracts14.Accounts.BrowserRendering.Snapshot.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.BrapiPostSnapshotBrowserRenderingDeprecatedReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.BrapiPostSnapshotBrowserRenderingDeprecatedReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Snapshot {
    public enum Request {}
}

extension CloudflareContracts14.Accounts.BrowserRendering.Snapshot.Request {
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

extension CloudflareContracts14.Accounts.BrowserRendering.Snapshot.Request {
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
        public var allowResourceTypes: [CloudflareContracts14.Accounts.BrowserRendering.Snapshot.Request.Create.AllowResourceTypes]?
        public var authenticate: Cloudflare.Authenticate?
        @Named("bestAttempt")
        public var bestAttempt: Bool?
        public var cookies: [Cloudflare.Cookies]?
        public var customAi: [Cloudflare.CustomAi]?
        public var elements: [Cloudflare.Elements4]?
        @Named("emulateMediaType")
        public var emulateMediaType: String?
        @Named("excludeExternalLinks")
        public var excludeExternalLinks: Bool?
        public var formats: [CloudflareContracts14.Accounts.BrowserRendering.Snapshot.Request.Create.Formats]?
        @Named("gotoOptions")
        public var gotoOptions: Cloudflare.GotoOptions?
        public var html: String?
        @Named("interestingOnly")
        public var interestingOnly: Bool?
        @Named("pdfOptions")
        public var pdfOptions: Cloudflare.PdfOptions2?
        public var prompt: String?
        @Named("rejectRequestPattern")
        public var rejectRequestPattern: [String]?
        @Named("rejectResourceTypes")
        public var rejectResourceTypes: [CloudflareContracts14.Accounts.BrowserRendering.Snapshot.Request.Create.RejectResourceTypes]?
        public var responseFormat: Cloudflare.ResponseFormat2?
        public var root: String?
        @Named("screenshotOptions")
        public var screenshotOptions: Cloudflare.ScreenshotOptions3?
        @Named("scrollPage")
        public var scrollPage: Bool?
        public var selector: String?
        @Named("setExtraHTTPHeaders")
        public var setExtraHttpHeaders: [String: String]?
        @Named("setJavaScriptEnabled")
        public var setJavaScriptEnabled: Bool?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("userAgent")
        public var userAgent: String?
        public var viewport: Cloudflare.Viewport?
        @Named("visibleLinksOnly")
        public var visibleLinksOnly: Bool?
        @Named("waitForSelector")
        public var waitForSelector: Cloudflare.WaitForSelector?
        @Named("waitForTimeout")
        public var waitForTimeout: Int64?

        @inline(never)
        public init(
            actionTimeout: Int64? = nil,
            addScriptTag: [Cloudflare.AddScriptTag]? = nil,
            addStyleTag: [Cloudflare.AddStyleTag]? = nil,
            allowRequestPattern: [String]? = nil,
            allowResourceTypes: [CloudflareContracts14.Accounts.BrowserRendering.Snapshot.Request.Create.AllowResourceTypes]? = nil,
            authenticate: Cloudflare.Authenticate? = nil,
            bestAttempt: Bool? = nil,
            cookies: [Cloudflare.Cookies]? = nil,
            customAi: [Cloudflare.CustomAi]? = nil,
            elements: [Cloudflare.Elements4]? = nil,
            emulateMediaType: String? = nil,
            excludeExternalLinks: Bool? = nil,
            formats: [CloudflareContracts14.Accounts.BrowserRendering.Snapshot.Request.Create.Formats]? = nil,
            gotoOptions: Cloudflare.GotoOptions? = nil,
            html: String? = nil,
            interestingOnly: Bool? = nil,
            pdfOptions: Cloudflare.PdfOptions2? = nil,
            prompt: String? = nil,
            rejectRequestPattern: [String]? = nil,
            rejectResourceTypes: [CloudflareContracts14.Accounts.BrowserRendering.Snapshot.Request.Create.RejectResourceTypes]? = nil,
            responseFormat: Cloudflare.ResponseFormat2? = nil,
            root: String? = nil,
            screenshotOptions: Cloudflare.ScreenshotOptions3? = nil,
            scrollPage: Bool? = nil,
            selector: String? = nil,
            setExtraHttpHeaders: [String: String]? = nil,
            setJavaScriptEnabled: Bool? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            userAgent: String? = nil,
            viewport: Cloudflare.Viewport? = nil,
            visibleLinksOnly: Bool? = nil,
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
            self.customAi = customAi
            self.elements = elements
            self.emulateMediaType = emulateMediaType
            self.excludeExternalLinks = excludeExternalLinks
            self.formats = formats
            self.gotoOptions = gotoOptions
            self.html = html
            self.interestingOnly = interestingOnly
            self.pdfOptions = pdfOptions
            self.prompt = prompt
            self.rejectRequestPattern = rejectRequestPattern
            self.rejectResourceTypes = rejectResourceTypes
            self.responseFormat = responseFormat
            self.root = root
            self.screenshotOptions = screenshotOptions
            self.scrollPage = scrollPage
            self.selector = selector
            self.setExtraHttpHeaders = setExtraHttpHeaders
            self.setJavaScriptEnabled = setJavaScriptEnabled
            self.url = url
            self.userAgent = userAgent
            self.viewport = viewport
            self.visibleLinksOnly = visibleLinksOnly
            self.waitForSelector = waitForSelector
            self.waitForTimeout = waitForTimeout
        }
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Snapshot.Request.Create.AllowResourceTypes {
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

extension CloudflareContracts14.Accounts.BrowserRendering.Snapshot.Request.Create.Formats {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "content": .content
            case "screenshot": .screenshot
            case "markdown": .markdown
            case "accessibilityTree": .accessibilityTree
            case "pdf": .pdf
            case "links": .links
            case "scrape": .scrape
            case "json": .json
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .content: "content"
        case .screenshot: "screenshot"
        case .markdown: "markdown"
        case .accessibilityTree: "accessibilityTree"
        case .pdf: "pdf"
        case .links: "links"
        case .scrape: "scrape"
        case .json: "json"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Snapshot.Request.Create.RejectResourceTypes {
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

extension CloudflareContracts14.Accounts.BrowserRendering.Snapshot.Request.Create {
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

extension CloudflareContracts14.Accounts.BrowserRendering.Snapshot.Request.Create {
    public enum Formats: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case content
        case screenshot
        case markdown
        case accessibilityTree
        case pdf
        case links
        case scrape
        case json
        case other(String)
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Snapshot.Request.Create {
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

extension CloudflareContracts14.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BrowserRendering: BrowserRendering.Interface, Sendable {
        public protocol Interface {
            var accessibilityTree: CloudflareContracts14.Accounts.BrowserRendering.AccessibilityTree { get }
            var batch: CloudflareContracts14.Accounts.BrowserRendering.Batch { get }
            var content: CloudflareContracts14.Accounts.BrowserRendering.Content { get }
            var crawl: CloudflareContracts14.Accounts.BrowserRendering.Crawl { get }
            var devtools: CloudflareContracts14.Accounts.BrowserRendering.Devtools { get }
            var json: CloudflareContracts14.Accounts.BrowserRendering.Json { get }
            var links: CloudflareContracts14.Accounts.BrowserRendering.Links { get }
            var markdown: CloudflareContracts14.Accounts.BrowserRendering.Markdown { get }
            var pdf: CloudflareContracts14.Accounts.BrowserRendering.Pdf { get }
            var recording: CloudflareContracts14.Accounts.BrowserRendering.Recording { get }
            var scrape: CloudflareContracts14.Accounts.BrowserRendering.Scrape { get }
            var screenshot: CloudflareContracts14.Accounts.BrowserRendering.Screenshot { get }
            var script: CloudflareContracts14.Accounts.BrowserRendering.Script { get }
            var snapshot: CloudflareContracts14.Accounts.BrowserRendering.Snapshot { get }
        }
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering: HTTP.Interface {}
