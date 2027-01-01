public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_5
public import Cloudflare_Types_6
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

extension CloudflareContracts15.Accounts.BrowserRun {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Scrape: Scrape.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ query: CloudflareContracts15.Accounts.BrowserRun.Scrape.Request.CreateQuery,
                _ request: CloudflareContracts15.Accounts.BrowserRun.Scrape.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.BrapiPostScrapeBrowserRenderingDeprecatedReply
        }
    }
}

extension CloudflareContracts15.Accounts.BrowserRun.Scrape: HTTP.Interface {}

extension CloudflareContracts15.Accounts.BrowserRun.Scrape.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "browser-run/scrape"
        HTTP.Query.form(CloudflareContracts15.Accounts.BrowserRun.Scrape.Request.CreateQuery.self)
        HTTP.Body.json(CloudflareContracts15.Accounts.BrowserRun.Scrape.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.BrapiPostScrapeBrowserRenderingDeprecatedReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.BrapiPostScrapeBrowserRenderingDeprecatedReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts15.Accounts.BrowserRun.Scrape {
    public enum Request {}
}

extension CloudflareContracts15.Accounts.BrowserRun.Scrape.Request {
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

extension CloudflareContracts15.Accounts.BrowserRun.Scrape.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var elements: [Cloudflare.Elements4]
        @Named("actionTimeout")
        public var actionTimeout: Int64?
        @Named("addScriptTag")
        public var addScriptTag: [Cloudflare.AddScriptTag]?
        @Named("addStyleTag")
        public var addStyleTag: [Cloudflare.AddStyleTag]?
        @Named("allowRequestPattern")
        public var allowRequestPattern: [String]?
        @Named("allowResourceTypes")
        public var allowResourceTypes: [CloudflareContracts15.Accounts.BrowserRun.Scrape.Request.Create.AllowResourceTypes]?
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
        public var rejectResourceTypes: [CloudflareContracts15.Accounts.BrowserRun.Scrape.Request.Create.RejectResourceTypes]?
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
            elements: [Cloudflare.Elements4],
            actionTimeout: Int64? = nil,
            addScriptTag: [Cloudflare.AddScriptTag]? = nil,
            addStyleTag: [Cloudflare.AddStyleTag]? = nil,
            allowRequestPattern: [String]? = nil,
            allowResourceTypes: [CloudflareContracts15.Accounts.BrowserRun.Scrape.Request.Create.AllowResourceTypes]? = nil,
            authenticate: Cloudflare.Authenticate? = nil,
            bestAttempt: Bool? = nil,
            cookies: [Cloudflare.Cookies]? = nil,
            emulateMediaType: String? = nil,
            gotoOptions: Cloudflare.GotoOptions? = nil,
            html: String? = nil,
            rejectRequestPattern: [String]? = nil,
            rejectResourceTypes: [CloudflareContracts15.Accounts.BrowserRun.Scrape.Request.Create.RejectResourceTypes]? = nil,
            setExtraHttpHeaders: [String: String]? = nil,
            setJavaScriptEnabled: Bool? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            userAgent: String? = nil,
            viewport: Cloudflare.Viewport? = nil,
            waitForSelector: Cloudflare.WaitForSelector? = nil,
            waitForTimeout: Int64? = nil
        ) {
            self.elements = elements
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

extension CloudflareContracts15.Accounts.BrowserRun.Scrape.Request.Create.AllowResourceTypes {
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

extension CloudflareContracts15.Accounts.BrowserRun.Scrape.Request.Create.RejectResourceTypes {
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

extension CloudflareContracts15.Accounts.BrowserRun.Scrape.Request.Create {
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

extension CloudflareContracts15.Accounts.BrowserRun.Scrape.Request.Create {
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

extension CloudflareContracts15.Accounts.BrowserRun {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Screenshot: Screenshot.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ query: CloudflareContracts15.Accounts.BrowserRun.Screenshot.Request.CreateQuery,
                _ request: CloudflareContracts15.Accounts.BrowserRun.Screenshot.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.BrapiPostAccessibilityTreeBrowserRenderingDeprecatedReply2
        }
    }
}

extension CloudflareContracts15.Accounts.BrowserRun.Screenshot: HTTP.Interface {}

extension CloudflareContracts15.Accounts.BrowserRun.Screenshot.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "browser-run/screenshot"
        HTTP.Query.form(CloudflareContracts15.Accounts.BrowserRun.Screenshot.Request.CreateQuery.self)
        HTTP.Body.json(CloudflareContracts15.Accounts.BrowserRun.Screenshot.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.BrapiPostAccessibilityTreeBrowserRenderingDeprecatedReply2.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.BrapiPostAccessibilityTreeBrowserRenderingDeprecatedReply2.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts15.Accounts.BrowserRun.Screenshot {
    public enum Request {}
}

extension CloudflareContracts15.Accounts.BrowserRun.Screenshot.Request {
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

extension CloudflareContracts15.Accounts.BrowserRun.Screenshot.Request {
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
        public var allowResourceTypes: [CloudflareContracts15.Accounts.BrowserRun.Screenshot.Request.Create.AllowResourceTypes]?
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
        public var rejectResourceTypes: [CloudflareContracts15.Accounts.BrowserRun.Screenshot.Request.Create.RejectResourceTypes]?
        @Named("screenshotOptions")
        public var screenshotOptions: Cloudflare.ScreenshotOptions2?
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
        @Named("waitForSelector")
        public var waitForSelector: Cloudflare.WaitForSelector?
        @Named("waitForTimeout")
        public var waitForTimeout: Int64?

        public init(
            actionTimeout: Int64? = nil,
            addScriptTag: [Cloudflare.AddScriptTag]? = nil,
            addStyleTag: [Cloudflare.AddStyleTag]? = nil,
            allowRequestPattern: [String]? = nil,
            allowResourceTypes: [CloudflareContracts15.Accounts.BrowserRun.Screenshot.Request.Create.AllowResourceTypes]? = nil,
            authenticate: Cloudflare.Authenticate? = nil,
            bestAttempt: Bool? = nil,
            cookies: [Cloudflare.Cookies]? = nil,
            emulateMediaType: String? = nil,
            gotoOptions: Cloudflare.GotoOptions? = nil,
            html: String? = nil,
            rejectRequestPattern: [String]? = nil,
            rejectResourceTypes: [CloudflareContracts15.Accounts.BrowserRun.Screenshot.Request.Create.RejectResourceTypes]? = nil,
            screenshotOptions: Cloudflare.ScreenshotOptions2? = nil,
            scrollPage: Bool? = nil,
            selector: String? = nil,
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
            self.screenshotOptions = screenshotOptions
            self.scrollPage = scrollPage
            self.selector = selector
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

extension CloudflareContracts15.Accounts.BrowserRun.Screenshot.Request.Create.AllowResourceTypes {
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

extension CloudflareContracts15.Accounts.BrowserRun.Screenshot.Request.Create.RejectResourceTypes {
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

extension CloudflareContracts15.Accounts.BrowserRun.Screenshot.Request.Create {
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

extension CloudflareContracts15.Accounts.BrowserRun.Screenshot.Request.Create {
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
