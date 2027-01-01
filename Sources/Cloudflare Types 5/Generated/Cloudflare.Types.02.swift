public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZeroTrustGatewayBodyScanningSettings: Hashable, Sendable, JSON.Coded {
        public var inspectionMode: Cloudflare.ZeroTrustGatewayBodyScanningSettings.InspectionMode?

        public init(inspectionMode: Cloudflare.ZeroTrustGatewayBodyScanningSettings.InspectionMode? = nil) {
            self.inspectionMode = inspectionMode
        }
    }
}

extension Cloudflare.ZeroTrustGatewayBodyScanningSettings.InspectionMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "deep": .deep
            case "shallow": .shallow
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .deep: "deep"
        case .shallow: "shallow"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ZeroTrustGatewayBodyScanningSettings {
    public enum InspectionMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deep
        case shallow
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZeroTrustGatewayBrowserIsolationSettings: Hashable, Sendable, JSON.Coded {
        public var nonIdentityEnabled: Bool?
        public var urlBrowserIsolationEnabled: Bool?

        public init(nonIdentityEnabled: Bool? = nil, urlBrowserIsolationEnabled: Bool? = nil) {
            self.nonIdentityEnabled = nonIdentityEnabled
            self.urlBrowserIsolationEnabled = urlBrowserIsolationEnabled
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZeroTrustGatewayCertificateSettings: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZeroTrustGatewayExtendedEmailMatching: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var readOnly: Bool?
        public var sourceAccount: String?
        public var version: Int64?

        public init(enabled: Bool? = nil, readOnly: Bool? = nil, sourceAccount: String? = nil, version: Int64? = nil) {
            self.enabled = enabled
            self.readOnly = readOnly
            self.sourceAccount = sourceAccount
            self.version = version
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZeroTrustGatewayFipsSettings: Hashable, Sendable, JSON.Coded {
        public var tls: Bool?

        public init(tls: Bool? = nil) {
            self.tls = tls
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZeroTrustGatewayHostSelectorSettings: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZeroTrustGatewayInspectionSettings: Hashable, Sendable, JSON.Coded {
        public var mode: Cloudflare.ZeroTrustGatewayInspectionSettings.Mode?

        public init(mode: Cloudflare.ZeroTrustGatewayInspectionSettings.Mode? = nil) {
            self.mode = mode
        }
    }
}

extension Cloudflare.ZeroTrustGatewayInspectionSettings.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "static": .`static`
            case "dynamic": .dynamic
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`static`: "static"
        case .dynamic: "dynamic"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ZeroTrustGatewayInspectionSettings {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `static`
        case dynamic
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZeroTrustGatewayProtocolDetection: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZeroTrustGatewaySandbox: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var fallbackAction: Cloudflare.ZeroTrustGatewaySandbox.FallbackAction?

        public init(enabled: Bool? = nil, fallbackAction: Cloudflare.ZeroTrustGatewaySandbox.FallbackAction? = nil) {
            self.enabled = enabled
            self.fallbackAction = fallbackAction
        }
    }
}

extension Cloudflare.ZeroTrustGatewaySandbox.FallbackAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "block": .block
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .block: "block"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ZeroTrustGatewaySandbox {
    public enum FallbackAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case block
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZeroTrustGatewayTlsSettings: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZeroTrustGatewayMaxTtl: Hashable, Sendable, JSON.Coded {
        public var mode: Cloudflare.ZeroTrustGatewayMaxTtl.Mode
        public var ttlSecs: Int64?

        public init(mode: Cloudflare.ZeroTrustGatewayMaxTtl.Mode, ttlSecs: Int64? = nil) {
            self.mode = mode
            self.ttlSecs = ttlSecs
        }
    }
}

extension Cloudflare.ZeroTrustGatewayMaxTtl.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "inherit": .inherit
            case "override": .override
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inherit: "inherit"
        case .override: "override"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ZeroTrustGatewayMaxTtl {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inherit
        case override
        case disabled
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZeroTrustGatewayIpv4Network: Hashable, Sendable, JSON.Coded {
        public var network: String

        public init(network: String) {
            self.network = network
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZeroTrustGatewayAccountLogOptions: Hashable, Sendable, JSON.Coded {
        public var logAll: Bool?
        public var logBlocks: Bool?

        public init(logAll: Bool? = nil, logBlocks: Bool? = nil) {
            self.logAll = logAll
            self.logBlocks = logBlocks
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZeroTrustGatewayExpiration: Hashable, Sendable, JSON.Coded {
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var duration: Int64?
        public var expired: Bool?

        public init(expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, duration: Int64? = nil, expired: Bool? = nil) {
            self.expiresAt = expiresAt
            self.duration = duration
            self.expired = expired
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZeroTrustGatewaySchedule: Hashable, Sendable, JSON.Coded {
        public var fri: String?
        public var mon: String?
        public var sat: String?
        public var sun: String?
        public var thu: String?
        public var timeZone: String?
        public var tue: String?
        public var wed: String?

        public init(fri: String? = nil, mon: String? = nil, sat: String? = nil, sun: String? = nil, thu: String? = nil, timeZone: String? = nil, tue: String? = nil, wed: String? = nil) {
            self.fri = fri
            self.mon = mon
            self.sat = sat
            self.sun = sun
            self.thu = thu
            self.timeZone = timeZone
            self.tue = tue
            self.wed = wed
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TlsCertificatesAndHostnamesGeoKeyPolicy: Hashable, Sendable, JSON.Coded {
        public var region: String
        public var useCase: String

        public init(region: String, useCase: String) {
            self.region = region
            self.useCase = useCase
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersObservabilityAgentSession: Hashable, Sendable, JSON.Coded {
        @Named("conversationId")
        public var conversationId: String
        @Named("lastActiveMs")
        public var lastActiveMs: Int64
        @Named("sessionDurationMs")
        public var sessionDurationMs: Int64
        @Named("sessionStartMs")
        public var sessionStartMs: Int64
        @Named("traceCount")
        public var traceCount: Int64

        public init(conversationId: String, lastActiveMs: Int64, sessionDurationMs: Int64, sessionStartMs: Int64, traceCount: Int64) {
            self.conversationId = conversationId
            self.lastActiveMs = lastActiveMs
            self.sessionDurationMs = sessionDurationMs
            self.sessionStartMs = sessionStartMs
            self.traceCount = traceCount
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersObservabilityAgentTraceSummary: Hashable, Sendable, JSON.Coded {
        @Named("errorCount")
        public var errorCount: Int64
        @Named("llmCallCount")
        public var llmCallCount: Int64
        @Named("llmErrorCount")
        public var llmErrorCount: Int64
        public var models: [String]
        public var providers: [String]
        @Named("rootSpanName")
        public var rootSpanName: String
        @Named("rootTransactionName")
        public var rootTransactionName: String
        public var services: [String]
        public var spans: Double
        @Named("toolCallCount")
        public var toolCallCount: Int64
        @Named("toolErrorCount")
        public var toolErrorCount: Int64
        @Named("traceDurationMs")
        public var traceDurationMs: Double
        @Named("traceEndMs")
        public var traceEndMs: Double
        @Named("traceId")
        public var traceId: String
        @Named("traceStartMs")
        public var traceStartMs: Double
        public var agents: [String]
        @Named("conversationIds")
        public var conversationIds: [String]
        @Named("lastActivityMs")
        public var lastActivityMs: Int64
        @Named("cachedInputTokens")
        public var cachedInputTokens: Double?
        public var errors: [String]?
        @Named("inputTokens")
        public var inputTokens: Double?
        @Named("outputTokens")
        public var outputTokens: Double?
        @Named("totalTokens")
        public var totalTokens: Double?

        public init(
            errorCount: Int64,
            llmCallCount: Int64,
            llmErrorCount: Int64,
            models: [String],
            providers: [String],
            rootSpanName: String,
            rootTransactionName: String,
            services: [String],
            spans: Double,
            toolCallCount: Int64,
            toolErrorCount: Int64,
            traceDurationMs: Double,
            traceEndMs: Double,
            traceId: String,
            traceStartMs: Double,
            agents: [String],
            conversationIds: [String],
            lastActivityMs: Int64,
            cachedInputTokens: Double? = nil,
            errors: [String]? = nil,
            inputTokens: Double? = nil,
            outputTokens: Double? = nil,
            totalTokens: Double? = nil
        ) {
            self.errorCount = errorCount
            self.llmCallCount = llmCallCount
            self.llmErrorCount = llmErrorCount
            self.models = models
            self.providers = providers
            self.rootSpanName = rootSpanName
            self.rootTransactionName = rootTransactionName
            self.services = services
            self.spans = spans
            self.toolCallCount = toolCallCount
            self.toolErrorCount = toolErrorCount
            self.traceDurationMs = traceDurationMs
            self.traceEndMs = traceEndMs
            self.traceId = traceId
            self.traceStartMs = traceStartMs
            self.agents = agents
            self.conversationIds = conversationIds
            self.lastActivityMs = lastActivityMs
            self.cachedInputTokens = cachedInputTokens
            self.errors = errors
            self.inputTokens = inputTokens
            self.outputTokens = outputTokens
            self.totalTokens = totalTokens
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersObservabilityAgentWindowInfo: Hashable, Sendable, JSON.Coded {
        public var from: Int64
        public var to: Int64

        public init(from: Int64, to: Int64) {
            self.from = from
            self.to = to
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Value2: Hashable, Sendable, JSON.Coded {
        public var invocationLogs: Bool?
        public var redactQueryString: Bool?

        public init(invocationLogs: Bool? = nil, redactQueryString: Bool? = nil) {
            self.invocationLogs = invocationLogs
            self.redactQueryString = redactQueryString
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct WorkersObservabilityUsageLimit: Hashable, Sendable, JSON.Coded {
        public var limit: Cloudflare.WorkersObservabilityUsageLimit.Limit
        public var plan: Cloudflare.WorkersObservabilityUsageLimit.Plan
        public var sampleRate: Double
        public var status: Cloudflare.WorkersObservabilityUsageLimit.Status
        public var resetsAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            limit: Cloudflare.WorkersObservabilityUsageLimit.Limit,
            plan: Cloudflare.WorkersObservabilityUsageLimit.Plan,
            sampleRate: Double,
            status: Cloudflare.WorkersObservabilityUsageLimit.Status,
            resetsAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.limit = limit
            self.plan = plan
            self.sampleRate = sampleRate
            self.status = status
            self.resetsAt = resetsAt
        }
    }
}

extension Cloudflare.WorkersObservabilityUsageLimit.Limit.Unit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "events": .events
            case "bytes": .bytes
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .events: "events"
        case .bytes: "bytes"
        case .other(let value): value
        }
    }
}

extension Cloudflare.WorkersObservabilityUsageLimit.Limit {
    public enum Unit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case events
        case bytes
        case other(String)
    }
}

extension Cloudflare.WorkersObservabilityUsageLimit.Plan {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "free": .free
            case "paid": .paid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .free: "free"
        case .paid: "paid"
        case .other(let value): value
        }
    }
}

extension Cloudflare.WorkersObservabilityUsageLimit.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "normal": .normal
            case "limited": .limited
            case "restricted": .restricted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .normal: "normal"
        case .limited: "limited"
        case .restricted: "restricted"
        case .other(let value): value
        }
    }
}

extension Cloudflare.WorkersObservabilityUsageLimit {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Limit: Hashable, Sendable, JSON.Coded {
        public var daily: Double
        public var unit: Cloudflare.WorkersObservabilityUsageLimit.Limit.Unit

        public init(daily: Double, unit: Cloudflare.WorkersObservabilityUsageLimit.Limit.Unit) {
            self.daily = daily
            self.unit = unit
        }
    }
}

extension Cloudflare.WorkersObservabilityUsageLimit {
    public enum Plan: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case free
        case paid
        case other(String)
    }
}

extension Cloudflare.WorkersObservabilityUsageLimit {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case normal
        case limited
        case restricted
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkerBinding: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersKvBulkResult: Hashable, Sendable, JSON.Coded {
        public var successfulKeyCount: Double?
        public var unsuccessfulKeys: [String]?

        public init(successfulKeyCount: Double? = nil, unsuccessfulKeys: [String]? = nil) {
            self.successfulKeyCount = successfulKeyCount
            self.unsuccessfulKeys = unsuccessfulKeys
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersKvBulkGetResult: Hashable, Sendable, JSON.Coded {
        public var values: [String: Cloudflare.WorkersKvBulkGetResult.Values]?

        public init(values: [String: Cloudflare.WorkersKvBulkGetResult.Values]? = nil) {
            self.values = values
        }
    }
}

extension Cloudflare.WorkersKvBulkGetResult.Values {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .object(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.WorkersKvBulkGetResult {
    public enum Values: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        indirect case object(JSON)
        case other(JSON)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersKvCursorResultInfo: Hashable, Sendable, JSON.Coded {
        public var count: Int64?
        public var cursor: String?

        public init(count: Int64? = nil, cursor: String? = nil) {
            self.count = count
            self.cursor = cursor
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersKvApiResponseCommonNoResult: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.WorkersKvApiResponseCommonNoResult.Errors]
        public var messages: [Cloudflare.WorkersKvApiResponseCommonNoResult.Messages]
        public let success: Cloudflare.WorkersKvApiResponseCommonNoResult.Success
        public var result: JSON?

        public init(errors: [Cloudflare.WorkersKvApiResponseCommonNoResult.Errors], messages: [Cloudflare.WorkersKvApiResponseCommonNoResult.Messages], result: JSON? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.WorkersKvApiResponseCommonNoResult.Errors],
            messages: [Cloudflare.WorkersKvApiResponseCommonNoResult.Messages],
            success: Cloudflare.WorkersKvApiResponseCommonNoResult.Success,
            result: JSON?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.WorkersKvApiResponseCommonNoResult.Success {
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

extension Cloudflare.WorkersKvApiResponseCommonNoResult {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String

        public init(code: Int64, message: String) {
            self.code = code
            self.message = message
        }
    }
}

extension Cloudflare.WorkersKvApiResponseCommonNoResult {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String

        public init(code: Int64, message: String) {
            self.code = code
            self.message = message
        }
    }
}

extension Cloudflare.WorkersKvApiResponseCommonNoResult {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersKvResultInfo: Hashable, Sendable, JSON.Coded {
        public var count: Int64?
        public var page: Int64?
        public var perPage: Int64?
        public var totalCount: Int64?

        public init(count: Int64? = nil, page: Int64? = nil, perPage: Int64? = nil, totalCount: Int64? = nil) {
            self.count = count
            self.page = page
            self.perPage = perPage
            self.totalCount = totalCount
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersKvNamespace: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var title: String
        public var jurisdiction: Cloudflare.WorkersKvNamespace.Jurisdiction?
        public var mode: String?
        public var supportsUrlEncoding: Bool?

        public init(id: String, title: String, jurisdiction: Cloudflare.WorkersKvNamespace.Jurisdiction? = nil, mode: String? = nil, supportsUrlEncoding: Bool? = nil) {
            self.id = id
            self.title = title
            self.jurisdiction = jurisdiction
            self.mode = mode
            self.supportsUrlEncoding = supportsUrlEncoding
        }
    }
}

extension Cloudflare.WorkersKvNamespace.Jurisdiction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eu": .eu
            case "fedramp": .fedramp
            case "us": .us
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eu: "eu"
        case .fedramp: "fedramp"
        case .us: "us"
        case .other(let value): value
        }
    }
}

extension Cloudflare.WorkersKvNamespace {
    public enum Jurisdiction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eu
        case fedramp
        case us
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Triggers: Hashable, Sendable, JSON.Coded {
        public var targets: [Cloudflare.Triggers.Targets]
        public var type: String
        public var filter: [String: Cloudflare.Triggers.Filter]?

        public init(targets: [Cloudflare.Triggers.Targets], type: String, filter: [String: Cloudflare.Triggers.Filter]? = nil) {
            self.targets = targets
            self.type = type
            self.filter = filter
        }
    }
}

extension Cloudflare.Triggers.Filter {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.Triggers.Targets.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.Triggers.Targets {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case workflow
    }
}

extension Cloudflare.Triggers {
    public enum Filter: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension Cloudflare.Triggers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Targets: Hashable, Sendable, JSON.Coded {
        public var scriptName: String
        public let type: Cloudflare.Triggers.Targets.TypeValue
        public var workflowName: String

        public init(scriptName: String, workflowName: String) {
            self.scriptName = scriptName
            self.workflowName = workflowName
            self.type = .workflow
        }

        private init(scriptName: String, type: Cloudflare.Triggers.Targets.TypeValue, workflowName: String) {
            self.scriptName = scriptName
            self.type = type
            self.workflowName = workflowName
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VectorizeCreateIndexResponse: Hashable, Sendable, JSON.Coded {
        public var config: Cloudflare.VectorizeCreateIndexResponse.Config?
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?

        public init(
            config: Cloudflare.VectorizeCreateIndexResponse.Config? = nil,
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil
        ) {
            self.config = config
            self.createdOn = createdOn
            self.description = description
            self.modifiedOn = modifiedOn
            self.name = name
        }
    }
}

extension Cloudflare.VectorizeCreateIndexResponse.Config.Metric {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cosine": .cosine
            case "euclidean": .euclidean
            case "dot-product": .dotProduct
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cosine: "cosine"
        case .euclidean: "euclidean"
        case .dotProduct: "dot-product"
        case .other(let value): value
        }
    }
}

extension Cloudflare.VectorizeCreateIndexResponse.Config.Preset {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "@cf/baai/bge-small-en-v1.5": .cfBaaiBgeSmallEnV15
            case "@cf/baai/bge-base-en-v1.5": .cfBaaiBgeBaseEnV15
            case "@cf/baai/bge-large-en-v1.5": .cfBaaiBgeLargeEnV15
            case "openai/text-embedding-ada-002": .openaiTextEmbeddingAda002
            case "cohere/embed-multilingual-v2.0": .cohereEmbedMultilingualV20
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cfBaaiBgeSmallEnV15: "@cf/baai/bge-small-en-v1.5"
        case .cfBaaiBgeBaseEnV15: "@cf/baai/bge-base-en-v1.5"
        case .cfBaaiBgeLargeEnV15: "@cf/baai/bge-large-en-v1.5"
        case .openaiTextEmbeddingAda002: "openai/text-embedding-ada-002"
        case .cohereEmbedMultilingualV20: "cohere/embed-multilingual-v2.0"
        case .other(let value): value
        }
    }
}

extension Cloudflare.VectorizeCreateIndexResponse.Config {
    public enum Metric: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cosine
        case euclidean
        case dotProduct
        case other(String)
    }
}

extension Cloudflare.VectorizeCreateIndexResponse.Config {
    public enum Preset: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cfBaaiBgeSmallEnV15
        case cfBaaiBgeBaseEnV15
        case cfBaaiBgeLargeEnV15
        case openaiTextEmbeddingAda002
        case cohereEmbedMultilingualV20
        case other(String)
    }
}

extension Cloudflare.VectorizeCreateIndexResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        public var dimensions: Int64
        public var metric: Cloudflare.VectorizeCreateIndexResponse.Config.Metric
        public var preset: Cloudflare.VectorizeCreateIndexResponse.Config.Preset?

        public init(dimensions: Int64, metric: Cloudflare.VectorizeCreateIndexResponse.Config.Metric, preset: Cloudflare.VectorizeCreateIndexResponse.Config.Preset? = nil) {
            self.dimensions = dimensions
            self.metric = metric
            self.preset = preset
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VectorizeIndexDimensionConfiguration: Hashable, Sendable, JSON.Coded {
        public var dimensions: Int64
        public var metric: Cloudflare.VectorizeIndexDimensionConfiguration.Metric

        public init(dimensions: Int64, metric: Cloudflare.VectorizeIndexDimensionConfiguration.Metric) {
            self.dimensions = dimensions
            self.metric = metric
        }
    }
}

extension Cloudflare.VectorizeIndexDimensionConfiguration.Metric {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cosine": .cosine
            case "euclidean": .euclidean
            case "dot-product": .dotProduct
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cosine: "cosine"
        case .euclidean: "euclidean"
        case .dotProduct: "dot-product"
        case .other(let value): value
        }
    }
}

extension Cloudflare.VectorizeIndexDimensionConfiguration {
    public enum Metric: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cosine
        case euclidean
        case dotProduct
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VectorizeIndexPresetConfiguration: Hashable, Sendable, JSON.Coded {
        public var preset: Cloudflare.VectorizeIndexPresetConfiguration.Preset

        public init(preset: Cloudflare.VectorizeIndexPresetConfiguration.Preset) {
            self.preset = preset
        }
    }
}

extension Cloudflare.VectorizeIndexPresetConfiguration.Preset {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "@cf/baai/bge-small-en-v1.5": .cfBaaiBgeSmallEnV15
            case "@cf/baai/bge-base-en-v1.5": .cfBaaiBgeBaseEnV15
            case "@cf/baai/bge-large-en-v1.5": .cfBaaiBgeLargeEnV15
            case "openai/text-embedding-ada-002": .openaiTextEmbeddingAda002
            case "cohere/embed-multilingual-v2.0": .cohereEmbedMultilingualV20
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cfBaaiBgeSmallEnV15: "@cf/baai/bge-small-en-v1.5"
        case .cfBaaiBgeBaseEnV15: "@cf/baai/bge-base-en-v1.5"
        case .cfBaaiBgeLargeEnV15: "@cf/baai/bge-large-en-v1.5"
        case .openaiTextEmbeddingAda002: "openai/text-embedding-ada-002"
        case .cohereEmbedMultilingualV20: "cohere/embed-multilingual-v2.0"
        case .other(let value): value
        }
    }
}

extension Cloudflare.VectorizeIndexPresetConfiguration {
    public enum Preset: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cfBaaiBgeSmallEnV15
        case cfBaaiBgeBaseEnV15
        case cfBaaiBgeLargeEnV15
        case openaiTextEmbeddingAda002
        case cohereEmbedMultilingualV20
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VectorizeIndexDeleteVectorsByIdResponse: Hashable, Sendable, JSON.Coded {
        public var count: Int64?
        public var ids: [String]?

        public init(count: Int64? = nil, ids: [String]? = nil) {
            self.count = count
            self.ids = ids
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VectorizeIndexInsertResponse: Hashable, Sendable, JSON.Coded {
        public var count: Int64?
        public var ids: [String]?

        public init(count: Int64? = nil, ids: [String]? = nil) {
            self.count = count
            self.ids = ids
        }
    }
}
