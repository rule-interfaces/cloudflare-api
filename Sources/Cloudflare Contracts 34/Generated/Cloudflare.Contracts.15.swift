public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_13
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

extension CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Compromised: Compromised.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.Compromised.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.Compromised.Reply.Get
        }
    }
}

extension CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.Compromised: HTTP.Interface {}

extension CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.Compromised.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/leaked_credential_checks/timeseries_groups/compromised"
        HTTP.Query.form(CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.Compromised.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.Compromised.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.Compromised.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.Compromised {
    public enum Request {}
}

extension CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.Compromised.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.Compromised.Request.GetQuery.AggInterval?
        public var name: [String]?
        @Named("dateRange")
        public var dateRange: [String]?
        @Named("dateStart")
        public var dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("dateEnd")
        public var dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("botClass")
        public var botClass: [CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.Compromised.Request.GetQuery.BotClass]?
        public var format: CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.Compromised.Request.GetQuery.Format?

        public init(
            aggInterval: CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.Compromised.Request.GetQuery.AggInterval? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            botClass: [CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.Compromised.Request.GetQuery.BotClass]? = nil,
            format: CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.Compromised.Request.GetQuery.Format? = nil
        ) {
            self.aggInterval = aggInterval
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.botClass = botClass
            self.format = format
        }
    }
}

extension CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.Compromised {
    public enum Reply {}
}

extension CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.Compromised.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.Compromised.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.Compromised.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.Compromised.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.Compromised.Request.GetQuery.BotClass {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.Compromised.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.Compromised.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _15M = "15m"
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
    }
}

extension CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.Compromised.Request.GetQuery {
    public enum BotClass: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case likelyAutomated = "LIKELY_AUTOMATED"
        case likelyHuman = "LIKELY_HUMAN"
    }
}

extension CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.Compromised.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.Compromised.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Serie0: Hashable, Sendable, JSON.Coded {
        @Named("CLEAN")
        public var clean: [String]
        @Named("COMPROMISED")
        public var compromised: [String]
        public var timestamps: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]

        public init(clean: [String], compromised: [String], timestamps: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]) {
            self.clean = clean
            self.compromised = compromised
            self.timestamps = timestamps
        }
    }
}

extension CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.Compromised.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta5
        @Named("serie_0")
        public var serie0: CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.Compromised.Reply.Get.Result.Serie0

        public init(meta: Cloudflare.Meta5, serie0: CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.Compromised.Reply.Get.Result.Serie0) {
            self.meta = meta
            self.serie0 = serie0
        }
    }
}

extension CloudflareContracts34.Radar.LeakedCredentialChecks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TimeseriesGroups: TimeseriesGroups.Interface, Sendable {
        public protocol Interface {
            var botClass: CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.BotClass { get }
            var compromised: CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.Compromised { get }
            func get(
                dimension: String,
                _ query: CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply
        }
    }
}

extension CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups: HTTP.Interface {}

extension CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/radar/leaked_credential_checks/timeseries_groups/bot_class", "client/v4/radar/leaked_credential_checks/timeseries_groups/compromised")
        "client/v4/radar/leaked_credential_checks/timeseries_groups"
        \.dimension
        HTTP.Query.form(CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups {
    public enum Request {}
}

extension CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.Request.GetQuery.AggInterval?
        public var name: [String]?
        @Named("dateRange")
        public var dateRange: [String]?
        @Named("dateStart")
        public var dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("dateEnd")
        public var dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        public var asn: [String]?
        public var location: [String]?
        public var continent: [String]?
        @Named("botClass")
        public var botClass: [CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.Request.GetQuery.BotClass]?
        public var compromised: [CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.Request.GetQuery.Compromised]?
        @Named("checkResult")
        public var checkResult: [CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.Request.GetQuery.CheckResult]?
        @Named("limitPerGroup")
        public var limitPerGroup: Int64?
        public var normalization: CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.Request.GetQuery.Normalization?
        public var format: CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.Request.GetQuery.Format?

        public init(
            aggInterval: CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.Request.GetQuery.AggInterval? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            asn: [String]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            botClass: [CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.Request.GetQuery.BotClass]? = nil,
            compromised: [CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.Request.GetQuery.Compromised]? = nil,
            checkResult: [CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.Request.GetQuery.CheckResult]? = nil,
            limitPerGroup: Int64? = nil,
            normalization: CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.Request.GetQuery.Normalization? = nil,
            format: CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.Request.GetQuery.Format? = nil
        ) {
            self.aggInterval = aggInterval
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.asn = asn
            self.location = location
            self.continent = continent
            self.botClass = botClass
            self.compromised = compromised
            self.checkResult = checkResult
            self.limitPerGroup = limitPerGroup
            self.normalization = normalization
            self.format = format
        }
    }
}

extension CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.Request.GetQuery.BotClass {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.Request.GetQuery.Compromised {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.Request.GetQuery.CheckResult {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.Request.GetQuery.Normalization {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _15M = "15m"
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
    }
}

extension CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.Request.GetQuery {
    public enum BotClass: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case likelyAutomated = "LIKELY_AUTOMATED"
        case likelyHuman = "LIKELY_HUMAN"
    }
}

extension CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.Request.GetQuery {
    public enum Compromised: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case clean = "CLEAN"
        case compromised = "COMPROMISED"
    }
}

extension CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.Request.GetQuery {
    public enum CheckResult: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case clean = "CLEAN"
        case usernameLeaked = "USERNAME_LEAKED"
        case usernamePasswordSimilar = "USERNAME_PASSWORD_SIMILAR"
        case usernameAndPasswordLeaked = "USERNAME_AND_PASSWORD_LEAKED"
        case passwordLeaked = "PASSWORD_LEAKED"
    }
}

extension CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.Request.GetQuery {
    public enum Normalization: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case percentageChange = "PERCENTAGE_CHANGE"
        case min0Max = "MIN0_MAX"
    }
}

extension CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts34.Radar {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct LeakedCredentialChecks: LeakedCredentialChecks.Interface, Sendable {
        public protocol Interface {
            var summary: CloudflareContracts34.Radar.LeakedCredentialChecks.Summary { get }
            var timeseriesGroups: CloudflareContracts34.Radar.LeakedCredentialChecks.TimeseriesGroups { get }
        }
    }
}

extension CloudflareContracts34.Radar.LeakedCredentialChecks: HTTP.Interface {}

extension CloudflareContracts34.Radar.Netflows {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Summary: Summary.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts34.Radar.Netflows.Summary.Request.GetQuery) async throws(Cloudflare.Failure) -> CloudflareContracts34.Radar.Netflows.Summary.Reply.GetQuery
            func get(dimension: String, _ query: CloudflareContracts34.Radar.Netflows.Summary.Request.GetDimensionQuery) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetDnsAs112SummaryReply
        }
    }
}

extension CloudflareContracts34.Radar.Netflows.Summary: HTTP.Interface {}

extension CloudflareContracts34.Radar.Netflows.Summary.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/netflows/summary"
        HTTP.Query.form(CloudflareContracts34.Radar.Netflows.Summary.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts34.Radar.Netflows.Summary.Reply.GetQuery.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts34.Radar.Netflows.Summary.Reply.GetQuery.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts34.Radar.Netflows.Summary.GetDimension: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/netflows/summary"
        \.dimension
        HTTP.Query.form(CloudflareContracts34.Radar.Netflows.Summary.Request.GetDimensionQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetDnsAs112SummaryReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetDnsAs112SummaryReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts34.Radar.Netflows.Summary {
    public enum Request {}
}

extension CloudflareContracts34.Radar.Netflows.Summary.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var name: [String]?
        @Named("dateRange")
        public var dateRange: [String]?
        @Named("dateStart")
        public var dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("dateEnd")
        public var dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        public var asn: [String]?
        public var location: [String]?
        public var continent: [String]?
        @Named("geoId")
        public var geoId: [String]?
        public var format: CloudflareContracts34.Radar.Netflows.Summary.Request.GetQuery.Format?

        public init(
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            asn: [String]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            geoId: [String]? = nil,
            format: CloudflareContracts34.Radar.Netflows.Summary.Request.GetQuery.Format? = nil
        ) {
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.asn = asn
            self.location = location
            self.continent = continent
            self.geoId = geoId
            self.format = format
        }
    }
}

extension CloudflareContracts34.Radar.Netflows.Summary.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetDimensionQuery: Hashable, Sendable, Form.Coded {
        public var name: [String]?
        @Named("dateRange")
        public var dateRange: [String]?
        @Named("dateStart")
        public var dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("dateEnd")
        public var dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        public var asn: [String]?
        public var location: [String]?
        public var continent: [String]?
        @Named("geoId")
        public var geoId: [String]?
        @Named("asCategory")
        public var asCategory: [CloudflareContracts34.Radar.Netflows.Summary.Request.GetDimensionQuery.AsCategory]?
        public var product: [CloudflareContracts34.Radar.Netflows.Summary.Request.GetDimensionQuery.Product]?
        @Named("limitPerGroup")
        public var limitPerGroup: Int64?
        public var format: CloudflareContracts34.Radar.Netflows.Summary.Request.GetDimensionQuery.Format?

        public init(
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            asn: [String]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            geoId: [String]? = nil,
            asCategory: [CloudflareContracts34.Radar.Netflows.Summary.Request.GetDimensionQuery.AsCategory]? = nil,
            product: [CloudflareContracts34.Radar.Netflows.Summary.Request.GetDimensionQuery.Product]? = nil,
            limitPerGroup: Int64? = nil,
            format: CloudflareContracts34.Radar.Netflows.Summary.Request.GetDimensionQuery.Format? = nil
        ) {
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.asn = asn
            self.location = location
            self.continent = continent
            self.geoId = geoId
            self.asCategory = asCategory
            self.product = product
            self.limitPerGroup = limitPerGroup
            self.format = format
        }
    }
}

extension CloudflareContracts34.Radar.Netflows.Summary {
    public enum Reply {}
}

extension CloudflareContracts34.Radar.Netflows.Summary.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts34.Radar.Netflows.Summary.Reply.GetQuery.Result
        public var success: Bool

        public init(result: CloudflareContracts34.Radar.Netflows.Summary.Reply.GetQuery.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts34.Radar.Netflows.Summary.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Netflows.Summary.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts34.Radar.Netflows.Summary.Reply.GetQuery.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Summary0: Hashable, Sendable, JSON.Coded {
        @Named("HTTP")
        public var http: String
        @Named("OTHER")
        public var other: String

        public init(http: String, other: String) {
            self.http = http
            self.other = other
        }
    }
}

extension CloudflareContracts34.Radar.Netflows.Summary.Reply.GetQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta4
        @Named("summary_0")
        public var summary0: CloudflareContracts34.Radar.Netflows.Summary.Reply.GetQuery.Result.Summary0

        public init(meta: Cloudflare.Meta4, summary0: CloudflareContracts34.Radar.Netflows.Summary.Reply.GetQuery.Result.Summary0) {
            self.meta = meta
            self.summary0 = summary0
        }
    }
}

extension CloudflareContracts34.Radar.Netflows.Summary.Request.GetDimensionQuery.AsCategory {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Netflows.Summary.Request.GetDimensionQuery.Product {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Netflows.Summary.Request.GetDimensionQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Netflows.Summary.Request.GetDimensionQuery {
    public enum AsCategory: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case accessIsp = "ACCESS_ISP"
        case hostingCloudContent = "HOSTING_CLOUD_CONTENT"
        case organization = "ORGANIZATION"
        case unclassified = "UNCLASSIFIED"
    }
}

extension CloudflareContracts34.Radar.Netflows.Summary.Request.GetDimensionQuery {
    public enum Product: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case http = "HTTP"
        case all = "ALL"
    }
}

extension CloudflareContracts34.Radar.Netflows.Summary.Request.GetDimensionQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts34.Radar.Netflows {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Timeseries: Timeseries.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts34.Radar.Netflows.Timeseries.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAttacksLayer7TimeseriesReply
        }
    }
}

extension CloudflareContracts34.Radar.Netflows.Timeseries: HTTP.Interface {}

extension CloudflareContracts34.Radar.Netflows.Timeseries.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/netflows/timeseries"
        HTTP.Query.form(CloudflareContracts34.Radar.Netflows.Timeseries.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetAttacksLayer7TimeseriesReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetAttacksLayer7TimeseriesReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts34.Radar.Netflows.Timeseries {
    public enum Request {}
}

extension CloudflareContracts34.Radar.Netflows.Timeseries.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts34.Radar.Netflows.Timeseries.Request.GetQuery.AggInterval?
        public var name: [String]?
        @Named("dateRange")
        public var dateRange: [String]?
        @Named("dateStart")
        public var dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("dateEnd")
        public var dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("asCategory")
        public var asCategory: [CloudflareContracts34.Radar.Netflows.Timeseries.Request.GetQuery.AsCategory]?
        public var product: [CloudflareContracts34.Radar.Netflows.Timeseries.Request.GetQuery.Product]?
        public var asn: [String]?
        public var location: [String]?
        public var continent: [String]?
        @Named("geoId")
        public var geoId: [String]?
        public var normalization: CloudflareContracts34.Radar.Netflows.Timeseries.Request.GetQuery.Normalization?
        public var format: CloudflareContracts34.Radar.Netflows.Timeseries.Request.GetQuery.Format?

        public init(
            aggInterval: CloudflareContracts34.Radar.Netflows.Timeseries.Request.GetQuery.AggInterval? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            asCategory: [CloudflareContracts34.Radar.Netflows.Timeseries.Request.GetQuery.AsCategory]? = nil,
            product: [CloudflareContracts34.Radar.Netflows.Timeseries.Request.GetQuery.Product]? = nil,
            asn: [String]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            geoId: [String]? = nil,
            normalization: CloudflareContracts34.Radar.Netflows.Timeseries.Request.GetQuery.Normalization? = nil,
            format: CloudflareContracts34.Radar.Netflows.Timeseries.Request.GetQuery.Format? = nil
        ) {
            self.aggInterval = aggInterval
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.asCategory = asCategory
            self.product = product
            self.asn = asn
            self.location = location
            self.continent = continent
            self.geoId = geoId
            self.normalization = normalization
            self.format = format
        }
    }
}

extension CloudflareContracts34.Radar.Netflows.Timeseries.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Netflows.Timeseries.Request.GetQuery.AsCategory {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Netflows.Timeseries.Request.GetQuery.Product {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Netflows.Timeseries.Request.GetQuery.Normalization {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Netflows.Timeseries.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Netflows.Timeseries.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _15M = "15m"
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
    }
}

extension CloudflareContracts34.Radar.Netflows.Timeseries.Request.GetQuery {
    public enum AsCategory: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case accessIsp = "ACCESS_ISP"
        case hostingCloudContent = "HOSTING_CLOUD_CONTENT"
        case organization = "ORGANIZATION"
        case unclassified = "UNCLASSIFIED"
    }
}

extension CloudflareContracts34.Radar.Netflows.Timeseries.Request.GetQuery {
    public enum Product: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case http = "HTTP"
        case all = "ALL"
    }
}

extension CloudflareContracts34.Radar.Netflows.Timeseries.Request.GetQuery {
    public enum Normalization: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case percentageChange = "PERCENTAGE_CHANGE"
        case min0Max = "MIN0_MAX"
    }
}

extension CloudflareContracts34.Radar.Netflows.Timeseries.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts34.Radar.Netflows {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TimeseriesGroups: TimeseriesGroups.Interface, Sendable {
        public protocol Interface {
            func get(
                dimension: String,
                _ query: CloudflareContracts34.Radar.Netflows.TimeseriesGroups.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply
        }
    }
}

extension CloudflareContracts34.Radar.Netflows.TimeseriesGroups: HTTP.Interface {}

extension CloudflareContracts34.Radar.Netflows.TimeseriesGroups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/netflows/timeseries_groups"
        \.dimension
        HTTP.Query.form(CloudflareContracts34.Radar.Netflows.TimeseriesGroups.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetAiBotsTimeseriesGroupByUserAgentReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts34.Radar.Netflows.TimeseriesGroups {
    public enum Request {}
}

extension CloudflareContracts34.Radar.Netflows.TimeseriesGroups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts34.Radar.Netflows.TimeseriesGroups.Request.GetQuery.AggInterval?
        public var name: [String]?
        @Named("dateRange")
        public var dateRange: [String]?
        @Named("dateStart")
        public var dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("dateEnd")
        public var dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        public var asn: [String]?
        public var location: [String]?
        public var continent: [String]?
        @Named("geoId")
        public var geoId: [String]?
        @Named("limitPerGroup")
        public var limitPerGroup: Int64?
        public var normalization: CloudflareContracts34.Radar.Netflows.TimeseriesGroups.Request.GetQuery.Normalization?
        @Named("asCategory")
        public var asCategory: [CloudflareContracts34.Radar.Netflows.TimeseriesGroups.Request.GetQuery.AsCategory]?
        public var product: [CloudflareContracts34.Radar.Netflows.TimeseriesGroups.Request.GetQuery.Product]?
        public var format: CloudflareContracts34.Radar.Netflows.TimeseriesGroups.Request.GetQuery.Format?

        public init(
            aggInterval: CloudflareContracts34.Radar.Netflows.TimeseriesGroups.Request.GetQuery.AggInterval? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            asn: [String]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            geoId: [String]? = nil,
            limitPerGroup: Int64? = nil,
            normalization: CloudflareContracts34.Radar.Netflows.TimeseriesGroups.Request.GetQuery.Normalization? = nil,
            asCategory: [CloudflareContracts34.Radar.Netflows.TimeseriesGroups.Request.GetQuery.AsCategory]? = nil,
            product: [CloudflareContracts34.Radar.Netflows.TimeseriesGroups.Request.GetQuery.Product]? = nil,
            format: CloudflareContracts34.Radar.Netflows.TimeseriesGroups.Request.GetQuery.Format? = nil
        ) {
            self.aggInterval = aggInterval
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.asn = asn
            self.location = location
            self.continent = continent
            self.geoId = geoId
            self.limitPerGroup = limitPerGroup
            self.normalization = normalization
            self.asCategory = asCategory
            self.product = product
            self.format = format
        }
    }
}

extension CloudflareContracts34.Radar.Netflows.TimeseriesGroups.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Netflows.TimeseriesGroups.Request.GetQuery.Normalization {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Netflows.TimeseriesGroups.Request.GetQuery.AsCategory {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Netflows.TimeseriesGroups.Request.GetQuery.Product {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Netflows.TimeseriesGroups.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts34.Radar.Netflows.TimeseriesGroups.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _15M = "15m"
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
    }
}

extension CloudflareContracts34.Radar.Netflows.TimeseriesGroups.Request.GetQuery {
    public enum Normalization: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case percentage = "PERCENTAGE"
        case min0Max = "MIN0_MAX"
        case percentageChange = "PERCENTAGE_CHANGE"
    }
}

extension CloudflareContracts34.Radar.Netflows.TimeseriesGroups.Request.GetQuery {
    public enum AsCategory: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case accessIsp = "ACCESS_ISP"
        case hostingCloudContent = "HOSTING_CLOUD_CONTENT"
        case organization = "ORGANIZATION"
        case unclassified = "UNCLASSIFIED"
    }
}

extension CloudflareContracts34.Radar.Netflows.TimeseriesGroups.Request.GetQuery {
    public enum Product: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case http = "HTTP"
        case all = "ALL"
    }
}

extension CloudflareContracts34.Radar.Netflows.TimeseriesGroups.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}
