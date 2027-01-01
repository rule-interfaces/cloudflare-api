public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_5
public import Cloudflare_Types_6
public import Cloudflare_Types_7
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3986
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
public import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
public import HTTP_Router_Reply
public import IETF_RFC_3986
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3986
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CloudflareContracts14.Accounts.BrowserIsolation {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Watermarks: Watermarks.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts14.Accounts.BrowserIsolation.Watermarks.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.ListWatermarksDeprecatedReply
            func create(
                accountId: String,
                _ request: CloudflareContracts14.Accounts.BrowserIsolation.Watermarks.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.CreateWatermarkDeprecatedReply
            func get(
                accountId: String,
                watermarkId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: CloudflareContracts14.Accounts.BrowserIsolation.Watermarks.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.CreateWatermarkDeprecatedReply
            func replace(
                accountId: String,
                watermarkId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts14.Accounts.BrowserIsolation.Watermarks.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.CreateWatermarkDeprecatedReply
            func delete(accountId: String, watermarkId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.DeleteWatermarkDeprecatedReply
        }
    }
}

extension CloudflareContracts14.Accounts.BrowserIsolation.Watermarks: HTTP.Interface {}

extension CloudflareContracts14.Accounts.BrowserIsolation.Watermarks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "browser-isolation/watermarks"
        HTTP.Query.form(CloudflareContracts14.Accounts.BrowserIsolation.Watermarks.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ListWatermarksDeprecatedReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ListWatermarksDeprecatedReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts14.Accounts.BrowserIsolation.Watermarks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "browser-isolation/watermarks"
        HTTP.Body.multipart(CloudflareContracts14.Accounts.BrowserIsolation.Watermarks.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CreateWatermarkDeprecatedReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CreateWatermarkDeprecatedReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts14.Accounts.BrowserIsolation.Watermarks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "browser-isolation/watermarks"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(CloudflareContracts14.Accounts.BrowserIsolation.Watermarks.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CreateWatermarkDeprecatedReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CreateWatermarkDeprecatedReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts14.Accounts.BrowserIsolation.Watermarks.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "browser-isolation/watermarks"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.multipart(CloudflareContracts14.Accounts.BrowserIsolation.Watermarks.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CreateWatermarkDeprecatedReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CreateWatermarkDeprecatedReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts14.Accounts.BrowserIsolation.Watermarks.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "browser-isolation/watermarks"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DeleteWatermarkDeprecatedReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DeleteWatermarkDeprecatedReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts14.Accounts.BrowserIsolation.Watermarks {
    public enum Request {}
}

extension CloudflareContracts14.Accounts.BrowserIsolation.Watermarks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var includeLogo: CloudflareContracts14.Accounts.BrowserIsolation.Watermarks.Request.ListQuery.IncludeLogo?

        public init(includeLogo: CloudflareContracts14.Accounts.BrowserIsolation.Watermarks.Request.ListQuery.IncludeLogo? = nil) {
            self.includeLogo = includeLogo
        }
    }
}

extension CloudflareContracts14.Accounts.BrowserIsolation.Watermarks.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var metadata: Cloudflare.Encoded<CloudflareContracts14.Accounts.BrowserIsolation.Watermarks.Request.Create.Values.Metadata>
        public var logo: HTTP.Body.Multipart.File?

        public init(metadata: Cloudflare.Encoded<CloudflareContracts14.Accounts.BrowserIsolation.Watermarks.Request.Create.Values.Metadata>, logo: HTTP.Body.Multipart.File? = nil) {
            self.metadata = metadata
            self.logo = logo
        }
    }
}

extension CloudflareContracts14.Accounts.BrowserIsolation.Watermarks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var includeLogo: CloudflareContracts14.Accounts.BrowserIsolation.Watermarks.Request.GetQuery.IncludeLogo?

        public init(includeLogo: CloudflareContracts14.Accounts.BrowserIsolation.Watermarks.Request.GetQuery.IncludeLogo? = nil) {
            self.includeLogo = includeLogo
        }
    }
}

extension CloudflareContracts14.Accounts.BrowserIsolation.Watermarks.Request {
    public struct Replace: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var metadata: Cloudflare.Encoded<CloudflareContracts14.Accounts.BrowserIsolation.Watermarks.Request.Replace.Values.Metadata>
        public var logo: HTTP.Body.Multipart.File?

        public init(metadata: Cloudflare.Encoded<CloudflareContracts14.Accounts.BrowserIsolation.Watermarks.Request.Replace.Values.Metadata>, logo: HTTP.Body.Multipart.File? = nil) {
            self.metadata = metadata
            self.logo = logo
        }
    }
}

extension CloudflareContracts14.Accounts.BrowserIsolation.Watermarks.Request.ListQuery.IncludeLogo {
    public var description: String { rawValue }
}

extension CloudflareContracts14.Accounts.BrowserIsolation.Watermarks.Request.ListQuery {
    public enum IncludeLogo: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension CloudflareContracts14.Accounts.BrowserIsolation.Watermarks.Request.Create.Values {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var opacity: Int64
        public var rotation: Int64
        public var text: String?

        public init(name: String, opacity: Int64, rotation: Int64, text: String? = nil) {
            self.name = name
            self.opacity = opacity
            self.rotation = rotation
            self.text = text
        }
    }
}

extension CloudflareContracts14.Accounts.BrowserIsolation.Watermarks.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(metadata: values.metadata, logo: files["logo"]?.first)
    }

    public var values: Values { .init(metadata: metadata) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["logo"] = logo.map { [$0] }
        return parts
    }

    public static var contentTypes: [String: String] { ["metadata": "application/json"] }
}

extension CloudflareContracts14.Accounts.BrowserIsolation.Watermarks.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var metadata: Cloudflare.Encoded<CloudflareContracts14.Accounts.BrowserIsolation.Watermarks.Request.Create.Values.Metadata>

        public init(metadata: Cloudflare.Encoded<CloudflareContracts14.Accounts.BrowserIsolation.Watermarks.Request.Create.Values.Metadata>) {
            self.metadata = metadata
        }
    }
}

extension CloudflareContracts14.Accounts.BrowserIsolation.Watermarks.Request.GetQuery.IncludeLogo {
    public var description: String { rawValue }
}

extension CloudflareContracts14.Accounts.BrowserIsolation.Watermarks.Request.GetQuery {
    public enum IncludeLogo: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension CloudflareContracts14.Accounts.BrowserIsolation.Watermarks.Request.Replace.Values {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var opacity: Int64
        public var rotation: Int64
        public var text: String?

        public init(name: String, opacity: Int64, rotation: Int64, text: String? = nil) {
            self.name = name
            self.opacity = opacity
            self.rotation = rotation
            self.text = text
        }
    }
}

extension CloudflareContracts14.Accounts.BrowserIsolation.Watermarks.Request.Replace {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(metadata: values.metadata, logo: files["logo"]?.first)
    }

    public var values: Values { .init(metadata: metadata) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["logo"] = logo.map { [$0] }
        return parts
    }

    public static var contentTypes: [String: String] { ["metadata": "application/json"] }
}

extension CloudflareContracts14.Accounts.BrowserIsolation.Watermarks.Request.Replace {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var metadata: Cloudflare.Encoded<CloudflareContracts14.Accounts.BrowserIsolation.Watermarks.Request.Replace.Values.Metadata>

        public init(metadata: Cloudflare.Encoded<CloudflareContracts14.Accounts.BrowserIsolation.Watermarks.Request.Replace.Values.Metadata>) {
            self.metadata = metadata
        }
    }
}

extension CloudflareContracts14.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BrowserIsolation: BrowserIsolation.Interface, Sendable {
        public protocol Interface {
            var watermarks: CloudflareContracts14.Accounts.BrowserIsolation.Watermarks { get }
        }
    }
}

extension CloudflareContracts14.Accounts.BrowserIsolation: HTTP.Interface {}

extension CloudflareContracts14.Accounts.BrowserRendering {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AccessibilityTree: AccessibilityTree.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ query: CloudflareContracts14.Accounts.BrowserRendering.AccessibilityTree.Request.CreateQuery,
                _ request: CloudflareContracts14.Accounts.BrowserRendering.AccessibilityTree.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.BrapiPostAccessibilityTreeBrowserRenderingDeprecatedReply
        }
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.AccessibilityTree: HTTP.Interface {}

extension CloudflareContracts14.Accounts.BrowserRendering.AccessibilityTree.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "browser-rendering/accessibilityTree"
        HTTP.Query.form(CloudflareContracts14.Accounts.BrowserRendering.AccessibilityTree.Request.CreateQuery.self)
        HTTP.Body.json(CloudflareContracts14.Accounts.BrowserRendering.AccessibilityTree.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.BrapiPostAccessibilityTreeBrowserRenderingDeprecatedReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.BrapiPostAccessibilityTreeBrowserRenderingDeprecatedReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.AccessibilityTree {
    public enum Request {}
}

extension CloudflareContracts14.Accounts.BrowserRendering.AccessibilityTree.Request {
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

extension CloudflareContracts14.Accounts.BrowserRendering.AccessibilityTree.Request {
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
        public var allowResourceTypes: [CloudflareContracts14.Accounts.BrowserRendering.AccessibilityTree.Request.Create.AllowResourceTypes]?
        public var authenticate: Cloudflare.Authenticate?
        @Named("bestAttempt")
        public var bestAttempt: Bool?
        public var cookies: [Cloudflare.Cookies]?
        @Named("emulateMediaType")
        public var emulateMediaType: String?
        @Named("gotoOptions")
        public var gotoOptions: Cloudflare.GotoOptions?
        public var html: String?
        @Named("interestingOnly")
        public var interestingOnly: Bool?
        @Named("rejectRequestPattern")
        public var rejectRequestPattern: [String]?
        @Named("rejectResourceTypes")
        public var rejectResourceTypes: [CloudflareContracts14.Accounts.BrowserRendering.AccessibilityTree.Request.Create.RejectResourceTypes]?
        public var root: String?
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
            allowResourceTypes: [CloudflareContracts14.Accounts.BrowserRendering.AccessibilityTree.Request.Create.AllowResourceTypes]? = nil,
            authenticate: Cloudflare.Authenticate? = nil,
            bestAttempt: Bool? = nil,
            cookies: [Cloudflare.Cookies]? = nil,
            emulateMediaType: String? = nil,
            gotoOptions: Cloudflare.GotoOptions? = nil,
            html: String? = nil,
            interestingOnly: Bool? = nil,
            rejectRequestPattern: [String]? = nil,
            rejectResourceTypes: [CloudflareContracts14.Accounts.BrowserRendering.AccessibilityTree.Request.Create.RejectResourceTypes]? = nil,
            root: String? = nil,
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
            self.interestingOnly = interestingOnly
            self.rejectRequestPattern = rejectRequestPattern
            self.rejectResourceTypes = rejectResourceTypes
            self.root = root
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

extension CloudflareContracts14.Accounts.BrowserRendering.AccessibilityTree.Request.Create.AllowResourceTypes {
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

extension CloudflareContracts14.Accounts.BrowserRendering.AccessibilityTree.Request.Create.RejectResourceTypes {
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

extension CloudflareContracts14.Accounts.BrowserRendering.AccessibilityTree.Request.Create {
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

extension CloudflareContracts14.Accounts.BrowserRendering.AccessibilityTree.Request.Create {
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
