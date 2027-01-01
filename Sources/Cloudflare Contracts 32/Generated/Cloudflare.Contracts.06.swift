public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension CloudflareContracts32.Radar.Ct {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Logs: Logs.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts32.Radar.Ct.Logs.Request.GetQuery) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Ct.Logs.Reply.GetQuery
            func get(logSlug: String, _ query: CloudflareContracts32.Radar.Ct.Logs.Request.GetLogSlugQuery) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Ct.Logs.Reply.GetLogSlug
        }
    }
}

extension CloudflareContracts32.Radar.Ct.Logs: HTTP.Interface {}

extension CloudflareContracts32.Radar.Ct.Logs.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/ct/logs"
        HTTP.Query.form(CloudflareContracts32.Radar.Ct.Logs.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts32.Radar.Ct.Logs.Reply.GetQuery.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts32.Radar.Ct.Logs.Reply.GetQuery.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts32.Radar.Ct.Logs.GetLogSlug: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/ct/logs"
        \.logSlug
        HTTP.Query.form(CloudflareContracts32.Radar.Ct.Logs.Request.GetLogSlugQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts32.Radar.Ct.Logs.Reply.GetLogSlug.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts32.Radar.Ct.Logs.Reply.GetLogSlug.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts32.Radar.Ct.Logs {
    public enum Request {}
}

extension CloudflareContracts32.Radar.Ct.Logs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var offset: Int64?
        public var format: CloudflareContracts32.Radar.Ct.Logs.Request.GetQuery.Format?

        public init(limit: Int64? = nil, offset: Int64? = nil, format: CloudflareContracts32.Radar.Ct.Logs.Request.GetQuery.Format? = nil) {
            self.limit = limit
            self.offset = offset
            self.format = format
        }
    }
}

extension CloudflareContracts32.Radar.Ct.Logs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetLogSlugQuery: Hashable, Sendable, Form.Coded {
        public var format: CloudflareContracts32.Radar.Ct.Logs.Request.GetLogSlugQuery.Format?

        public init(format: CloudflareContracts32.Radar.Ct.Logs.Request.GetLogSlugQuery.Format? = nil) {
            self.format = format
        }
    }
}

extension CloudflareContracts32.Radar.Ct.Logs {
    public enum Reply {}
}

extension CloudflareContracts32.Radar.Ct.Logs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts32.Radar.Ct.Logs.Reply.GetQuery.Result
        public var success: Bool

        public init(result: CloudflareContracts32.Radar.Ct.Logs.Reply.GetQuery.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts32.Radar.Ct.Logs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetLogSlug: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts32.Radar.Ct.Logs.Reply.GetLogSlug.Result
        public var success: Bool

        public init(result: CloudflareContracts32.Radar.Ct.Logs.Reply.GetLogSlug.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts32.Radar.Ct.Logs.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Ct.Logs.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts32.Radar.Ct.Logs.Reply.GetQuery.Result.CertificateLogs.Api {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RFC6962": .rfc6962
            case "STATIC": .`static`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rfc6962: "RFC6962"
        case .`static`: "STATIC"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts32.Radar.Ct.Logs.Reply.GetQuery.Result.CertificateLogs.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "USABLE": .usable
            case "PENDING": .pending
            case "QUALIFIED": .qualified
            case "READ_ONLY": .readOnly
            case "RETIRED": .retired
            case "REJECTED": .rejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .usable: "USABLE"
        case .pending: "PENDING"
        case .qualified: "QUALIFIED"
        case .readOnly: "READ_ONLY"
        case .retired: "RETIRED"
        case .rejected: "REJECTED"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts32.Radar.Ct.Logs.Reply.GetQuery.Result.CertificateLogs {
    public enum Api: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rfc6962
        case `static`
        case other(String)
    }
}

extension CloudflareContracts32.Radar.Ct.Logs.Reply.GetQuery.Result.CertificateLogs {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case usable
        case pending
        case qualified
        case readOnly
        case retired
        case rejected
        case other(String)
    }
}

extension CloudflareContracts32.Radar.Ct.Logs.Reply.GetQuery.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CertificateLogs: Hashable, Sendable, JSON.Coded {
        public var api: CloudflareContracts32.Radar.Ct.Logs.Reply.GetQuery.Result.CertificateLogs.Api
        public var description: String
        @Named("endExclusive")
        public var endExclusive: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var `operator`: String
        public var slug: String
        @Named("startInclusive")
        public var startInclusive: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var state: CloudflareContracts32.Radar.Ct.Logs.Reply.GetQuery.Result.CertificateLogs.State
        @Named("stateTimestamp")
        public var stateTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var url: String

        public init(
            api: CloudflareContracts32.Radar.Ct.Logs.Reply.GetQuery.Result.CertificateLogs.Api,
            description: String,
            endExclusive: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            operator: String,
            slug: String,
            startInclusive: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            state: CloudflareContracts32.Radar.Ct.Logs.Reply.GetQuery.Result.CertificateLogs.State,
            stateTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            url: String
        ) {
            self.api = api
            self.description = description
            self.endExclusive = endExclusive
            self.`operator` = `operator`
            self.slug = slug
            self.startInclusive = startInclusive
            self.state = state
            self.stateTimestamp = stateTimestamp
            self.url = url
        }
    }
}

extension CloudflareContracts32.Radar.Ct.Logs.Reply.GetQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        @Named("certificateLogs")
        public var certificateLogs: [CloudflareContracts32.Radar.Ct.Logs.Reply.GetQuery.Result.CertificateLogs]

        public init(certificateLogs: [CloudflareContracts32.Radar.Ct.Logs.Reply.GetQuery.Result.CertificateLogs]) {
            self.certificateLogs = certificateLogs
        }
    }
}

extension CloudflareContracts32.Radar.Ct.Logs.Request.GetLogSlugQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Ct.Logs.Request.GetLogSlugQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts32.Radar.Ct.Logs.Reply.GetLogSlug.Result.CertificateLog.Api {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RFC6962": .rfc6962
            case "STATIC": .`static`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rfc6962: "RFC6962"
        case .`static`: "STATIC"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts32.Radar.Ct.Logs.Reply.GetLogSlug.Result.CertificateLog.Performance.Endpoints.Endpoint {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "add-chain (new)": .addChainNew
            case "add-chain (old)": .addChainOld
            case "add-pre-chain (new)": .addPreChainNew
            case "add-pre-chain (old)": .addPreChainOld
            case "get-entries": .getEntries
            case "get-roots": .getRoots
            case "get-sth": .getSth
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .addChainNew: "add-chain (new)"
        case .addChainOld: "add-chain (old)"
        case .addPreChainNew: "add-pre-chain (new)"
        case .addPreChainOld: "add-pre-chain (old)"
        case .getEntries: "get-entries"
        case .getRoots: "get-roots"
        case .getSth: "get-sth"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts32.Radar.Ct.Logs.Reply.GetLogSlug.Result.CertificateLog.Performance.Endpoints {
    public enum Endpoint: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case addChainNew
        case addChainOld
        case addPreChainNew
        case addPreChainOld
        case getEntries
        case getRoots
        case getSth
        case other(String)
    }
}

extension CloudflareContracts32.Radar.Ct.Logs.Reply.GetLogSlug.Result.CertificateLog.Performance {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Endpoints: Hashable, Sendable, JSON.Coded {
        public var endpoint: CloudflareContracts32.Radar.Ct.Logs.Reply.GetLogSlug.Result.CertificateLog.Performance.Endpoints.Endpoint
        @Named("responseTime")
        public var responseTime: Double
        public var uptime: Double

        public init(endpoint: CloudflareContracts32.Radar.Ct.Logs.Reply.GetLogSlug.Result.CertificateLog.Performance.Endpoints.Endpoint, responseTime: Double, uptime: Double) {
            self.endpoint = endpoint
            self.responseTime = responseTime
            self.uptime = uptime
        }
    }
}

extension CloudflareContracts32.Radar.Ct.Logs.Reply.GetLogSlug.Result.CertificateLog.Related.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "USABLE": .usable
            case "PENDING": .pending
            case "QUALIFIED": .qualified
            case "READ_ONLY": .readOnly
            case "RETIRED": .retired
            case "REJECTED": .rejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .usable: "USABLE"
        case .pending: "PENDING"
        case .qualified: "QUALIFIED"
        case .readOnly: "READ_ONLY"
        case .retired: "RETIRED"
        case .rejected: "REJECTED"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts32.Radar.Ct.Logs.Reply.GetLogSlug.Result.CertificateLog.Related {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case usable
        case pending
        case qualified
        case readOnly
        case retired
        case rejected
        case other(String)
    }
}

extension CloudflareContracts32.Radar.Ct.Logs.Reply.GetLogSlug.Result.CertificateLog.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "USABLE": .usable
            case "PENDING": .pending
            case "QUALIFIED": .qualified
            case "READ_ONLY": .readOnly
            case "RETIRED": .retired
            case "REJECTED": .rejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .usable: "USABLE"
        case .pending: "PENDING"
        case .qualified: "QUALIFIED"
        case .readOnly: "READ_ONLY"
        case .retired: "RETIRED"
        case .rejected: "REJECTED"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts32.Radar.Ct.Logs.Reply.GetLogSlug.Result.CertificateLog {
    public enum Api: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rfc6962
        case `static`
        case other(String)
    }
}

extension CloudflareContracts32.Radar.Ct.Logs.Reply.GetLogSlug.Result.CertificateLog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Performance: Hashable, Sendable, JSON.Coded {
        public var endpoints: [CloudflareContracts32.Radar.Ct.Logs.Reply.GetLogSlug.Result.CertificateLog.Performance.Endpoints]
        @Named("responseTime")
        public var responseTime: Double
        public var uptime: Double

        public init(endpoints: [CloudflareContracts32.Radar.Ct.Logs.Reply.GetLogSlug.Result.CertificateLog.Performance.Endpoints], responseTime: Double, uptime: Double) {
            self.endpoints = endpoints
            self.responseTime = responseTime
            self.uptime = uptime
        }
    }
}

extension CloudflareContracts32.Radar.Ct.Logs.Reply.GetLogSlug.Result.CertificateLog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Related: Hashable, Sendable, JSON.Coded {
        public var description: String
        @Named("endExclusive")
        public var endExclusive: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var slug: String
        @Named("startInclusive")
        public var startInclusive: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var state: CloudflareContracts32.Radar.Ct.Logs.Reply.GetLogSlug.Result.CertificateLog.Related.State

        public init(
            description: String,
            endExclusive: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            slug: String,
            startInclusive: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            state: CloudflareContracts32.Radar.Ct.Logs.Reply.GetLogSlug.Result.CertificateLog.Related.State
        ) {
            self.description = description
            self.endExclusive = endExclusive
            self.slug = slug
            self.startInclusive = startInclusive
            self.state = state
        }
    }
}

extension CloudflareContracts32.Radar.Ct.Logs.Reply.GetLogSlug.Result.CertificateLog {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case usable
        case pending
        case qualified
        case readOnly
        case retired
        case rejected
        case other(String)
    }
}

extension CloudflareContracts32.Radar.Ct.Logs.Reply.GetLogSlug.Result {
    @Coded(keys: .snake)
    public struct CertificateLog: Hashable, Sendable, JSON.Coded {
        public var api: CloudflareContracts32.Radar.Ct.Logs.Reply.GetLogSlug.Result.CertificateLog.Api
        @Named("avgThroughput")
        public var avgThroughput: Double
        public var description: String
        @Named("endExclusive")
        public var endExclusive: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("lastUpdate")
        public var lastUpdate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var `operator`: String
        public var related: [CloudflareContracts32.Radar.Ct.Logs.Reply.GetLogSlug.Result.CertificateLog.Related]
        public var slug: String
        @Named("startInclusive")
        public var startInclusive: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var state: CloudflareContracts32.Radar.Ct.Logs.Reply.GetLogSlug.Result.CertificateLog.State
        @Named("stateTimestamp")
        public var stateTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var url: String
        public var performance: CloudflareContracts32.Radar.Ct.Logs.Reply.GetLogSlug.Result.CertificateLog.Performance?
        @Named("submittableCertCount")
        public var submittableCertCount: String?
        @Named("submittedCertCount")
        public var submittedCertCount: String?

        public init(
            api: CloudflareContracts32.Radar.Ct.Logs.Reply.GetLogSlug.Result.CertificateLog.Api,
            avgThroughput: Double,
            description: String,
            endExclusive: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            lastUpdate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            operator: String,
            related: [CloudflareContracts32.Radar.Ct.Logs.Reply.GetLogSlug.Result.CertificateLog.Related],
            slug: String,
            startInclusive: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            state: CloudflareContracts32.Radar.Ct.Logs.Reply.GetLogSlug.Result.CertificateLog.State,
            stateTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            url: String,
            performance: CloudflareContracts32.Radar.Ct.Logs.Reply.GetLogSlug.Result.CertificateLog.Performance? = nil,
            submittableCertCount: String? = nil,
            submittedCertCount: String? = nil
        ) {
            self.api = api
            self.avgThroughput = avgThroughput
            self.description = description
            self.endExclusive = endExclusive
            self.lastUpdate = lastUpdate
            self.`operator` = `operator`
            self.related = related
            self.slug = slug
            self.startInclusive = startInclusive
            self.state = state
            self.stateTimestamp = stateTimestamp
            self.url = url
            self.performance = performance
            self.submittableCertCount = submittableCertCount
            self.submittedCertCount = submittedCertCount
        }
    }
}

extension CloudflareContracts32.Radar.Ct.Logs.Reply.GetLogSlug {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        @Named("certificateLog")
        public var certificateLog: CloudflareContracts32.Radar.Ct.Logs.Reply.GetLogSlug.Result.CertificateLog

        public init(certificateLog: CloudflareContracts32.Radar.Ct.Logs.Reply.GetLogSlug.Result.CertificateLog) {
            self.certificateLog = certificateLog
        }
    }
}

extension CloudflareContracts32.Radar.Ct {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Summary: Summary.Interface, Sendable {
        public protocol Interface {
            func get(dimension: String, _ query: CloudflareContracts32.Radar.Ct.Summary.Request.GetQuery) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Ct.Summary.Reply.Get
        }
    }
}

extension CloudflareContracts32.Radar.Ct.Summary: HTTP.Interface {}

extension CloudflareContracts32.Radar.Ct.Summary.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/ct/summary"
        \.dimension
        HTTP.Query.form(CloudflareContracts32.Radar.Ct.Summary.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts32.Radar.Ct.Summary.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts32.Radar.Ct.Summary.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts32.Radar.Ct.Summary {
    public enum Request {}
}

extension CloudflareContracts32.Radar.Ct.Summary.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var name: [String]?
        @Named("dateRange")
        public var dateRange: [String]?
        @Named("dateStart")
        public var dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("dateEnd")
        public var dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("limitPerGroup")
        public var limitPerGroup: Int64?
        public var ca: [String]?
        @Named("caOwner")
        public var caOwner: [String]?
        public var duration: [CloudflareContracts32.Radar.Ct.Summary.Request.GetQuery.Duration]?
        @Named("entryType")
        public var entryType: [CloudflareContracts32.Radar.Ct.Summary.Request.GetQuery.EntryType]?
        @Named("expirationStatus")
        public var expirationStatus: [CloudflareContracts32.Radar.Ct.Summary.Request.GetQuery.ExpirationStatus]?
        @Named("hasIps")
        public var hasIps: [Bool]?
        @Named("hasWildcards")
        public var hasWildcards: [Bool]?
        public var log: [String]?
        @Named("logApi")
        public var logApi: [CloudflareContracts32.Radar.Ct.Summary.Request.GetQuery.LogApi]?
        @Named("logOperator")
        public var logOperator: [String]?
        @Named("publicKeyAlgorithm")
        public var publicKeyAlgorithm: [CloudflareContracts32.Radar.Ct.Summary.Request.GetQuery.PublicKeyAlgorithm]?
        @Named("signatureAlgorithm")
        public var signatureAlgorithm: [CloudflareContracts32.Radar.Ct.Summary.Request.GetQuery.SignatureAlgorithm]?
        public var tld: [String]?
        @Named("validationLevel")
        public var validationLevel: [CloudflareContracts32.Radar.Ct.Summary.Request.GetQuery.ValidationLevel]?
        @Named("uniqueEntries")
        public var uniqueEntries: [CloudflareContracts32.Radar.Ct.Summary.Request.GetQuery.UniqueEntries]?
        public var normalization: CloudflareContracts32.Radar.Ct.Summary.Request.GetQuery.Normalization?
        public var format: CloudflareContracts32.Radar.Ct.Summary.Request.GetQuery.Format?

        public init(
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            limitPerGroup: Int64? = nil,
            ca: [String]? = nil,
            caOwner: [String]? = nil,
            duration: [CloudflareContracts32.Radar.Ct.Summary.Request.GetQuery.Duration]? = nil,
            entryType: [CloudflareContracts32.Radar.Ct.Summary.Request.GetQuery.EntryType]? = nil,
            expirationStatus: [CloudflareContracts32.Radar.Ct.Summary.Request.GetQuery.ExpirationStatus]? = nil,
            hasIps: [Bool]? = nil,
            hasWildcards: [Bool]? = nil,
            log: [String]? = nil,
            logApi: [CloudflareContracts32.Radar.Ct.Summary.Request.GetQuery.LogApi]? = nil,
            logOperator: [String]? = nil,
            publicKeyAlgorithm: [CloudflareContracts32.Radar.Ct.Summary.Request.GetQuery.PublicKeyAlgorithm]? = nil,
            signatureAlgorithm: [CloudflareContracts32.Radar.Ct.Summary.Request.GetQuery.SignatureAlgorithm]? = nil,
            tld: [String]? = nil,
            validationLevel: [CloudflareContracts32.Radar.Ct.Summary.Request.GetQuery.ValidationLevel]? = nil,
            uniqueEntries: [CloudflareContracts32.Radar.Ct.Summary.Request.GetQuery.UniqueEntries]? = nil,
            normalization: CloudflareContracts32.Radar.Ct.Summary.Request.GetQuery.Normalization? = nil,
            format: CloudflareContracts32.Radar.Ct.Summary.Request.GetQuery.Format? = nil
        ) {
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.limitPerGroup = limitPerGroup
            self.ca = ca
            self.caOwner = caOwner
            self.duration = duration
            self.entryType = entryType
            self.expirationStatus = expirationStatus
            self.hasIps = hasIps
            self.hasWildcards = hasWildcards
            self.log = log
            self.logApi = logApi
            self.logOperator = logOperator
            self.publicKeyAlgorithm = publicKeyAlgorithm
            self.signatureAlgorithm = signatureAlgorithm
            self.tld = tld
            self.validationLevel = validationLevel
            self.uniqueEntries = uniqueEntries
            self.normalization = normalization
            self.format = format
        }
    }
}

extension CloudflareContracts32.Radar.Ct.Summary {
    public enum Reply {}
}

extension CloudflareContracts32.Radar.Ct.Summary.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts32.Radar.Ct.Summary.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts32.Radar.Ct.Summary.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts32.Radar.Ct.Summary.Request.GetQuery.Duration {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Ct.Summary.Request.GetQuery.EntryType {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Ct.Summary.Request.GetQuery.ExpirationStatus {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Ct.Summary.Request.GetQuery.LogApi {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Ct.Summary.Request.GetQuery.PublicKeyAlgorithm {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Ct.Summary.Request.GetQuery.SignatureAlgorithm {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Ct.Summary.Request.GetQuery.ValidationLevel {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Ct.Summary.Request.GetQuery.UniqueEntries {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Ct.Summary.Request.GetQuery.Normalization {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Ct.Summary.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Ct.Summary.Request.GetQuery {
    public enum Duration: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case lte3D = "LTE_3D"
        case gt3DLte7D = "GT_3D_LTE_7D"
        case gt7DLte10D = "GT_7D_LTE_10D"
        case gt10DLte47D = "GT_10D_LTE_47D"
        case gt47DLte100D = "GT_47D_LTE_100D"
        case gt100DLte200D = "GT_100D_LTE_200D"
        case gt200D = "GT_200D"
    }
}

extension CloudflareContracts32.Radar.Ct.Summary.Request.GetQuery {
    public enum EntryType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case precertificate = "PRECERTIFICATE"
        case certificate = "CERTIFICATE"
    }
}

extension CloudflareContracts32.Radar.Ct.Summary.Request.GetQuery {
    public enum ExpirationStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case expired = "EXPIRED"
        case valid = "VALID"
    }
}

extension CloudflareContracts32.Radar.Ct.Summary.Request.GetQuery {
    public enum LogApi: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case rfc6962 = "RFC6962"
        case `static` = "STATIC"
    }
}

extension CloudflareContracts32.Radar.Ct.Summary.Request.GetQuery {
    public enum PublicKeyAlgorithm: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case dsa = "DSA"
        case ecdsa = "ECDSA"
        case rsa = "RSA"
    }
}

extension CloudflareContracts32.Radar.Ct.Summary.Request.GetQuery {
    public enum SignatureAlgorithm: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case dsaSha1 = "DSA_SHA_1"
        case dsaSha256 = "DSA_SHA_256"
        case ecdsaSha1 = "ECDSA_SHA_1"
        case ecdsaSha256 = "ECDSA_SHA_256"
        case ecdsaSha384 = "ECDSA_SHA_384"
        case ecdsaSha512 = "ECDSA_SHA_512"
        case pssSha256 = "PSS_SHA_256"
        case pssSha384 = "PSS_SHA_384"
        case pssSha512 = "PSS_SHA_512"
        case rsaMd2 = "RSA_MD2"
        case rsaMd5 = "RSA_MD5"
        case rsaSha1 = "RSA_SHA_1"
        case rsaSha256 = "RSA_SHA_256"
        case rsaSha384 = "RSA_SHA_384"
        case rsaSha512 = "RSA_SHA_512"
    }
}

extension CloudflareContracts32.Radar.Ct.Summary.Request.GetQuery {
    public enum ValidationLevel: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case domain = "DOMAIN"
        case organization = "ORGANIZATION"
        case extended = "EXTENDED"
    }
}

extension CloudflareContracts32.Radar.Ct.Summary.Request.GetQuery {
    public enum UniqueEntries: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension CloudflareContracts32.Radar.Ct.Summary.Request.GetQuery {
    public enum Normalization: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case rawValues = "RAW_VALUES"
        case percentage = "PERCENTAGE"
    }
}

extension CloudflareContracts32.Radar.Ct.Summary.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts32.Radar.Ct.Summary.Reply.Get.Result.Summary0 {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["gt_31d_lte_91d", "gt_121d", "lte_3d", "gt_91d_lte_121d", "gt_16d_lte_31d", "gt_3d_lte_16d"]) {
                    return .gt121D(try CloudflareContracts32.Radar.Ct.Summary.Reply.Get.Result.Summary0.Gt121D.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["domain", "organization", "unknown", "extended"]) {
                    return .domain(try CloudflareContracts32.Radar.Ct.Summary.Reply.Get.Result.Summary0.Domain.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["RSA", "ECDSA", "DSA"]) { return .dsa(try CloudflareContracts32.Radar.Ct.Summary.Reply.Get.Result.Summary0.Dsa.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["rfc6962", "static"]) {
                    return .rfc6962(try CloudflareContracts32.Radar.Ct.Summary.Reply.Get.Result.Summary0.Rfc6962.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["CERTIFICATE", "PRECERTIFICATE"]) {
                    return .certificate(try CloudflareContracts32.Radar.Ct.Summary.Reply.Get.Result.Summary0.Certificate.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["VALID", "EXPIRED"]) {
                    return .expired(try CloudflareContracts32.Radar.Ct.Summary.Reply.Get.Result.Summary0.Expired.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["POSITIVE", "NEGATIVE"]) {
                    return .negative(try CloudflareContracts32.Radar.Ct.Summary.Reply.Get.Result.Summary0.Negative.coder.parse(json: json))
                }
                if json.isObject { return .object(try JSON.Dictionary(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try JSON.Dictionary(String.coder).json(value)
                case .rfc6962(let value): try CloudflareContracts32.Radar.Ct.Summary.Reply.Get.Result.Summary0.Rfc6962.coder.json(value)
                case .gt121D(let value): try CloudflareContracts32.Radar.Ct.Summary.Reply.Get.Result.Summary0.Gt121D.coder.json(value)
                case .certificate(let value): try CloudflareContracts32.Radar.Ct.Summary.Reply.Get.Result.Summary0.Certificate.coder.json(value)
                case .expired(let value): try CloudflareContracts32.Radar.Ct.Summary.Reply.Get.Result.Summary0.Expired.coder.json(value)
                case .negative(let value): try CloudflareContracts32.Radar.Ct.Summary.Reply.Get.Result.Summary0.Negative.coder.json(value)
                case .dsa(let value): try CloudflareContracts32.Radar.Ct.Summary.Reply.Get.Result.Summary0.Dsa.coder.json(value)
                case .domain(let value): try CloudflareContracts32.Radar.Ct.Summary.Reply.Get.Result.Summary0.Domain.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts32.Radar.Ct.Summary.Reply.Get.Result.Summary0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rfc6962: Hashable, Sendable, JSON.Coded {
        public var rfc6962: String
        public var `static`: String

        public init(rfc6962: String, static: String) {
            self.rfc6962 = rfc6962
            self.`static` = `static`
        }
    }
}

extension CloudflareContracts32.Radar.Ct.Summary.Reply.Get.Result.Summary0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Gt121D: Hashable, Sendable, JSON.Coded {
        @Named("gt_121d")
        public var gt121D: String
        @Named("gt_16d_lte_31d")
        public var gt16DLte31D: String
        @Named("gt_31d_lte_91d")
        public var gt31DLte91D: String
        @Named("gt_3d_lte_16d")
        public var gt3DLte16D: String
        @Named("gt_91d_lte_121d")
        public var gt91DLte121D: String
        @Named("lte_3d")
        public var lte3D: String

        public init(gt121D: String, gt16DLte31D: String, gt31DLte91D: String, gt3DLte16D: String, gt91DLte121D: String, lte3D: String) {
            self.gt121D = gt121D
            self.gt16DLte31D = gt16DLte31D
            self.gt31DLte91D = gt31DLte91D
            self.gt3DLte16D = gt3DLte16D
            self.gt91DLte121D = gt91DLte121D
            self.lte3D = lte3D
        }
    }
}

extension CloudflareContracts32.Radar.Ct.Summary.Reply.Get.Result.Summary0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Certificate: Hashable, Sendable, JSON.Coded {
        @Named("CERTIFICATE")
        public var certificate: String
        @Named("PRECERTIFICATE")
        public var precertificate: String

        public init(certificate: String, precertificate: String) {
            self.certificate = certificate
            self.precertificate = precertificate
        }
    }
}

extension CloudflareContracts32.Radar.Ct.Summary.Reply.Get.Result.Summary0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Expired: Hashable, Sendable, JSON.Coded {
        @Named("EXPIRED")
        public var expired: String
        @Named("VALID")
        public var valid: String

        public init(expired: String, valid: String) {
            self.expired = expired
            self.valid = valid
        }
    }
}

extension CloudflareContracts32.Radar.Ct.Summary.Reply.Get.Result.Summary0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Negative: Hashable, Sendable, JSON.Coded {
        @Named("NEGATIVE")
        public var negative: String
        @Named("POSITIVE")
        public var positive: String

        public init(negative: String, positive: String) {
            self.negative = negative
            self.positive = positive
        }
    }
}

extension CloudflareContracts32.Radar.Ct.Summary.Reply.Get.Result.Summary0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Dsa: Hashable, Sendable, JSON.Coded {
        @Named("DSA")
        public var dsa: String
        @Named("ECDSA")
        public var ecdsa: String
        @Named("RSA")
        public var rsa: String

        public init(dsa: String, ecdsa: String, rsa: String) {
            self.dsa = dsa
            self.ecdsa = ecdsa
            self.rsa = rsa
        }
    }
}

extension CloudflareContracts32.Radar.Ct.Summary.Reply.Get.Result.Summary0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Domain: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public var extended: String
        public var organization: String
        public var unknown: String

        public init(domain: String, extended: String, organization: String, unknown: String) {
            self.domain = domain
            self.extended = extended
            self.organization = organization
            self.unknown = unknown
        }
    }
}

extension CloudflareContracts32.Radar.Ct.Summary.Reply.Get.Result {
    public enum Summary0: Hashable, Sendable, JSON.Coded {
        indirect case object([String: String])
        indirect case rfc6962(CloudflareContracts32.Radar.Ct.Summary.Reply.Get.Result.Summary0.Rfc6962)
        indirect case gt121D(CloudflareContracts32.Radar.Ct.Summary.Reply.Get.Result.Summary0.Gt121D)
        indirect case certificate(CloudflareContracts32.Radar.Ct.Summary.Reply.Get.Result.Summary0.Certificate)
        indirect case expired(CloudflareContracts32.Radar.Ct.Summary.Reply.Get.Result.Summary0.Expired)
        indirect case negative(CloudflareContracts32.Radar.Ct.Summary.Reply.Get.Result.Summary0.Negative)
        indirect case dsa(CloudflareContracts32.Radar.Ct.Summary.Reply.Get.Result.Summary0.Dsa)
        indirect case domain(CloudflareContracts32.Radar.Ct.Summary.Reply.Get.Result.Summary0.Domain)
        case other(JSON)
    }
}

extension CloudflareContracts32.Radar.Ct.Summary.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta4
        @Named("summary_0")
        public var summary0: CloudflareContracts32.Radar.Ct.Summary.Reply.Get.Result.Summary0

        public init(meta: Cloudflare.Meta4, summary0: CloudflareContracts32.Radar.Ct.Summary.Reply.Get.Result.Summary0) {
            self.meta = meta
            self.summary0 = summary0
        }
    }
}
