public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_2
public import Cloudflare_Types_4
public import Cloudflare_Types_5
public import Cloudflare_Types_6
public import Cloudflare_Types_8
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3986
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3986
public import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3986
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CloudflareContracts15.Accounts.BrowserRun {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Script: Script.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ query: CloudflareContracts15.Accounts.BrowserRun.Script.Request.CreateQuery,
                _ request: CloudflareContracts15.Accounts.BrowserRun.Script.Request.Create
            ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts15.Accounts.BrowserRun.Script.Reply.CreateHeaders, Cloudflare.BrapiPostScriptBrowserRenderingDeprecatedReply>
            func update(
                accountId: String,
                sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts15.Accounts.BrowserRun.Script.Request.Update
            ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts15.Accounts.BrowserRun.Script.Reply.UpdateHeaders, Cloudflare.BrapiPostScriptBrowserRenderingDeprecatedReply>
        }
    }
}

extension CloudflareContracts15.Accounts.BrowserRun.Script: HTTP.Interface {}

extension CloudflareContracts15.Accounts.BrowserRun.Script.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "browser-run/script"
        HTTP.Query.form(CloudflareContracts15.Accounts.BrowserRun.Script.Request.CreateQuery.self)
        HTTP.Body.json(CloudflareContracts15.Accounts.BrowserRun.Script.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, CloudflareContracts15.Accounts.BrowserRun.Script.Reply.CreateHeaders>,
                HTTP.Reply.JSON<Cloudflare.BrapiPostScriptBrowserRenderingDeprecatedReply.Codec>
            >,
            Cloudflare.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(CloudflareContracts15.Accounts.BrowserRun.Script.Reply.CreateHeaders.self),
                HTTP.Reply.JSON(Cloudflare.BrapiPostScriptBrowserRenderingDeprecatedReply.coder)
            ),
            or: Cloudflare.Failure.Refusal(withinSuccess: true)
        )
    }
}

extension CloudflareContracts15.Accounts.BrowserRun.Script.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "browser-run/script"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(CloudflareContracts15.Accounts.BrowserRun.Script.Request.Update.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, CloudflareContracts15.Accounts.BrowserRun.Script.Reply.UpdateHeaders>,
                HTTP.Reply.JSON<Cloudflare.BrapiPostScriptBrowserRenderingDeprecatedReply.Codec>
            >,
            Cloudflare.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(CloudflareContracts15.Accounts.BrowserRun.Script.Reply.UpdateHeaders.self),
                HTTP.Reply.JSON(Cloudflare.BrapiPostScriptBrowserRenderingDeprecatedReply.coder)
            ),
            or: Cloudflare.Failure.Refusal(withinSuccess: true)
        )
    }
}

extension CloudflareContracts15.Accounts.BrowserRun.Script {
    public enum Request {}
}

extension CloudflareContracts15.Accounts.BrowserRun.Script.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var keepAlive: Int64?
        public var lab: Bool?
        public var recording: Bool?
        public var browser: String?

        public init(keepAlive: Int64? = nil, lab: Bool? = nil, recording: Bool? = nil, browser: String? = nil) {
            self.keepAlive = keepAlive
            self.lab = lab
            self.recording = recording
            self.browser = browser
        }
    }
}

extension CloudflareContracts15.Accounts.BrowserRun.Script.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var library: CloudflareContracts15.Accounts.BrowserRun.Script.Request.Create.Library?
        public var timeout: Int64?

        public init(code: String, library: CloudflareContracts15.Accounts.BrowserRun.Script.Request.Create.Library? = nil, timeout: Int64? = nil) {
            self.code = code
            self.library = library
            self.timeout = timeout
        }
    }
}

extension CloudflareContracts15.Accounts.BrowserRun.Script.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var library: CloudflareContracts15.Accounts.BrowserRun.Script.Request.Update.Library?
        @Named("targetId")
        public var targetId: String?
        public var timeout: Int64?

        public init(code: String, library: CloudflareContracts15.Accounts.BrowserRun.Script.Request.Update.Library? = nil, targetId: String? = nil, timeout: Int64? = nil) {
            self.code = code
            self.library = library
            self.targetId = targetId
            self.timeout = timeout
        }
    }
}

extension CloudflareContracts15.Accounts.BrowserRun.Script {
    public enum Reply {}
}

extension CloudflareContracts15.Accounts.BrowserRun.Script.Reply {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var cfBrowserScriptLibrary: String
        public var cfBrowserSessionId: String?
        public var cfBrowserTargetId: String?

        public init(cfBrowserScriptLibrary: String, cfBrowserSessionId: String? = nil, cfBrowserTargetId: String? = nil) {
            self.cfBrowserScriptLibrary = cfBrowserScriptLibrary
            self.cfBrowserSessionId = cfBrowserSessionId
            self.cfBrowserTargetId = cfBrowserTargetId
        }
    }
}

extension CloudflareContracts15.Accounts.BrowserRun.Script.Reply {
    public struct UpdateHeaders: Hashable, HTTP.Header.Record {
        public var cfBrowserScriptLibrary: String

        public init(cfBrowserScriptLibrary: String) {
            self.cfBrowserScriptLibrary = cfBrowserScriptLibrary
        }
    }
}

extension CloudflareContracts15.Accounts.BrowserRun.Script.Request.Create.Library {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "playwright": .playwright
            case "puppeteer": .puppeteer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .playwright: "playwright"
        case .puppeteer: "puppeteer"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts15.Accounts.BrowserRun.Script.Request.Create {
    public enum Library: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case playwright
        case puppeteer
        case other(String)
    }
}

extension CloudflareContracts15.Accounts.BrowserRun.Script.Reply.CreateHeaders {
    public static var names: [String] { ["cf-browser-script-library", "cf-browser-session-id", "cf-browser-target-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(cfBrowserScriptLibrary: values.cfBrowserScriptLibrary, cfBrowserSessionId: values.cfBrowserSessionId, cfBrowserTargetId: values.cfBrowserTargetId)
    }

    public var values: Values { .init(cfBrowserScriptLibrary: cfBrowserScriptLibrary, cfBrowserSessionId: cfBrowserSessionId, cfBrowserTargetId: cfBrowserTargetId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts15.Accounts.BrowserRun.Script.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("cf-browser-script-library")
        public var cfBrowserScriptLibrary: String
        @Named("cf-browser-session-id")
        public var cfBrowserSessionId: String?
        @Named("cf-browser-target-id")
        public var cfBrowserTargetId: String?

        public init(cfBrowserScriptLibrary: String, cfBrowserSessionId: String? = nil, cfBrowserTargetId: String? = nil) {
            self.cfBrowserScriptLibrary = cfBrowserScriptLibrary
            self.cfBrowserSessionId = cfBrowserSessionId
            self.cfBrowserTargetId = cfBrowserTargetId
        }
    }
}

extension CloudflareContracts15.Accounts.BrowserRun.Script.Request.Update.Library {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "playwright": .playwright
            case "puppeteer": .puppeteer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .playwright: "playwright"
        case .puppeteer: "puppeteer"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts15.Accounts.BrowserRun.Script.Request.Update {
    public enum Library: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case playwright
        case puppeteer
        case other(String)
    }
}

extension CloudflareContracts15.Accounts.BrowserRun.Script.Reply.UpdateHeaders {
    public static var names: [String] { ["cf-browser-script-library"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(cfBrowserScriptLibrary: values.cfBrowserScriptLibrary)
    }

    public var values: Values { .init(cfBrowserScriptLibrary: cfBrowserScriptLibrary) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts15.Accounts.BrowserRun.Script.Reply.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("cf-browser-script-library")
        public var cfBrowserScriptLibrary: String

        public init(cfBrowserScriptLibrary: String) {
            self.cfBrowserScriptLibrary = cfBrowserScriptLibrary
        }
    }
}

extension CloudflareContracts15.Accounts.BrowserRun {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Snapshot: Snapshot.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ query: CloudflareContracts15.Accounts.BrowserRun.Snapshot.Request.CreateQuery,
                _ request: CloudflareContracts15.Accounts.BrowserRun.Snapshot.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.BrapiPostSnapshotBrowserRenderingDeprecatedReply
        }
    }
}

extension CloudflareContracts15.Accounts.BrowserRun.Snapshot: HTTP.Interface {}

extension CloudflareContracts15.Accounts.BrowserRun.Snapshot.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "browser-run/snapshot"
        HTTP.Query.form(CloudflareContracts15.Accounts.BrowserRun.Snapshot.Request.CreateQuery.self)
        HTTP.Body.json(CloudflareContracts15.Accounts.BrowserRun.Snapshot.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.BrapiPostSnapshotBrowserRenderingDeprecatedReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.BrapiPostSnapshotBrowserRenderingDeprecatedReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts15.Accounts.BrowserRun.Snapshot {
    public enum Request {}
}

extension CloudflareContracts15.Accounts.BrowserRun.Snapshot.Request {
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

extension CloudflareContracts15.Accounts.BrowserRun.Snapshot.Request {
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
        public var allowResourceTypes: [CloudflareContracts15.Accounts.BrowserRun.Snapshot.Request.Create.AllowResourceTypes]?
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
        public var formats: [CloudflareContracts15.Accounts.BrowserRun.Snapshot.Request.Create.Formats]?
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
        public var rejectResourceTypes: [CloudflareContracts15.Accounts.BrowserRun.Snapshot.Request.Create.RejectResourceTypes]?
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
            allowResourceTypes: [CloudflareContracts15.Accounts.BrowserRun.Snapshot.Request.Create.AllowResourceTypes]? = nil,
            authenticate: Cloudflare.Authenticate? = nil,
            bestAttempt: Bool? = nil,
            cookies: [Cloudflare.Cookies]? = nil,
            customAi: [Cloudflare.CustomAi]? = nil,
            elements: [Cloudflare.Elements4]? = nil,
            emulateMediaType: String? = nil,
            excludeExternalLinks: Bool? = nil,
            formats: [CloudflareContracts15.Accounts.BrowserRun.Snapshot.Request.Create.Formats]? = nil,
            gotoOptions: Cloudflare.GotoOptions? = nil,
            html: String? = nil,
            interestingOnly: Bool? = nil,
            pdfOptions: Cloudflare.PdfOptions2? = nil,
            prompt: String? = nil,
            rejectRequestPattern: [String]? = nil,
            rejectResourceTypes: [CloudflareContracts15.Accounts.BrowserRun.Snapshot.Request.Create.RejectResourceTypes]? = nil,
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

extension CloudflareContracts15.Accounts.BrowserRun.Snapshot.Request.Create.AllowResourceTypes {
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

extension CloudflareContracts15.Accounts.BrowserRun.Snapshot.Request.Create.Formats {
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

extension CloudflareContracts15.Accounts.BrowserRun.Snapshot.Request.Create.RejectResourceTypes {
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

extension CloudflareContracts15.Accounts.BrowserRun.Snapshot.Request.Create {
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

extension CloudflareContracts15.Accounts.BrowserRun.Snapshot.Request.Create {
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

extension CloudflareContracts15.Accounts.BrowserRun.Snapshot.Request.Create {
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
