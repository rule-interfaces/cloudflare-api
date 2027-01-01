public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_5
public import Cloudflare_Types_7
public import Cloudflare_Types_8
public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3986
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpPortalsApiCreatePortalsReply: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.Result7
        public var success: Bool

        public init(result: Cloudflare.Result7, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpPortalsApiCreateServersReply: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.Result8
        public var success: Bool

        @inline(never)
        public init(result: Cloudflare.Result8, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare {
    public enum Elements2: Hashable, Sendable, JSON.Coded {
        indirect case start(Cloudflare.Elements2.Start)
        indirect case conditional(Cloudflare.Elements2.Conditional)
        indirect case percentage(Cloudflare.Elements2.Percentage)
        indirect case rate(Cloudflare.Elements2.Rate)
        indirect case model(Cloudflare.Elements2.Model)
        indirect case end(Cloudflare.Elements2.End)
        case other(JSON)
    }
}

extension Cloudflare.Elements2.Start.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.Elements2.Start {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case start
    }
}

extension Cloudflare.Elements2.Conditional.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.Elements2.Conditional {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case conditional
    }
}

extension Cloudflare.Elements2.Percentage.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.Elements2.Percentage {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case percentage
    }
}

extension Cloudflare.Elements2.Rate.Properties.LimitType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "count": .count
            case "cost": .cost
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .count: "count"
        case .cost: "cost"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Elements2.Rate.Properties {
    public enum LimitType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case count
        case cost
        case other(String)
    }
}

extension Cloudflare.Elements2.Rate.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.Elements2.Rate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Properties: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var limit: Int64
        @Named("limitType")
        public var limitType: Cloudflare.Elements2.Rate.Properties.LimitType
        public var window: Int64

        public init(key: String, limit: Int64, limitType: Cloudflare.Elements2.Rate.Properties.LimitType, window: Int64) {
            self.key = key
            self.limit = limit
            self.limitType = limitType
            self.window = window
        }
    }
}

extension Cloudflare.Elements2.Rate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rate
    }
}

extension Cloudflare.Elements2.Model.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.Elements2.Model {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Properties: Hashable, Sendable, JSON.Coded {
        public var model: String
        public var provider: String
        public var retries: Int64
        public var timeout: Int64

        public init(model: String, provider: String, retries: Int64, timeout: Int64) {
            self.model = model
            self.provider = provider
            self.retries = retries
            self.timeout = timeout
        }
    }
}

extension Cloudflare.Elements2.Model {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case model
    }
}

extension Cloudflare.Elements2.End.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.Elements2.End {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case end
    }
}

extension Cloudflare.Elements2 {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("conditional") { return .conditional(try Cloudflare.Elements2.Conditional.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("rate") { return .rate(try Cloudflare.Elements2.Rate.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("model") { return .model(try Cloudflare.Elements2.Model.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("start") { return .start(try Cloudflare.Elements2.Start.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("percentage") { return .percentage(try Cloudflare.Elements2.Percentage.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("end") { return .end(try Cloudflare.Elements2.End.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .start(let value): try Cloudflare.Elements2.Start.coder.json(value)
                case .conditional(let value): try Cloudflare.Elements2.Conditional.coder.json(value)
                case .percentage(let value): try Cloudflare.Elements2.Percentage.coder.json(value)
                case .rate(let value): try Cloudflare.Elements2.Rate.coder.json(value)
                case .model(let value): try Cloudflare.Elements2.Model.coder.json(value)
                case .end(let value): try Cloudflare.Elements2.End.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.Elements2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Start: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var outputs: Cloudflare.Outputs
        public let type: Cloudflare.Elements2.Start.TypeValue

        public init(id: String, outputs: Cloudflare.Outputs) {
            self.id = id
            self.outputs = outputs
            self.type = .start
        }

        private init(id: String, outputs: Cloudflare.Outputs, type: Cloudflare.Elements2.Start.TypeValue) {
            self.id = id
            self.outputs = outputs
            self.type = type
        }
    }
}

extension Cloudflare.Elements2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conditional: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var outputs: Cloudflare.Outputs2
        public var properties: Cloudflare.Properties
        public let type: Cloudflare.Elements2.Conditional.TypeValue

        public init(id: String, outputs: Cloudflare.Outputs2, properties: Cloudflare.Properties) {
            self.id = id
            self.outputs = outputs
            self.properties = properties
            self.type = .conditional
        }

        private init(id: String, outputs: Cloudflare.Outputs2, properties: Cloudflare.Properties, type: Cloudflare.Elements2.Conditional.TypeValue) {
            self.id = id
            self.outputs = outputs
            self.properties = properties
            self.type = type
        }
    }
}

extension Cloudflare.Elements2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Percentage: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var outputs: [String: Cloudflare.Next]
        public let type: Cloudflare.Elements2.Percentage.TypeValue

        public init(id: String, outputs: [String: Cloudflare.Next]) {
            self.id = id
            self.outputs = outputs
            self.type = .percentage
        }

        private init(id: String, outputs: [String: Cloudflare.Next], type: Cloudflare.Elements2.Percentage.TypeValue) {
            self.id = id
            self.outputs = outputs
            self.type = type
        }
    }
}

extension Cloudflare.Elements2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rate: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var outputs: Cloudflare.Outputs3
        public var properties: Cloudflare.Elements2.Rate.Properties
        public let type: Cloudflare.Elements2.Rate.TypeValue

        public init(id: String, outputs: Cloudflare.Outputs3, properties: Cloudflare.Elements2.Rate.Properties) {
            self.id = id
            self.outputs = outputs
            self.properties = properties
            self.type = .rate
        }

        private init(id: String, outputs: Cloudflare.Outputs3, properties: Cloudflare.Elements2.Rate.Properties, type: Cloudflare.Elements2.Rate.TypeValue) {
            self.id = id
            self.outputs = outputs
            self.properties = properties
            self.type = type
        }
    }
}

extension Cloudflare.Elements2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Model: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var outputs: Cloudflare.Outputs3
        public var properties: Cloudflare.Elements2.Model.Properties
        public let type: Cloudflare.Elements2.Model.TypeValue

        public init(id: String, outputs: Cloudflare.Outputs3, properties: Cloudflare.Elements2.Model.Properties) {
            self.id = id
            self.outputs = outputs
            self.properties = properties
            self.type = .model
        }

        private init(id: String, outputs: Cloudflare.Outputs3, properties: Cloudflare.Elements2.Model.Properties, type: Cloudflare.Elements2.Model.TypeValue) {
            self.id = id
            self.outputs = outputs
            self.properties = properties
            self.type = type
        }
    }
}

extension Cloudflare.Elements2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct End: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var outputs: [String: Cloudflare.Next]
        public let type: Cloudflare.Elements2.End.TypeValue

        public init(id: String, outputs: [String: Cloudflare.Next]) {
            self.id = id
            self.outputs = outputs
            self.type = .end
        }

        private init(id: String, outputs: [String: Cloudflare.Next], type: Cloudflare.Elements2.End.TypeValue) {
            self.id = id
            self.outputs = outputs
            self.type = type
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2DataCatalogCatalogMaintenanceConfigResponse: Hashable, Sendable, JSON.Coded {
        public var credentialStatus: Cloudflare.R2DataCatalogCatalogMaintenanceConfigResponse.CredentialStatus
        public var maintenanceConfig: Cloudflare.R2DataCatalogCatalogMaintenanceConfig

        public init(credentialStatus: Cloudflare.R2DataCatalogCatalogMaintenanceConfigResponse.CredentialStatus, maintenanceConfig: Cloudflare.R2DataCatalogCatalogMaintenanceConfig) {
            self.credentialStatus = credentialStatus
            self.maintenanceConfig = maintenanceConfig
        }
    }
}

extension Cloudflare.R2DataCatalogCatalogMaintenanceConfigResponse.CredentialStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "present": .present
            case "absent": .absent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .present: "present"
        case .absent: "absent"
        case .other(let value): value
        }
    }
}

extension Cloudflare.R2DataCatalogCatalogMaintenanceConfigResponse {
    public enum CredentialStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case present
        case absent
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2DataCatalogTableMaintenanceConfigResponse: Hashable, Sendable, JSON.Coded {
        public var maintenanceConfig: Cloudflare.R2DataCatalogTableMaintenanceConfig

        public init(maintenanceConfig: Cloudflare.R2DataCatalogTableMaintenanceConfig) {
            self.maintenanceConfig = maintenanceConfig
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct R2DataCatalogMaintenanceRunsResponse: Hashable, Sendable, JSON.Coded {
        public var runs: [Cloudflare.R2DataCatalogMaintenanceRunRecord]
        public var nextPageToken: String?

        public init(runs: [Cloudflare.R2DataCatalogMaintenanceRunRecord], nextPageToken: String? = nil) {
            self.runs = runs
            self.nextPageToken = nextPageToken
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2DataCatalogTableListResponse: Hashable, Sendable, JSON.Coded {
        public var identifiers: [Cloudflare.R2DataCatalogTableIdentifier]
        public var details: [Cloudflare.R2DataCatalogTableDetails]?
        public var nextPageToken: String?
        public var tableUuids: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?

        public init(
            identifiers: [Cloudflare.R2DataCatalogTableIdentifier],
            details: [Cloudflare.R2DataCatalogTableDetails]? = nil,
            nextPageToken: String? = nil,
            tableUuids: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil
        ) {
            self.identifiers = identifiers
            self.details = details
            self.nextPageToken = nextPageToken
            self.tableUuids = tableUuids
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2DataCatalogCatalogList: Hashable, Sendable, JSON.Coded {
        public var warehouses: [Cloudflare.R2DataCatalogCatalog]

        public init(warehouses: [Cloudflare.R2DataCatalogCatalog]) {
            self.warehouses = warehouses
        }
    }
}

extension Cloudflare {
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
        public var allowResourceTypes: [Cloudflare.Options.AllowResourceTypes]?
        public var authenticate: Cloudflare.Authenticate?
        @Named("bestAttempt")
        public var bestAttempt: Bool?
        public var cookies: [Cloudflare.Cookies]?
        public var elements: [Cloudflare.Elements3]?
        @Named("emulateMediaType")
        public var emulateMediaType: String?
        @Named("gotoOptions")
        public var gotoOptions: Cloudflare.GotoOptions?
        @Named("interestingOnly")
        public var interestingOnly: Bool?
        @Named("jsonOptions")
        public var jsonOptions: Cloudflare.JsonOptions?
        @Named("pdfOptions")
        public var pdfOptions: Cloudflare.PdfOptions?
        @Named("rejectRequestPattern")
        public var rejectRequestPattern: [String]?
        @Named("rejectResourceTypes")
        public var rejectResourceTypes: [Cloudflare.Options.RejectResourceTypes]?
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
        public var viewport: Cloudflare.Viewport?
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
            allowResourceTypes: [Cloudflare.Options.AllowResourceTypes]? = nil,
            authenticate: Cloudflare.Authenticate? = nil,
            bestAttempt: Bool? = nil,
            cookies: [Cloudflare.Cookies]? = nil,
            elements: [Cloudflare.Elements3]? = nil,
            emulateMediaType: String? = nil,
            gotoOptions: Cloudflare.GotoOptions? = nil,
            interestingOnly: Bool? = nil,
            jsonOptions: Cloudflare.JsonOptions? = nil,
            pdfOptions: Cloudflare.PdfOptions? = nil,
            rejectRequestPattern: [String]? = nil,
            rejectResourceTypes: [Cloudflare.Options.RejectResourceTypes]? = nil,
            root: String? = nil,
            screenshotOptions: Cloudflare.ScreenshotOptions? = nil,
            scrollPage: Bool? = nil,
            selector: String? = nil,
            setExtraHttpHeaders: [String: String]? = nil,
            setJavaScriptEnabled: Bool? = nil,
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

extension Cloudflare.Options.AllowResourceTypes {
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

extension Cloudflare.Options.RejectResourceTypes {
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

extension Cloudflare.Options {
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

extension Cloudflare.Options {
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

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetDatasetTagIndicatorsListReply: Hashable, Sendable, JSON.Coded {
        public var indicators: [Cloudflare.PostIndicatorCreateReply]
        public var pagination: Cloudflare.Pagination
        @Named("failedShardCount")
        public var failedShardCount: Double?
        @Named("partialResults")
        public var partialResults: Bool?

        public init(indicators: [Cloudflare.PostIndicatorCreateReply], pagination: Cloudflare.Pagination, failedShardCount: Double? = nil, partialResults: Bool? = nil) {
            self.indicators = indicators
            self.pagination = pagination
            self.failedShardCount = failedShardCount
            self.partialResults = partialResults
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetTagListReply: Hashable, Sendable, JSON.Coded {
        public var pagination: Cloudflare.Pagination
        public var tags: [Cloudflare.Tags3]

        public init(pagination: Cloudflare.Pagination, tags: [Cloudflare.Tags3]) {
            self.pagination = pagination
            self.tags = tags
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NscCniList: Hashable, Sendable, JSON.Coded {
        public var items: [Cloudflare.NscCni]
        public var next: Int32?

        public init(items: [Cloudflare.NscCni], next: Int32? = nil) {
            self.items = items
            self.next = next
        }
    }
}

extension Cloudflare {
    public enum NscInterconnect: Hashable, Sendable, JSON.Coded {
        indirect case nscInterconnectPhysicalBody(Cloudflare.NscInterconnectPhysicalBody)
        indirect case nscInterconnectGcpPartnerBody(Cloudflare.NscInterconnectGcpPartnerBody)
        case other(JSON)
    }
}

extension Cloudflare.NscInterconnect {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("direct") { return .nscInterconnectPhysicalBody(try Cloudflare.NscInterconnectPhysicalBody.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("gcp_partner") { return .nscInterconnectGcpPartnerBody(try Cloudflare.NscInterconnectGcpPartnerBody.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .nscInterconnectPhysicalBody(let value): try Cloudflare.NscInterconnectPhysicalBody.coder.json(value)
                case .nscInterconnectGcpPartnerBody(let value): try Cloudflare.NscInterconnectGcpPartnerBody.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NscSlotList: Hashable, Sendable, JSON.Coded {
        public var items: [Cloudflare.NscSlotInfo]
        public var next: Int32?

        public init(items: [Cloudflare.NscSlotInfo], next: Int32? = nil) {
            self.items = items
            self.next = next
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostureAssetSchemaListResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.PostureAssetSchemaListResponse.Errors]
        public var messages: [Cloudflare.PostureAssetSchemaListResponse.Messages]
        public var success: Bool
        public var result: [Cloudflare.PostureAssetSchemaVendorGroup]?

        public init(
            errors: [Cloudflare.PostureAssetSchemaListResponse.Errors],
            messages: [Cloudflare.PostureAssetSchemaListResponse.Messages],
            success: Bool,
            result: [Cloudflare.PostureAssetSchemaVendorGroup]? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.PostureAssetSchemaListResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var source: Cloudflare.Source?

        public init(code: Int64, message: String, documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, source: Cloudflare.Source? = nil) {
            self.code = code
            self.message = message
            self.documentationUrl = documentationUrl
            self.source = source
        }
    }
}

extension Cloudflare.PostureAssetSchemaListResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var source: Cloudflare.Source?

        public init(code: Int64, message: String, documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, source: Cloudflare.Source? = nil) {
            self.code = code
            self.message = message
            self.documentationUrl = documentationUrl
            self.source = source
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostureValidateFindingTypeResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.PostureValidateFindingTypeResponse.Errors]
        public var messages: [Cloudflare.PostureValidateFindingTypeResponse.Messages]
        public var success: Bool
        public var result: Cloudflare.PostureValidateFindingTypeResult?

        public init(
            errors: [Cloudflare.PostureValidateFindingTypeResponse.Errors],
            messages: [Cloudflare.PostureValidateFindingTypeResponse.Messages],
            success: Bool,
            result: Cloudflare.PostureValidateFindingTypeResult? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.PostureValidateFindingTypeResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var source: Cloudflare.Source?

        public init(code: Int64, message: String, documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, source: Cloudflare.Source? = nil) {
            self.code = code
            self.message = message
            self.documentationUrl = documentationUrl
            self.source = source
        }
    }
}

extension Cloudflare.PostureValidateFindingTypeResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var source: Cloudflare.Source?

        public init(code: Int64, message: String, documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, source: Cloudflare.Source? = nil) {
            self.code = code
            self.message = message
            self.documentationUrl = documentationUrl
            self.source = source
        }
    }
}
