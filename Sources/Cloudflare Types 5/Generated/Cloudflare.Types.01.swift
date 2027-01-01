public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdatedPrompts2: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var alias: String?
        public var description: String?
        public var enabled: Bool?

        public init(name: String, alias: String? = nil, description: String? = nil, enabled: Bool? = nil) {
            self.name = name
            self.alias = alias
            self.description = description
            self.enabled = enabled
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TokenPricing: Hashable, Sendable, JSON.Coded {
        public var inputAudioTokens: Int64?
        public var inputCacheCreationTokens: Int64?
        public var inputCachedTokens: Int64?
        public var inputImageCount: Int64?
        public var inputImageTokens: Int64?
        public var inputTextTokens: Int64?
        public var inputTokens: Int64?
        public var inputVideoTokens: Int64?
        public var outputImageCount: Int64?
        public var outputReasoningTokens: Int64?
        public var outputTokens: Int64?
        public var totalTokens: Int64?

        public init(
            inputAudioTokens: Int64? = nil,
            inputCacheCreationTokens: Int64? = nil,
            inputCachedTokens: Int64? = nil,
            inputImageCount: Int64? = nil,
            inputImageTokens: Int64? = nil,
            inputTextTokens: Int64? = nil,
            inputTokens: Int64? = nil,
            inputVideoTokens: Int64? = nil,
            outputImageCount: Int64? = nil,
            outputReasoningTokens: Int64? = nil,
            outputTokens: Int64? = nil,
            totalTokens: Int64? = nil
        ) {
            self.inputAudioTokens = inputAudioTokens
            self.inputCacheCreationTokens = inputCacheCreationTokens
            self.inputCachedTokens = inputCachedTokens
            self.inputImageCount = inputImageCount
            self.inputImageTokens = inputImageTokens
            self.inputTextTokens = inputTextTokens
            self.inputTokens = inputTokens
            self.inputVideoTokens = inputVideoTokens
            self.outputImageCount = outputImageCount
            self.outputReasoningTokens = outputReasoningTokens
            self.outputTokens = outputTokens
            self.totalTokens = totalTokens
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Version: Hashable, Sendable, JSON.Coded {
        public var active: Cloudflare.Version.Active
        public var createdAt: String
        public var data: String
        public var versionId: String
        public var isValid: Bool?

        public init(active: Cloudflare.Version.Active, createdAt: String, data: String, versionId: String, isValid: Bool? = nil) {
            self.active = active
            self.createdAt = createdAt
            self.data = data
            self.versionId = versionId
            self.isValid = isValid
        }
    }
}

extension Cloudflare.Version.Active {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "true": .`true`
            case "false": .`false`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`true`: "true"
        case .`false`: "false"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Version {
    public enum Active: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `true`
        case `false`
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AaaAlertsResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.AaaAlertsResponseCollection.Errors]
        public var messages: [Cloudflare.AaaAlertsResponseCollection.Messages]
        public let success: Cloudflare.AaaAlertsResponseCollection.Success
        public var result: [String: [Cloudflare.AaaAlertTypes]]?

        public init(errors: [Cloudflare.AaaAlertsResponseCollection.Errors], messages: [Cloudflare.AaaAlertsResponseCollection.Messages], result: [String: [Cloudflare.AaaAlertTypes]]? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.AaaAlertsResponseCollection.Errors],
            messages: [Cloudflare.AaaAlertsResponseCollection.Messages],
            success: Cloudflare.AaaAlertsResponseCollection.Success,
            result: [String: [Cloudflare.AaaAlertTypes]]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.AaaAlertsResponseCollection.Success {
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

extension Cloudflare.AaaAlertsResponseCollection {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var code: Int64?

        public init(message: String, code: Int64? = nil) {
            self.message = message
            self.code = code
        }
    }
}

extension Cloudflare.AaaAlertsResponseCollection {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var code: Int64?

        public init(message: String, code: Int64? = nil) {
            self.message = message
            self.code = code
        }
    }
}

extension Cloudflare.AaaAlertsResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AaaApiResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.AaaApiResponseCollection.Errors]
        public var messages: [Cloudflare.AaaApiResponseCollection.Messages]
        public let success: Cloudflare.AaaApiResponseCollection.Success
        public var resultInfo: Cloudflare.AaaResultInfo2?

        public init(errors: [Cloudflare.AaaApiResponseCollection.Errors], messages: [Cloudflare.AaaApiResponseCollection.Messages], resultInfo: Cloudflare.AaaResultInfo2? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.AaaApiResponseCollection.Errors],
            messages: [Cloudflare.AaaApiResponseCollection.Messages],
            success: Cloudflare.AaaApiResponseCollection.Success,
            resultInfo: Cloudflare.AaaResultInfo2?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.AaaApiResponseCollection.Success {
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

extension Cloudflare.AaaApiResponseCollection {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var code: Int64?

        public init(message: String, code: Int64? = nil) {
            self.message = message
            self.code = code
        }
    }
}

extension Cloudflare.AaaApiResponseCollection {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var code: Int64?

        public init(message: String, code: Int64? = nil) {
            self.message = message
            self.code = code
        }
    }
}

extension Cloudflare.AaaApiResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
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

extension Cloudflare {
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

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TunnelOriginRequest: Hashable, Sendable, JSON.Coded {
        public var access: Cloudflare.TunnelOriginRequest.Access?
        @Named("caPool")
        public var caPool: String?
        @Named("connectTimeout")
        public var connectTimeout: Int64?
        @Named("disableChunkedEncoding")
        public var disableChunkedEncoding: Bool?
        @Named("http2Origin")
        public var http2Origin: Bool?
        @Named("httpHostHeader")
        public var httpHostHeader: String?
        @Named("keepAliveConnections")
        public var keepAliveConnections: Int64?
        @Named("keepAliveTimeout")
        public var keepAliveTimeout: Int64?
        @Named("matchSNItoHost")
        public var matchSnItoHost: Bool?
        @Named("noHappyEyeballs")
        public var noHappyEyeballs: Bool?
        @Named("noTLSVerify")
        public var noTlsVerify: Bool?
        @Named("originServerName")
        public var originServerName: String?
        @Named("proxyType")
        public var proxyType: String?
        @Named("tcpKeepAlive")
        public var tcpKeepAlive: Int64?
        @Named("tlsTimeout")
        public var tlsTimeout: Int64?

        public init(
            access: Cloudflare.TunnelOriginRequest.Access? = nil,
            caPool: String? = nil,
            connectTimeout: Int64? = nil,
            disableChunkedEncoding: Bool? = nil,
            http2Origin: Bool? = nil,
            httpHostHeader: String? = nil,
            keepAliveConnections: Int64? = nil,
            keepAliveTimeout: Int64? = nil,
            matchSnItoHost: Bool? = nil,
            noHappyEyeballs: Bool? = nil,
            noTlsVerify: Bool? = nil,
            originServerName: String? = nil,
            proxyType: String? = nil,
            tcpKeepAlive: Int64? = nil,
            tlsTimeout: Int64? = nil
        ) {
            self.access = access
            self.caPool = caPool
            self.connectTimeout = connectTimeout
            self.disableChunkedEncoding = disableChunkedEncoding
            self.http2Origin = http2Origin
            self.httpHostHeader = httpHostHeader
            self.keepAliveConnections = keepAliveConnections
            self.keepAliveTimeout = keepAliveTimeout
            self.matchSnItoHost = matchSnItoHost
            self.noHappyEyeballs = noHappyEyeballs
            self.noTlsVerify = noTlsVerify
            self.originServerName = originServerName
            self.proxyType = proxyType
            self.tcpKeepAlive = tcpKeepAlive
            self.tlsTimeout = tlsTimeout
        }
    }
}

extension Cloudflare.TunnelOriginRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Access: Hashable, Sendable, JSON.Coded {
        @Named("audTag")
        public var audTag: [String]
        @Named("teamName")
        public var teamName: String
        public var required: Bool?

        public init(audTag: [String], teamName: String, required: Bool? = nil) {
            self.audTag = audTag
            self.teamName = teamName
            self.required = required
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct TunnelEmptyResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.TunnelEmptyResponse.Errors]
        public var messages: [Cloudflare.TunnelEmptyResponse.Messages]
        public let success: Cloudflare.TunnelEmptyResponse.Success
        public var result: JSON?

        public init(errors: [Cloudflare.TunnelEmptyResponse.Errors], messages: [Cloudflare.TunnelEmptyResponse.Messages], result: JSON? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.TunnelEmptyResponse.Errors], messages: [Cloudflare.TunnelEmptyResponse.Messages], success: Cloudflare.TunnelEmptyResponse.Success, result: JSON?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.TunnelEmptyResponse.Success {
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

extension Cloudflare.TunnelEmptyResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var context: JSON?

        public init(code: Int64, message: String, context: JSON? = nil) {
            self.code = code
            self.message = message
            self.context = context
        }
    }
}

extension Cloudflare.TunnelEmptyResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var context: JSON?

        public init(code: Int64, message: String, context: JSON? = nil) {
            self.code = code
            self.message = message
            self.context = context
        }
    }
}

extension Cloudflare.TunnelEmptyResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TunnelTunnelResponseToken: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.TunnelTunnelResponseToken.Errors]
        public var messages: [Cloudflare.TunnelTunnelResponseToken.Messages]
        public var result: String
        public let success: Cloudflare.TunnelTunnelResponseToken.Success

        public init(errors: [Cloudflare.TunnelTunnelResponseToken.Errors], messages: [Cloudflare.TunnelTunnelResponseToken.Messages], result: String) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.TunnelTunnelResponseToken.Errors],
            messages: [Cloudflare.TunnelTunnelResponseToken.Messages],
            result: String,
            success: Cloudflare.TunnelTunnelResponseToken.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.TunnelTunnelResponseToken.Success {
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

extension Cloudflare.TunnelTunnelResponseToken {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var context: JSON?

        public init(code: Int64, message: String, context: JSON? = nil) {
            self.code = code
            self.message = message
            self.context = context
        }
    }
}

extension Cloudflare.TunnelTunnelResponseToken {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var context: JSON?

        public init(code: Int64, message: String, context: JSON? = nil) {
            self.code = code
            self.message = message
            self.context = context
        }
    }
}

extension Cloudflare.TunnelTunnelResponseToken {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.TunnelTunnelResponseToken: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "errors": errors as Any,
                "messages": messages as Any,
                "result": "hidden",
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TurnstileResultInfo: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var page: Int64
        public var perPage: Int64
        public var totalCount: Int64

        public init(count: Int64, page: Int64, perPage: Int64, totalCount: Int64) {
            self.count = count
            self.page = page
            self.perPage = perPage
            self.totalCount = totalCount
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TurnstileWidgetList: Hashable, Sendable, JSON.Coded {
        public var botFightMode: Bool
        public var clearanceLevel: Cloudflare.TurnstileWidgetList.ClearanceLevel
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var domains: [String]
        public var ephemeralId: Bool
        public var mode: Cloudflare.TurnstileWidgetList.Mode
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var offlabel: Bool
        public var region: Cloudflare.TurnstileWidgetList.Region
        public var sitekey: String
        public var deployedVia: Cloudflare.TurnstileWidgetList.DeployedVia?
        public var lastModifiedVia: Cloudflare.TurnstileWidgetList.LastModifiedVia?

        public init(
            botFightMode: Bool,
            clearanceLevel: Cloudflare.TurnstileWidgetList.ClearanceLevel,
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            domains: [String],
            ephemeralId: Bool,
            mode: Cloudflare.TurnstileWidgetList.Mode,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            offlabel: Bool,
            region: Cloudflare.TurnstileWidgetList.Region,
            sitekey: String,
            deployedVia: Cloudflare.TurnstileWidgetList.DeployedVia? = nil,
            lastModifiedVia: Cloudflare.TurnstileWidgetList.LastModifiedVia? = nil
        ) {
            self.botFightMode = botFightMode
            self.clearanceLevel = clearanceLevel
            self.createdOn = createdOn
            self.domains = domains
            self.ephemeralId = ephemeralId
            self.mode = mode
            self.modifiedOn = modifiedOn
            self.name = name
            self.offlabel = offlabel
            self.region = region
            self.sitekey = sitekey
            self.deployedVia = deployedVia
            self.lastModifiedVia = lastModifiedVia
        }
    }
}

extension Cloudflare.TurnstileWidgetList.ClearanceLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "no_clearance": .noClearance
            case "jschallenge": .jschallenge
            case "managed": .managed
            case "interactive": .interactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .noClearance: "no_clearance"
        case .jschallenge: "jschallenge"
        case .managed: "managed"
        case .interactive: "interactive"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TurnstileWidgetList.DeployedVia {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "wrangler": .wrangler
            case "dashboard": .dashboard
            case "spin": .spin
            case "api": .api
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .wrangler: "wrangler"
        case .dashboard: "dashboard"
        case .spin: "spin"
        case .api: "api"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TurnstileWidgetList.LastModifiedVia {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "wrangler": .wrangler
            case "dashboard": .dashboard
            case "spin": .spin
            case "api": .api
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .wrangler: "wrangler"
        case .dashboard: "dashboard"
        case .spin: "spin"
        case .api: "api"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TurnstileWidgetList.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "non-interactive": .nonInteractive
            case "invisible": .invisible
            case "managed": .managed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .nonInteractive: "non-interactive"
        case .invisible: "invisible"
        case .managed: "managed"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TurnstileWidgetList.Region {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "world": .world
            case "china": .china
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .world: "world"
        case .china: "china"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TurnstileWidgetList {
    public enum ClearanceLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case noClearance
        case jschallenge
        case managed
        case interactive
        case other(String)
    }
}

extension Cloudflare.TurnstileWidgetList {
    public enum DeployedVia: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case wrangler
        case dashboard
        case spin
        case api
        case unknown
        case other(String)
    }
}

extension Cloudflare.TurnstileWidgetList {
    public enum LastModifiedVia: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case wrangler
        case dashboard
        case spin
        case api
        case unknown
        case other(String)
    }
}

extension Cloudflare.TurnstileWidgetList {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case nonInteractive
        case invisible
        case managed
        case other(String)
    }
}

extension Cloudflare.TurnstileWidgetList {
    public enum Region: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case world
        case china
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TurnstileWidgetDetail: Hashable, Sendable, JSON.Coded {
        public var botFightMode: Bool
        public var clearanceLevel: Cloudflare.TurnstileWidgetDetail.ClearanceLevel
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var domains: [String]
        public var ephemeralId: Bool
        public var mode: Cloudflare.TurnstileWidgetDetail.Mode
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var offlabel: Bool
        public var region: Cloudflare.TurnstileWidgetDetail.Region
        public var secret: String
        public var sitekey: String
        public var deployedVia: Cloudflare.TurnstileWidgetDetail.DeployedVia?
        public var lastModifiedVia: Cloudflare.TurnstileWidgetDetail.LastModifiedVia?

        public init(
            botFightMode: Bool,
            clearanceLevel: Cloudflare.TurnstileWidgetDetail.ClearanceLevel,
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            domains: [String],
            ephemeralId: Bool,
            mode: Cloudflare.TurnstileWidgetDetail.Mode,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            offlabel: Bool,
            region: Cloudflare.TurnstileWidgetDetail.Region,
            secret: String,
            sitekey: String,
            deployedVia: Cloudflare.TurnstileWidgetDetail.DeployedVia? = nil,
            lastModifiedVia: Cloudflare.TurnstileWidgetDetail.LastModifiedVia? = nil
        ) {
            self.botFightMode = botFightMode
            self.clearanceLevel = clearanceLevel
            self.createdOn = createdOn
            self.domains = domains
            self.ephemeralId = ephemeralId
            self.mode = mode
            self.modifiedOn = modifiedOn
            self.name = name
            self.offlabel = offlabel
            self.region = region
            self.secret = secret
            self.sitekey = sitekey
            self.deployedVia = deployedVia
            self.lastModifiedVia = lastModifiedVia
        }
    }
}

extension Cloudflare.TurnstileWidgetDetail.ClearanceLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "no_clearance": .noClearance
            case "jschallenge": .jschallenge
            case "managed": .managed
            case "interactive": .interactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .noClearance: "no_clearance"
        case .jschallenge: "jschallenge"
        case .managed: "managed"
        case .interactive: "interactive"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TurnstileWidgetDetail.DeployedVia {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "wrangler": .wrangler
            case "dashboard": .dashboard
            case "spin": .spin
            case "api": .api
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .wrangler: "wrangler"
        case .dashboard: "dashboard"
        case .spin: "spin"
        case .api: "api"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TurnstileWidgetDetail.LastModifiedVia {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "wrangler": .wrangler
            case "dashboard": .dashboard
            case "spin": .spin
            case "api": .api
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .wrangler: "wrangler"
        case .dashboard: "dashboard"
        case .spin: "spin"
        case .api: "api"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TurnstileWidgetDetail.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "non-interactive": .nonInteractive
            case "invisible": .invisible
            case "managed": .managed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .nonInteractive: "non-interactive"
        case .invisible: "invisible"
        case .managed: "managed"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TurnstileWidgetDetail.Region {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "world": .world
            case "china": .china
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .world: "world"
        case .china: "china"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TurnstileWidgetDetail {
    public enum ClearanceLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case noClearance
        case jschallenge
        case managed
        case interactive
        case other(String)
    }
}

extension Cloudflare.TurnstileWidgetDetail {
    public enum DeployedVia: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case wrangler
        case dashboard
        case spin
        case api
        case unknown
        case other(String)
    }
}

extension Cloudflare.TurnstileWidgetDetail {
    public enum LastModifiedVia: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case wrangler
        case dashboard
        case spin
        case api
        case unknown
        case other(String)
    }
}

extension Cloudflare.TurnstileWidgetDetail {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case nonInteractive
        case invisible
        case managed
        case other(String)
    }
}

extension Cloudflare.TurnstileWidgetDetail {
    public enum Region: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case world
        case china
        case other(String)
    }
}

extension Cloudflare.TurnstileWidgetDetail: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "botFightMode": botFightMode as Any,
                "clearanceLevel": clearanceLevel as Any,
                "createdOn": createdOn as Any,
                "domains": domains as Any,
                "ephemeralId": ephemeralId as Any,
                "mode": mode as Any,
                "modifiedOn": modifiedOn as Any,
                "name": name as Any,
                "offlabel": offlabel as Any,
                "region": region as Any,
                "secret": "hidden",
                "sitekey": sitekey as Any,
                "deployedVia": deployedVia as Any,
                "lastModifiedVia": lastModifiedVia as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tlp: Hashable, Sendable, JSON.Coded {
        public var `enum`: [String]
        public var type: String

        public init(enum: [String], type: String) {
            self.`enum` = `enum`
            self.type = type
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZeroTrustGatewayCustomCertificateSettings: Hashable, Sendable, JSON.Coded {
        public var bindingStatus: String?
        public var enabled: Bool?
        public var id: String?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(bindingStatus: String? = nil, enabled: Bool? = nil, id: String? = nil, updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.bindingStatus = bindingStatus
            self.enabled = enabled
            self.id = id
            self.updatedAt = updatedAt
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZeroTrustGatewayActivityLogSettings: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZeroTrustGatewayBlockPageSettings: Hashable, Sendable, JSON.Coded {
        public var backgroundColor: String?
        public var enabled: Bool?
        public var footerText: String?
        public var headerText: String?
        public var includeContext: Bool?
        public var logoPath: String?
        public var mailtoAddress: String?
        public var mailtoSubject: String?
        public var mode: Cloudflare.ZeroTrustGatewayBlockPageSettings.Mode?
        public var name: String?
        public var readOnly: Bool?
        public var sourceAccount: String?
        public var suppressFooter: Bool?
        public var targetUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var version: Int64?

        public init(
            backgroundColor: String? = nil,
            enabled: Bool? = nil,
            footerText: String? = nil,
            headerText: String? = nil,
            includeContext: Bool? = nil,
            logoPath: String? = nil,
            mailtoAddress: String? = nil,
            mailtoSubject: String? = nil,
            mode: Cloudflare.ZeroTrustGatewayBlockPageSettings.Mode? = nil,
            name: String? = nil,
            readOnly: Bool? = nil,
            sourceAccount: String? = nil,
            suppressFooter: Bool? = nil,
            targetUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            version: Int64? = nil
        ) {
            self.backgroundColor = backgroundColor
            self.enabled = enabled
            self.footerText = footerText
            self.headerText = headerText
            self.includeContext = includeContext
            self.logoPath = logoPath
            self.mailtoAddress = mailtoAddress
            self.mailtoSubject = mailtoSubject
            self.mode = mode
            self.name = name
            self.readOnly = readOnly
            self.sourceAccount = sourceAccount
            self.suppressFooter = suppressFooter
            self.targetUri = targetUri
            self.version = version
        }
    }
}

extension Cloudflare.ZeroTrustGatewayBlockPageSettings.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "customized_block_page": .customizedBlockPage
            case "redirect_uri": .redirectUri
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .customizedBlockPage: "customized_block_page"
        case .redirectUri: "redirect_uri"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ZeroTrustGatewayBlockPageSettings {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case customizedBlockPage
        case redirectUri
        case other(String)
    }
}
