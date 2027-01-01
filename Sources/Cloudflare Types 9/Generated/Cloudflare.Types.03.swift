public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_5
import Coder_Macros
public import JSON
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Urls: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var id: String?
        @Named("maxAge")
        public var maxAge: Int64?
        public var options: Cloudflare.Urls.Options?

        @inline(never)
        public init(url: String, id: String? = nil, maxAge: Int64? = nil, options: Cloudflare.Urls.Options? = nil) {
            self.url = url
            self.id = id
            self.maxAge = maxAge
            self.options = options
        }
    }
}

extension Cloudflare.Urls.Options.AllowResourceTypes {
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

extension Cloudflare.Urls.Options.Authenticate: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "password": "hidden",
                "username": username as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare.Urls.Options.GotoOptions.WaitUntil.List {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("load")].contains(json) { return .load(try String.coder.parse(json: json)) }
                if json.isString && [.string("domcontentloaded")].contains(json) { return .domcontentloaded(try String.coder.parse(json: json)) }
                if json.isString && [.string("networkidle0")].contains(json) { return .networkidle0(try String.coder.parse(json: json)) }
                if json.isString && [.string("networkidle2")].contains(json) { return .networkidle2(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .load(let value): try String.coder.json(value)
                case .domcontentloaded(let value): try String.coder.json(value)
                case .networkidle0(let value): try String.coder.json(value)
                case .networkidle2(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.Urls.Options.GotoOptions.WaitUntil {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("load")].contains(json) { return .load(try String.coder.parse(json: json)) }
                if json.isString && [.string("domcontentloaded")].contains(json) { return .domcontentloaded(try String.coder.parse(json: json)) }
                if json.isString && [.string("networkidle0")].contains(json) { return .networkidle0(try String.coder.parse(json: json)) }
                if json.isString && [.string("networkidle2")].contains(json) { return .networkidle2(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Cloudflare.Urls.Options.GotoOptions.WaitUntil.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .load(let value): try String.coder.json(value)
                case .domcontentloaded(let value): try String.coder.json(value)
                case .networkidle0(let value): try String.coder.json(value)
                case .networkidle2(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(Cloudflare.Urls.Options.GotoOptions.WaitUntil.List.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.Urls.Options.GotoOptions.WaitUntil {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case load(String)
        indirect case domcontentloaded(String)
        indirect case networkidle0(String)
        indirect case networkidle2(String)
        case other(JSON)
    }
}

extension Cloudflare.Urls.Options.GotoOptions {
    public enum WaitUntil: Hashable, Sendable, JSON.Coded {
        indirect case load(String)
        indirect case domcontentloaded(String)
        indirect case networkidle0(String)
        indirect case networkidle2(String)
        indirect case list([Cloudflare.Urls.Options.GotoOptions.WaitUntil.List])
        case other(JSON)
    }
}

extension Cloudflare.Urls.Options.PdfOptions.Format {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "letter": .letter
            case "legal": .legal
            case "tabloid": .tabloid
            case "ledger": .ledger
            case "a0": .a0
            case "a1": .a1
            case "a2": .a2
            case "a3": .a3
            case "a4": .a4
            case "a5": .a5
            case "a6": .a6
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .letter: "letter"
        case .legal: "legal"
        case .tabloid: "tabloid"
        case .ledger: "ledger"
        case .a0: "a0"
        case .a1: "a1"
        case .a2: "a2"
        case .a3: "a3"
        case .a4: "a4"
        case .a5: "a5"
        case .a6: "a6"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Urls.Options.PdfOptions.Height {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.Urls.Options.PdfOptions.Width {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.Urls.Options.PdfOptions {
    public enum Format: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case letter
        case legal
        case tabloid
        case ledger
        case a0
        case a1
        case a2
        case a3
        case a4
        case a5
        case a6
        case other(String)
    }
}

extension Cloudflare.Urls.Options.PdfOptions {
    public enum Height: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension Cloudflare.Urls.Options.PdfOptions {
    public enum Width: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension Cloudflare.Urls.Options.RejectResourceTypes {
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

extension Cloudflare.Urls.Options.ScreenshotOptions.TypeValue {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("png")].contains(json) { return .png(try String.coder.parse(json: json)) }
                if json.isString && [.string("jpeg")].contains(json) { return .jpeg(try String.coder.parse(json: json)) }
                if json.isString && [.string("webp")].contains(json) { return .webp(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .png(let value): try String.coder.json(value)
                case .jpeg(let value): try String.coder.json(value)
                case .webp(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.Urls.Options.ScreenshotOptions {
    public enum TypeValue: Hashable, Sendable, JSON.Coded {
        indirect case png(String)
        indirect case jpeg(String)
        indirect case webp(String)
        case other(JSON)
    }
}

extension Cloudflare.Urls.Options {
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

extension Cloudflare.Urls.Options {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Authenticate: Hashable, Sendable, JSON.Coded {
        public var password: String
        public var username: String

        public init(password: String, username: String) {
            self.password = password
            self.username = username
        }
    }
}

extension Cloudflare.Urls.Options {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GotoOptions: Hashable, Sendable, JSON.Coded {
        public var referer: String?
        @Named("referrerPolicy")
        public var referrerPolicy: String?
        public var timeout: Int64?
        @Named("waitUntil")
        public var waitUntil: Cloudflare.Urls.Options.GotoOptions.WaitUntil?

        public init(referer: String? = nil, referrerPolicy: String? = nil, timeout: Int64? = nil, waitUntil: Cloudflare.Urls.Options.GotoOptions.WaitUntil? = nil) {
            self.referer = referer
            self.referrerPolicy = referrerPolicy
            self.timeout = timeout
            self.waitUntil = waitUntil
        }
    }
}

extension Cloudflare.Urls.Options {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JsonOptions: Hashable, Sendable, JSON.Coded {
        public var customAi: [Cloudflare.CustomAi]?
        public var prompt: String?
        public var responseFormat: Cloudflare.ResponseFormat2?

        public init(customAi: [Cloudflare.CustomAi]? = nil, prompt: String? = nil, responseFormat: Cloudflare.ResponseFormat2? = nil) {
            self.customAi = customAi
            self.prompt = prompt
            self.responseFormat = responseFormat
        }
    }
}

extension Cloudflare.Urls.Options {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PdfOptions: Hashable, Sendable, JSON.Coded {
        @Named("displayHeaderFooter")
        public var displayHeaderFooter: Bool?
        @Named("footerTemplate")
        public var footerTemplate: String?
        public var format: Cloudflare.Urls.Options.PdfOptions.Format?
        @Named("headerTemplate")
        public var headerTemplate: String?
        public var height: Cloudflare.Urls.Options.PdfOptions.Height?
        public var landscape: Bool?
        public var margin: Cloudflare.Margin?
        @Named("omitBackground")
        public var omitBackground: Bool?
        public var outline: Bool?
        @Named("pageRanges")
        public var pageRanges: String?
        @Named("preferCSSPageSize")
        public var preferCssPageSize: Bool?
        @Named("printBackground")
        public var printBackground: Bool?
        public var scale: Double?
        public var tagged: Bool?
        public var timeout: Int64?
        public var width: Cloudflare.Urls.Options.PdfOptions.Width?

        public init(
            displayHeaderFooter: Bool? = nil,
            footerTemplate: String? = nil,
            format: Cloudflare.Urls.Options.PdfOptions.Format? = nil,
            headerTemplate: String? = nil,
            height: Cloudflare.Urls.Options.PdfOptions.Height? = nil,
            landscape: Bool? = nil,
            margin: Cloudflare.Margin? = nil,
            omitBackground: Bool? = nil,
            outline: Bool? = nil,
            pageRanges: String? = nil,
            preferCssPageSize: Bool? = nil,
            printBackground: Bool? = nil,
            scale: Double? = nil,
            tagged: Bool? = nil,
            timeout: Int64? = nil,
            width: Cloudflare.Urls.Options.PdfOptions.Width? = nil
        ) {
            self.displayHeaderFooter = displayHeaderFooter
            self.footerTemplate = footerTemplate
            self.format = format
            self.headerTemplate = headerTemplate
            self.height = height
            self.landscape = landscape
            self.margin = margin
            self.omitBackground = omitBackground
            self.outline = outline
            self.pageRanges = pageRanges
            self.preferCssPageSize = preferCssPageSize
            self.printBackground = printBackground
            self.scale = scale
            self.tagged = tagged
            self.timeout = timeout
            self.width = width
        }
    }
}

extension Cloudflare.Urls.Options {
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

extension Cloudflare.Urls.Options {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScreenshotOptions: Hashable, Sendable, JSON.Coded {
        @Named("captureBeyondViewport")
        public var captureBeyondViewport: Bool?
        public var clip: Cloudflare.Clip?
        @Named("fromSurface")
        public var fromSurface: Bool?
        @Named("fullPage")
        public var fullPage: Bool?
        @Named("omitBackground")
        public var omitBackground: Bool?
        @Named("optimizeForSpeed")
        public var optimizeForSpeed: Bool?
        public var quality: Double?
        public var type: Cloudflare.Urls.Options.ScreenshotOptions.TypeValue?

        public init(
            captureBeyondViewport: Bool? = nil,
            clip: Cloudflare.Clip? = nil,
            fromSurface: Bool? = nil,
            fullPage: Bool? = nil,
            omitBackground: Bool? = nil,
            optimizeForSpeed: Bool? = nil,
            quality: Double? = nil,
            type: Cloudflare.Urls.Options.ScreenshotOptions.TypeValue? = nil
        ) {
            self.captureBeyondViewport = captureBeyondViewport
            self.clip = clip
            self.fromSurface = fromSurface
            self.fullPage = fullPage
            self.omitBackground = omitBackground
            self.optimizeForSpeed = optimizeForSpeed
            self.quality = quality
            self.type = type
        }
    }
}

extension Cloudflare.Urls.Options {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Viewport: Hashable, Sendable, JSON.Coded {
        public var height: Double
        public var width: Double
        @Named("deviceScaleFactor")
        public var deviceScaleFactor: Double?
        @Named("hasTouch")
        public var hasTouch: Bool?
        @Named("isLandscape")
        public var isLandscape: Bool?
        @Named("isMobile")
        public var isMobile: Bool?

        public init(height: Double, width: Double, deviceScaleFactor: Double? = nil, hasTouch: Bool? = nil, isLandscape: Bool? = nil, isMobile: Bool? = nil) {
            self.height = height
            self.width = width
            self.deviceScaleFactor = deviceScaleFactor
            self.hasTouch = hasTouch
            self.isLandscape = isLandscape
            self.isMobile = isMobile
        }
    }
}

extension Cloudflare.Urls.Options {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WaitForSelector: Hashable, Sendable, JSON.Coded {
        public var selector: String
        public var hidden: Bool?
        public var timeout: Int64?
        public var visible: Bool?

        public init(selector: String, hidden: Bool? = nil, timeout: Int64? = nil, visible: Bool? = nil) {
            self.selector = selector
            self.hidden = hidden
            self.timeout = timeout
            self.visible = visible
        }
    }
}

extension Cloudflare.Urls {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Options: Hashable, Sendable, JSON.Coded {
        @Named("actionTimeout")
        public var actionTimeout: Int64?
        @Named("addScriptTag")
        public var addScriptTag: [Cloudflare.AddScriptTag]?
        @Named("addStyleTag")
        public var addStyleTag: [Cloudflare.AddStyleTag]?
        @Named("allowRequestPattern")
        public var allowRequestPattern: [String]?
        @Named("allowResourceTypes")
        public var allowResourceTypes: [Cloudflare.Urls.Options.AllowResourceTypes]?
        public var authenticate: Cloudflare.Urls.Options.Authenticate?
        @Named("bestAttempt")
        public var bestAttempt: Bool?
        public var cookies: [Cloudflare.Cookies]?
        public var elements: [Cloudflare.Elements3]?
        @Named("emulateMediaType")
        public var emulateMediaType: String?
        @Named("gotoOptions")
        public var gotoOptions: Cloudflare.Urls.Options.GotoOptions?
        @Named("interestingOnly")
        public var interestingOnly: Bool?
        @Named("jsonOptions")
        public var jsonOptions: Cloudflare.Urls.Options.JsonOptions?
        @Named("pdfOptions")
        public var pdfOptions: Cloudflare.Urls.Options.PdfOptions?
        @Named("rejectRequestPattern")
        public var rejectRequestPattern: [String]?
        @Named("rejectResourceTypes")
        public var rejectResourceTypes: [Cloudflare.Urls.Options.RejectResourceTypes]?
        public var root: String?
        @Named("screenshotOptions")
        public var screenshotOptions: Cloudflare.Urls.Options.ScreenshotOptions?
        @Named("scrollPage")
        public var scrollPage: Bool?
        public var selector: String?
        @Named("setExtraHTTPHeaders")
        public var setExtraHttpHeaders: [String: String]?
        @Named("setJavaScriptEnabled")
        public var setJavaScriptEnabled: Bool?
        public var viewport: Cloudflare.Urls.Options.Viewport?
        @Named("waitForSelector")
        public var waitForSelector: Cloudflare.Urls.Options.WaitForSelector?
        @Named("waitForTimeout")
        public var waitForTimeout: Int64?

        @inline(never)
        public init(
            actionTimeout: Int64? = nil,
            addScriptTag: [Cloudflare.AddScriptTag]? = nil,
            addStyleTag: [Cloudflare.AddStyleTag]? = nil,
            allowRequestPattern: [String]? = nil,
            allowResourceTypes: [Cloudflare.Urls.Options.AllowResourceTypes]? = nil,
            authenticate: Cloudflare.Urls.Options.Authenticate? = nil,
            bestAttempt: Bool? = nil,
            cookies: [Cloudflare.Cookies]? = nil,
            elements: [Cloudflare.Elements3]? = nil,
            emulateMediaType: String? = nil,
            gotoOptions: Cloudflare.Urls.Options.GotoOptions? = nil,
            interestingOnly: Bool? = nil,
            jsonOptions: Cloudflare.Urls.Options.JsonOptions? = nil,
            pdfOptions: Cloudflare.Urls.Options.PdfOptions? = nil,
            rejectRequestPattern: [String]? = nil,
            rejectResourceTypes: [Cloudflare.Urls.Options.RejectResourceTypes]? = nil,
            root: String? = nil,
            screenshotOptions: Cloudflare.Urls.Options.ScreenshotOptions? = nil,
            scrollPage: Bool? = nil,
            selector: String? = nil,
            setExtraHttpHeaders: [String: String]? = nil,
            setJavaScriptEnabled: Bool? = nil,
            viewport: Cloudflare.Urls.Options.Viewport? = nil,
            waitForSelector: Cloudflare.Urls.Options.WaitForSelector? = nil,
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
            self.elements = elements
            self.emulateMediaType = emulateMediaType
            self.gotoOptions = gotoOptions
            self.interestingOnly = interestingOnly
            self.jsonOptions = jsonOptions
            self.pdfOptions = pdfOptions
            self.rejectRequestPattern = rejectRequestPattern
            self.rejectResourceTypes = rejectResourceTypes
            self.root = root
            self.screenshotOptions = screenshotOptions
            self.scrollPage = scrollPage
            self.selector = selector
            self.setExtraHttpHeaders = setExtraHttpHeaders
            self.setJavaScriptEnabled = setJavaScriptEnabled
            self.viewport = viewport
            self.waitForSelector = waitForSelector
            self.waitForTimeout = waitForTimeout
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TunnelIngressRule: Hashable, Sendable, JSON.Coded {
        public var hostname: String
        public var service: String
        @Named("originRequest")
        public var originRequest: Cloudflare.TunnelOriginRequest?
        public var path: String?

        public init(hostname: String, service: String, originRequest: Cloudflare.TunnelOriginRequest? = nil, path: String? = nil) {
            self.hostname = hostname
            self.service = service
            self.originRequest = originRequest
            self.path = path
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZeroTrustGatewayApplicationsReviewStatusResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: Cloudflare.ZeroTrustGatewayApplicationsReviewStatusResponse.Success
        public var result: Cloudflare.ZeroTrustGatewayApplicationsReviewStatusResponseContent?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.ZeroTrustGatewayApplicationsReviewStatusResponseContent? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: Cloudflare.ZeroTrustGatewayApplicationsReviewStatusResponse.Success,
            result: Cloudflare.ZeroTrustGatewayApplicationsReviewStatusResponseContent?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.ZeroTrustGatewayApplicationsReviewStatusResponse.Success {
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

extension Cloudflare.ZeroTrustGatewayApplicationsReviewStatusResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZeroTrustGatewaySingleResponse6: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: Cloudflare.ZeroTrustGatewaySingleResponse6.Success
        public var result: Cloudflare.ZeroTrustGatewaySettings?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.ZeroTrustGatewaySettings? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: Cloudflare.ZeroTrustGatewaySingleResponse6.Success,
            result: Cloudflare.ZeroTrustGatewaySettings?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.ZeroTrustGatewaySingleResponse6.Success {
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

extension Cloudflare.ZeroTrustGatewaySingleResponse6 {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZeroTrustGatewayResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: Cloudflare.ZeroTrustGatewayResponseCollection.Success
        public var resultInfo: Cloudflare.ZeroTrustGatewayResultInfo?
        public var result: [Cloudflare.ZeroTrustGatewayCertificates]?

        public init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            resultInfo: Cloudflare.ZeroTrustGatewayResultInfo? = nil,
            result: [Cloudflare.ZeroTrustGatewayCertificates]? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: Cloudflare.ZeroTrustGatewayResponseCollection.Success,
            resultInfo: Cloudflare.ZeroTrustGatewayResultInfo?,
            result: [Cloudflare.ZeroTrustGatewayCertificates]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.ZeroTrustGatewayResponseCollection.Success {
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

extension Cloudflare.ZeroTrustGatewayResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZeroTrustGatewaySingleResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: Cloudflare.ZeroTrustGatewaySingleResponse.Success
        public var result: Cloudflare.ZeroTrustGatewayCertificates?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.ZeroTrustGatewayCertificates? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: Cloudflare.ZeroTrustGatewaySingleResponse.Success,
            result: Cloudflare.ZeroTrustGatewayCertificates?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.ZeroTrustGatewaySingleResponse.Success {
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

extension Cloudflare.ZeroTrustGatewaySingleResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
