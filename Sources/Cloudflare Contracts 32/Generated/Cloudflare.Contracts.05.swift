public import Cloudflare_Namespace
public import Cloudflare_Types
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router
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

extension CloudflareContracts32.Radar {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bots: Bots.Interface, Sendable {
        public protocol Interface {
            var crawlers: CloudflareContracts32.Radar.Bots.Crawlers { get }
            var summary: CloudflareContracts32.Radar.Bots.Summary { get }
            var timeseries: CloudflareContracts32.Radar.Bots.Timeseries { get }
            var timeseriesGroups: CloudflareContracts32.Radar.Bots.TimeseriesGroups { get }
            func get(_ query: CloudflareContracts32.Radar.Bots.Request.GetQuery) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Bots.Reply.GetQuery
            func get(botSlug: String, _ query: CloudflareContracts32.Radar.Bots.Request.GetBotSlugQuery) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Bots.Reply.GetBotSlug
        }
    }
}

extension CloudflareContracts32.Radar.Bots: HTTP.Interface {}

extension CloudflareContracts32.Radar.Bots.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/bots"
        HTTP.Query.form(CloudflareContracts32.Radar.Bots.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts32.Radar.Bots.Reply.GetQuery.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts32.Radar.Bots.Reply.GetQuery.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts32.Radar.Bots.GetBotSlug: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/radar/bots/timeseries")
        "client/v4/radar/bots"
        \.botSlug
        HTTP.Query.form(CloudflareContracts32.Radar.Bots.Request.GetBotSlugQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts32.Radar.Bots.Reply.GetBotSlug.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts32.Radar.Bots.Reply.GetBotSlug.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts32.Radar.Bots {
    public enum Request {}
}

extension CloudflareContracts32.Radar.Bots.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var offset: Int64?
        @Named("botCategory")
        public var botCategory: CloudflareContracts32.Radar.Bots.Request.GetQuery.BotCategory?
        @Named("botOperator")
        public var botOperator: String?
        public var kind: CloudflareContracts32.Radar.Bots.Request.GetQuery.Kind?
        @Named("botVerificationStatus")
        public var botVerificationStatus: String?
        public var format: CloudflareContracts32.Radar.Bots.Request.GetQuery.Format?

        public init(
            limit: Int64? = nil,
            offset: Int64? = nil,
            botCategory: CloudflareContracts32.Radar.Bots.Request.GetQuery.BotCategory? = nil,
            botOperator: String? = nil,
            kind: CloudflareContracts32.Radar.Bots.Request.GetQuery.Kind? = nil,
            botVerificationStatus: String? = nil,
            format: CloudflareContracts32.Radar.Bots.Request.GetQuery.Format? = nil
        ) {
            self.limit = limit
            self.offset = offset
            self.botCategory = botCategory
            self.botOperator = botOperator
            self.kind = kind
            self.botVerificationStatus = botVerificationStatus
            self.format = format
        }
    }
}

extension CloudflareContracts32.Radar.Bots.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetBotSlugQuery: Hashable, Sendable, Form.Coded {
        public var format: CloudflareContracts32.Radar.Bots.Request.GetBotSlugQuery.Format?

        public init(format: CloudflareContracts32.Radar.Bots.Request.GetBotSlugQuery.Format? = nil) {
            self.format = format
        }
    }
}

extension CloudflareContracts32.Radar.Bots {
    public enum Reply {}
}

extension CloudflareContracts32.Radar.Bots.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts32.Radar.Bots.Reply.GetQuery.Result
        public var success: Bool

        public init(result: CloudflareContracts32.Radar.Bots.Reply.GetQuery.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts32.Radar.Bots.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetBotSlug: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts32.Radar.Bots.Reply.GetBotSlug.Result
        public var success: Bool

        public init(result: CloudflareContracts32.Radar.Bots.Reply.GetBotSlug.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts32.Radar.Bots.Request.GetQuery.BotCategory {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Bots.Request.GetQuery.Kind {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Bots.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Bots.Request.GetQuery {
    public enum BotCategory: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case academicResearch = "ACADEMIC_RESEARCH"
        case advertisingAndMarketing = "ADVERTISING_AND_MARKETING"
        case aiAssistant = "AI_ASSISTANT"
        case aiCrawler = "AI_CRAWLER"
        case commerce = "COMMERCE"
        case feedFetcher = "FEED_FETCHER"
        case monitoringAndAnalytics = "MONITORING_AND_ANALYTICS"
        case other = "OTHER"
        case pagePreview = "PAGE_PREVIEW"
        case searchEngineCrawler = "SEARCH_ENGINE_CRAWLER"
        case searchEngineOptimization = "SEARCH_ENGINE_OPTIMIZATION"
        case security = "SECURITY"
        case accessibility = "ACCESSIBILITY"
        case aggregator = "AGGREGATOR"
        case aiSearch = "AI_SEARCH"
        case archiver = "ARCHIVER"
        case socialMediaMarketing = "SOCIAL_MEDIA_MARKETING"
        case webhooks = "WEBHOOKS"
    }
}

extension CloudflareContracts32.Radar.Bots.Request.GetQuery {
    public enum Kind: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case agent = "AGENT"
        case bot = "BOT"
    }
}

extension CloudflareContracts32.Radar.Bots.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts32.Radar.Bots.Reply.GetQuery.Result {
    @Coded(keys: .snake)
    public struct Bots: Hashable, Sendable, JSON.Coded {
        public var categories: [String]
        public var category: String
        public var description: String
        public var kind: String
        public var name: String
        public var `operator`: String
        public var slug: String
        @Named("userAgentPatterns")
        public var userAgentPatterns: [String]
        @Named("accessLevel")
        public var accessLevel: String?
        @Named("contentUse")
        public var contentUse: String?

        public init(
            categories: [String],
            category: String,
            description: String,
            kind: String,
            name: String,
            operator: String,
            slug: String,
            userAgentPatterns: [String],
            accessLevel: String? = nil,
            contentUse: String? = nil
        ) {
            self.categories = categories
            self.category = category
            self.description = description
            self.kind = kind
            self.name = name
            self.`operator` = `operator`
            self.slug = slug
            self.userAgentPatterns = userAgentPatterns
            self.accessLevel = accessLevel
            self.contentUse = contentUse
        }
    }
}

extension CloudflareContracts32.Radar.Bots.Reply.GetQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var bots: [CloudflareContracts32.Radar.Bots.Reply.GetQuery.Result.Bots]

        public init(bots: [CloudflareContracts32.Radar.Bots.Reply.GetQuery.Result.Bots]) {
            self.bots = bots
        }
    }
}

extension CloudflareContracts32.Radar.Bots.Request.GetBotSlugQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Bots.Request.GetBotSlugQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts32.Radar.Bots.Reply.GetBotSlug.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Bot: Hashable, Sendable, JSON.Coded {
        public var categories: [String]
        public var category: String
        public var description: String
        public var kind: String
        public var name: String
        public var `operator`: String
        @Named("operatorUrl")
        public var operatorUrl: String
        public var slug: String
        @Named("userAgentPatterns")
        public var userAgentPatterns: [String]
        @Named("userAgents")
        public var userAgents: [String]
        @Named("accessLevel")
        public var accessLevel: String?
        @Named("contentUse")
        public var contentUse: String?
        @Named("documentationUrl")
        public var documentationUrl: String?
        @Named("operatorWebsiteUrl")
        public var operatorWebsiteUrl: String?
        @Named("signatureAgentUrl")
        public var signatureAgentUrl: String?

        public init(
            categories: [String],
            category: String,
            description: String,
            kind: String,
            name: String,
            operator: String,
            operatorUrl: String,
            slug: String,
            userAgentPatterns: [String],
            userAgents: [String],
            accessLevel: String? = nil,
            contentUse: String? = nil,
            documentationUrl: String? = nil,
            operatorWebsiteUrl: String? = nil,
            signatureAgentUrl: String? = nil
        ) {
            self.categories = categories
            self.category = category
            self.description = description
            self.kind = kind
            self.name = name
            self.`operator` = `operator`
            self.operatorUrl = operatorUrl
            self.slug = slug
            self.userAgentPatterns = userAgentPatterns
            self.userAgents = userAgents
            self.accessLevel = accessLevel
            self.contentUse = contentUse
            self.documentationUrl = documentationUrl
            self.operatorWebsiteUrl = operatorWebsiteUrl
            self.signatureAgentUrl = signatureAgentUrl
        }
    }
}

extension CloudflareContracts32.Radar.Bots.Reply.GetBotSlug {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var bot: CloudflareContracts32.Radar.Bots.Reply.GetBotSlug.Result.Bot

        public init(bot: CloudflareContracts32.Radar.Bots.Reply.GetBotSlug.Result.Bot) {
            self.bot = bot
        }
    }
}

extension CloudflareContracts32.Radar.Ct {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Authorities: Authorities.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts32.Radar.Ct.Authorities.Request.GetQuery) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Ct.Authorities.Reply.GetQuery
            func get(
                caSlug: String,
                _ query: CloudflareContracts32.Radar.Ct.Authorities.Request.GetCaSlugQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Ct.Authorities.Reply.GetCaSlug
        }
    }
}

extension CloudflareContracts32.Radar.Ct.Authorities: HTTP.Interface {}

extension CloudflareContracts32.Radar.Ct.Authorities.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/ct/authorities"
        HTTP.Query.form(CloudflareContracts32.Radar.Ct.Authorities.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts32.Radar.Ct.Authorities.Reply.GetQuery.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts32.Radar.Ct.Authorities.Reply.GetQuery.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts32.Radar.Ct.Authorities.GetCaSlug: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/ct/authorities"
        \.caSlug
        HTTP.Query.form(CloudflareContracts32.Radar.Ct.Authorities.Request.GetCaSlugQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts32.Radar.Ct.Authorities.Reply.GetCaSlug.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts32.Radar.Ct.Authorities.Reply.GetCaSlug.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts32.Radar.Ct.Authorities {
    public enum Request {}
}

extension CloudflareContracts32.Radar.Ct.Authorities.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var offset: Int64?
        public var format: CloudflareContracts32.Radar.Ct.Authorities.Request.GetQuery.Format?

        public init(limit: Int64? = nil, offset: Int64? = nil, format: CloudflareContracts32.Radar.Ct.Authorities.Request.GetQuery.Format? = nil) {
            self.limit = limit
            self.offset = offset
            self.format = format
        }
    }
}

extension CloudflareContracts32.Radar.Ct.Authorities.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetCaSlugQuery: Hashable, Sendable, Form.Coded {
        public var format: CloudflareContracts32.Radar.Ct.Authorities.Request.GetCaSlugQuery.Format?

        public init(format: CloudflareContracts32.Radar.Ct.Authorities.Request.GetCaSlugQuery.Format? = nil) {
            self.format = format
        }
    }
}

extension CloudflareContracts32.Radar.Ct.Authorities {
    public enum Reply {}
}

extension CloudflareContracts32.Radar.Ct.Authorities.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts32.Radar.Ct.Authorities.Reply.GetQuery.Result
        public var success: Bool

        public init(result: CloudflareContracts32.Radar.Ct.Authorities.Reply.GetQuery.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts32.Radar.Ct.Authorities.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetCaSlug: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts32.Radar.Ct.Authorities.Reply.GetCaSlug.Result
        public var success: Bool

        public init(result: CloudflareContracts32.Radar.Ct.Authorities.Reply.GetCaSlug.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts32.Radar.Ct.Authorities.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Ct.Authorities.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts32.Radar.Ct.Authorities.Reply.GetQuery.Result.CertificateAuthorities.CertificateRecordType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ROOT_CERTIFICATE": .rootCertificate
            case "INTERMEDIATE_CERTIFICATE": .intermediateCertificate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rootCertificate: "ROOT_CERTIFICATE"
        case .intermediateCertificate: "INTERMEDIATE_CERTIFICATE"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts32.Radar.Ct.Authorities.Reply.GetQuery.Result.CertificateAuthorities.RevocationStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NOT_REVOKED": .notRevoked
            case "REVOKED": .revoked
            case "PARENT_CERT_REVOKED": .parentCertRevoked
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .notRevoked: "NOT_REVOKED"
        case .revoked: "REVOKED"
        case .parentCertRevoked: "PARENT_CERT_REVOKED"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts32.Radar.Ct.Authorities.Reply.GetQuery.Result.CertificateAuthorities {
    public enum CertificateRecordType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rootCertificate
        case intermediateCertificate
        case other(String)
    }
}

extension CloudflareContracts32.Radar.Ct.Authorities.Reply.GetQuery.Result.CertificateAuthorities {
    public enum RevocationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notRevoked
        case revoked
        case parentCertRevoked
        case other(String)
    }
}

extension CloudflareContracts32.Radar.Ct.Authorities.Reply.GetQuery.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CertificateAuthorities: Hashable, Sendable, JSON.Coded {
        @Named("certificateRecordType")
        public var certificateRecordType: CloudflareContracts32.Radar.Ct.Authorities.Reply.GetQuery.Result.CertificateAuthorities.CertificateRecordType
        public var country: String
        @Named("countryName")
        public var countryName: String
        public var name: String
        public var owner: String
        @Named("parentName")
        public var parentName: String
        @Named("parentSha256Fingerprint")
        public var parentSha256Fingerprint: String
        @Named("revocationStatus")
        public var revocationStatus: CloudflareContracts32.Radar.Ct.Authorities.Reply.GetQuery.Result.CertificateAuthorities.RevocationStatus
        @Named("sha256Fingerprint")
        public var sha256Fingerprint: String

        public init(
            certificateRecordType: CloudflareContracts32.Radar.Ct.Authorities.Reply.GetQuery.Result.CertificateAuthorities.CertificateRecordType,
            country: String,
            countryName: String,
            name: String,
            owner: String,
            parentName: String,
            parentSha256Fingerprint: String,
            revocationStatus: CloudflareContracts32.Radar.Ct.Authorities.Reply.GetQuery.Result.CertificateAuthorities.RevocationStatus,
            sha256Fingerprint: String
        ) {
            self.certificateRecordType = certificateRecordType
            self.country = country
            self.countryName = countryName
            self.name = name
            self.owner = owner
            self.parentName = parentName
            self.parentSha256Fingerprint = parentSha256Fingerprint
            self.revocationStatus = revocationStatus
            self.sha256Fingerprint = sha256Fingerprint
        }
    }
}

extension CloudflareContracts32.Radar.Ct.Authorities.Reply.GetQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        @Named("certificateAuthorities")
        public var certificateAuthorities: [CloudflareContracts32.Radar.Ct.Authorities.Reply.GetQuery.Result.CertificateAuthorities]

        public init(certificateAuthorities: [CloudflareContracts32.Radar.Ct.Authorities.Reply.GetQuery.Result.CertificateAuthorities]) {
            self.certificateAuthorities = certificateAuthorities
        }
    }
}

extension CloudflareContracts32.Radar.Ct.Authorities.Request.GetCaSlugQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Ct.Authorities.Request.GetCaSlugQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts32.Radar.Ct.Authorities.Reply.GetCaSlug.Result.CertificateAuthority.AppleStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INCLUDED": .included
            case "NOT_YET_INCLUDED": .notYetIncluded
            case "NOT_INCLUDED": .notIncluded
            case "NOT_BEFORE": .notBefore
            case "REMOVED": .removed
            case "DISABLED": .disabled
            case "BLOCKED": .blocked
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .included: "INCLUDED"
        case .notYetIncluded: "NOT_YET_INCLUDED"
        case .notIncluded: "NOT_INCLUDED"
        case .notBefore: "NOT_BEFORE"
        case .removed: "REMOVED"
        case .disabled: "DISABLED"
        case .blocked: "BLOCKED"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts32.Radar.Ct.Authorities.Reply.GetCaSlug.Result.CertificateAuthority.CertificateRecordType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ROOT_CERTIFICATE": .rootCertificate
            case "INTERMEDIATE_CERTIFICATE": .intermediateCertificate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rootCertificate: "ROOT_CERTIFICATE"
        case .intermediateCertificate: "INTERMEDIATE_CERTIFICATE"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts32.Radar.Ct.Authorities.Reply.GetCaSlug.Result.CertificateAuthority.ChromeStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INCLUDED": .included
            case "NOT_YET_INCLUDED": .notYetIncluded
            case "NOT_INCLUDED": .notIncluded
            case "NOT_BEFORE": .notBefore
            case "REMOVED": .removed
            case "DISABLED": .disabled
            case "BLOCKED": .blocked
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .included: "INCLUDED"
        case .notYetIncluded: "NOT_YET_INCLUDED"
        case .notIncluded: "NOT_INCLUDED"
        case .notBefore: "NOT_BEFORE"
        case .removed: "REMOVED"
        case .disabled: "DISABLED"
        case .blocked: "BLOCKED"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts32.Radar.Ct.Authorities.Reply.GetCaSlug.Result.CertificateAuthority.MicrosoftStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INCLUDED": .included
            case "NOT_YET_INCLUDED": .notYetIncluded
            case "NOT_INCLUDED": .notIncluded
            case "NOT_BEFORE": .notBefore
            case "REMOVED": .removed
            case "DISABLED": .disabled
            case "BLOCKED": .blocked
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .included: "INCLUDED"
        case .notYetIncluded: "NOT_YET_INCLUDED"
        case .notIncluded: "NOT_INCLUDED"
        case .notBefore: "NOT_BEFORE"
        case .removed: "REMOVED"
        case .disabled: "DISABLED"
        case .blocked: "BLOCKED"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts32.Radar.Ct.Authorities.Reply.GetCaSlug.Result.CertificateAuthority.MozillaStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INCLUDED": .included
            case "NOT_YET_INCLUDED": .notYetIncluded
            case "NOT_INCLUDED": .notIncluded
            case "NOT_BEFORE": .notBefore
            case "REMOVED": .removed
            case "DISABLED": .disabled
            case "BLOCKED": .blocked
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .included: "INCLUDED"
        case .notYetIncluded: "NOT_YET_INCLUDED"
        case .notIncluded: "NOT_INCLUDED"
        case .notBefore: "NOT_BEFORE"
        case .removed: "REMOVED"
        case .disabled: "DISABLED"
        case .blocked: "BLOCKED"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts32.Radar.Ct.Authorities.Reply.GetCaSlug.Result.CertificateAuthority.Related.CertificateRecordType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ROOT_CERTIFICATE": .rootCertificate
            case "INTERMEDIATE_CERTIFICATE": .intermediateCertificate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rootCertificate: "ROOT_CERTIFICATE"
        case .intermediateCertificate: "INTERMEDIATE_CERTIFICATE"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts32.Radar.Ct.Authorities.Reply.GetCaSlug.Result.CertificateAuthority.Related.RevocationStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NOT_REVOKED": .notRevoked
            case "REVOKED": .revoked
            case "PARENT_CERT_REVOKED": .parentCertRevoked
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .notRevoked: "NOT_REVOKED"
        case .revoked: "REVOKED"
        case .parentCertRevoked: "PARENT_CERT_REVOKED"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts32.Radar.Ct.Authorities.Reply.GetCaSlug.Result.CertificateAuthority.Related {
    public enum CertificateRecordType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rootCertificate
        case intermediateCertificate
        case other(String)
    }
}

extension CloudflareContracts32.Radar.Ct.Authorities.Reply.GetCaSlug.Result.CertificateAuthority.Related {
    public enum RevocationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notRevoked
        case revoked
        case parentCertRevoked
        case other(String)
    }
}

extension CloudflareContracts32.Radar.Ct.Authorities.Reply.GetCaSlug.Result.CertificateAuthority.RevocationStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NOT_REVOKED": .notRevoked
            case "REVOKED": .revoked
            case "PARENT_CERT_REVOKED": .parentCertRevoked
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .notRevoked: "NOT_REVOKED"
        case .revoked: "REVOKED"
        case .parentCertRevoked: "PARENT_CERT_REVOKED"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts32.Radar.Ct.Authorities.Reply.GetCaSlug.Result.CertificateAuthority {
    public enum AppleStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case included
        case notYetIncluded
        case notIncluded
        case notBefore
        case removed
        case disabled
        case blocked
        case other(String)
    }
}

extension CloudflareContracts32.Radar.Ct.Authorities.Reply.GetCaSlug.Result.CertificateAuthority {
    public enum CertificateRecordType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rootCertificate
        case intermediateCertificate
        case other(String)
    }
}

extension CloudflareContracts32.Radar.Ct.Authorities.Reply.GetCaSlug.Result.CertificateAuthority {
    public enum ChromeStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case included
        case notYetIncluded
        case notIncluded
        case notBefore
        case removed
        case disabled
        case blocked
        case other(String)
    }
}

extension CloudflareContracts32.Radar.Ct.Authorities.Reply.GetCaSlug.Result.CertificateAuthority {
    public enum MicrosoftStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case included
        case notYetIncluded
        case notIncluded
        case notBefore
        case removed
        case disabled
        case blocked
        case other(String)
    }
}

extension CloudflareContracts32.Radar.Ct.Authorities.Reply.GetCaSlug.Result.CertificateAuthority {
    public enum MozillaStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case included
        case notYetIncluded
        case notIncluded
        case notBefore
        case removed
        case disabled
        case blocked
        case other(String)
    }
}

extension CloudflareContracts32.Radar.Ct.Authorities.Reply.GetCaSlug.Result.CertificateAuthority {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Related: Hashable, Sendable, JSON.Coded {
        @Named("certificateRecordType")
        public var certificateRecordType: CloudflareContracts32.Radar.Ct.Authorities.Reply.GetCaSlug.Result.CertificateAuthority.Related.CertificateRecordType
        public var name: String
        @Named("revocationStatus")
        public var revocationStatus: CloudflareContracts32.Radar.Ct.Authorities.Reply.GetCaSlug.Result.CertificateAuthority.Related.RevocationStatus
        @Named("sha256Fingerprint")
        public var sha256Fingerprint: String

        public init(
            certificateRecordType: CloudflareContracts32.Radar.Ct.Authorities.Reply.GetCaSlug.Result.CertificateAuthority.Related.CertificateRecordType,
            name: String,
            revocationStatus: CloudflareContracts32.Radar.Ct.Authorities.Reply.GetCaSlug.Result.CertificateAuthority.Related.RevocationStatus,
            sha256Fingerprint: String
        ) {
            self.certificateRecordType = certificateRecordType
            self.name = name
            self.revocationStatus = revocationStatus
            self.sha256Fingerprint = sha256Fingerprint
        }
    }
}

extension CloudflareContracts32.Radar.Ct.Authorities.Reply.GetCaSlug.Result.CertificateAuthority {
    public enum RevocationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notRevoked
        case revoked
        case parentCertRevoked
        case other(String)
    }
}

extension CloudflareContracts32.Radar.Ct.Authorities.Reply.GetCaSlug.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CertificateAuthority: Hashable, Sendable, JSON.Coded {
        @Named("appleStatus")
        public var appleStatus: CloudflareContracts32.Radar.Ct.Authorities.Reply.GetCaSlug.Result.CertificateAuthority.AppleStatus
        @Named("authorityKeyIdentifier")
        public var authorityKeyIdentifier: String
        @Named("certificateRecordType")
        public var certificateRecordType: CloudflareContracts32.Radar.Ct.Authorities.Reply.GetCaSlug.Result.CertificateAuthority.CertificateRecordType
        @Named("chromeStatus")
        public var chromeStatus: CloudflareContracts32.Radar.Ct.Authorities.Reply.GetCaSlug.Result.CertificateAuthority.ChromeStatus
        public var country: String
        @Named("countryName")
        public var countryName: String
        @Named("microsoftStatus")
        public var microsoftStatus: CloudflareContracts32.Radar.Ct.Authorities.Reply.GetCaSlug.Result.CertificateAuthority.MicrosoftStatus
        @Named("mozillaStatus")
        public var mozillaStatus: CloudflareContracts32.Radar.Ct.Authorities.Reply.GetCaSlug.Result.CertificateAuthority.MozillaStatus
        public var name: String
        public var owner: String
        @Named("parentName")
        public var parentName: String
        @Named("parentSha256Fingerprint")
        public var parentSha256Fingerprint: String
        public var related: [CloudflareContracts32.Radar.Ct.Authorities.Reply.GetCaSlug.Result.CertificateAuthority.Related]
        @Named("revocationStatus")
        public var revocationStatus: CloudflareContracts32.Radar.Ct.Authorities.Reply.GetCaSlug.Result.CertificateAuthority.RevocationStatus
        @Named("sha256Fingerprint")
        public var sha256Fingerprint: String
        @Named("subjectKeyIdentifier")
        public var subjectKeyIdentifier: String
        @Named("validFrom")
        public var validFrom: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("validTo")
        public var validTo: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>

        public init(
            appleStatus: CloudflareContracts32.Radar.Ct.Authorities.Reply.GetCaSlug.Result.CertificateAuthority.AppleStatus,
            authorityKeyIdentifier: String,
            certificateRecordType: CloudflareContracts32.Radar.Ct.Authorities.Reply.GetCaSlug.Result.CertificateAuthority.CertificateRecordType,
            chromeStatus: CloudflareContracts32.Radar.Ct.Authorities.Reply.GetCaSlug.Result.CertificateAuthority.ChromeStatus,
            country: String,
            countryName: String,
            microsoftStatus: CloudflareContracts32.Radar.Ct.Authorities.Reply.GetCaSlug.Result.CertificateAuthority.MicrosoftStatus,
            mozillaStatus: CloudflareContracts32.Radar.Ct.Authorities.Reply.GetCaSlug.Result.CertificateAuthority.MozillaStatus,
            name: String,
            owner: String,
            parentName: String,
            parentSha256Fingerprint: String,
            related: [CloudflareContracts32.Radar.Ct.Authorities.Reply.GetCaSlug.Result.CertificateAuthority.Related],
            revocationStatus: CloudflareContracts32.Radar.Ct.Authorities.Reply.GetCaSlug.Result.CertificateAuthority.RevocationStatus,
            sha256Fingerprint: String,
            subjectKeyIdentifier: String,
            validFrom: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            validTo: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        ) {
            self.appleStatus = appleStatus
            self.authorityKeyIdentifier = authorityKeyIdentifier
            self.certificateRecordType = certificateRecordType
            self.chromeStatus = chromeStatus
            self.country = country
            self.countryName = countryName
            self.microsoftStatus = microsoftStatus
            self.mozillaStatus = mozillaStatus
            self.name = name
            self.owner = owner
            self.parentName = parentName
            self.parentSha256Fingerprint = parentSha256Fingerprint
            self.related = related
            self.revocationStatus = revocationStatus
            self.sha256Fingerprint = sha256Fingerprint
            self.subjectKeyIdentifier = subjectKeyIdentifier
            self.validFrom = validFrom
            self.validTo = validTo
        }
    }
}

extension CloudflareContracts32.Radar.Ct.Authorities.Reply.GetCaSlug {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        @Named("certificateAuthority")
        public var certificateAuthority: CloudflareContracts32.Radar.Ct.Authorities.Reply.GetCaSlug.Result.CertificateAuthority

        public init(certificateAuthority: CloudflareContracts32.Radar.Ct.Authorities.Reply.GetCaSlug.Result.CertificateAuthority) {
            self.certificateAuthority = certificateAuthority
        }
    }
}
