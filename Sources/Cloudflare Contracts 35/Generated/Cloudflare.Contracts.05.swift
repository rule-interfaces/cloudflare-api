public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_11
public import Cloudflare_Types_13
public import Cloudflare_Types_2
public import Cloudflare_Types_6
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

extension CloudflareContracts35.Radar.Ranking {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct InternetServices: InternetServices.Interface, Sendable {
        public protocol Interface {
            var categories: CloudflareContracts35.Radar.Ranking.InternetServices.Categories { get }
            var timeseriesGroups: CloudflareContracts35.Radar.Ranking.InternetServices.TimeseriesGroups { get }
            var top: CloudflareContracts35.Radar.Ranking.InternetServices.Top { get }
        }
    }
}

extension CloudflareContracts35.Radar.Ranking.InternetServices: HTTP.Interface {}

extension CloudflareContracts35.Radar.Ranking {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TimeseriesGroups: TimeseriesGroups.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts35.Radar.Ranking.TimeseriesGroups.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetRankingInternetServicesTimeseriesReply
        }
    }
}

extension CloudflareContracts35.Radar.Ranking.TimeseriesGroups: HTTP.Interface {}

extension CloudflareContracts35.Radar.Ranking.TimeseriesGroups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/ranking/timeseries_groups"
        HTTP.Query.form(CloudflareContracts35.Radar.Ranking.TimeseriesGroups.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetRankingInternetServicesTimeseriesReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetRankingInternetServicesTimeseriesReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Radar.Ranking.TimeseriesGroups {
    public enum Request {}
}

extension CloudflareContracts35.Radar.Ranking.TimeseriesGroups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        @Named("rankingType")
        public var rankingType: CloudflareContracts35.Radar.Ranking.TimeseriesGroups.Request.GetQuery.RankingType?
        public var name: [String]?
        public var location: [String]?
        public var domains: [String]?
        @Named("domainCategory")
        public var domainCategory: [String]?
        @Named("dateRange")
        public var dateRange: [String]?
        @Named("dateStart")
        public var dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("dateEnd")
        public var dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        public var format: CloudflareContracts35.Radar.Ranking.TimeseriesGroups.Request.GetQuery.Format?

        public init(
            limit: Int64? = nil,
            rankingType: CloudflareContracts35.Radar.Ranking.TimeseriesGroups.Request.GetQuery.RankingType? = nil,
            name: [String]? = nil,
            location: [String]? = nil,
            domains: [String]? = nil,
            domainCategory: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            format: CloudflareContracts35.Radar.Ranking.TimeseriesGroups.Request.GetQuery.Format? = nil
        ) {
            self.limit = limit
            self.rankingType = rankingType
            self.name = name
            self.location = location
            self.domains = domains
            self.domainCategory = domainCategory
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.format = format
        }
    }
}

extension CloudflareContracts35.Radar.Ranking.TimeseriesGroups.Request.GetQuery.RankingType {
    public var description: String { rawValue }
}

extension CloudflareContracts35.Radar.Ranking.TimeseriesGroups.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts35.Radar.Ranking.TimeseriesGroups.Request.GetQuery {
    public enum RankingType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case popular = "POPULAR"
        case trendingRise = "TRENDING_RISE"
        case trendingSteady = "TRENDING_STEADY"
    }
}

extension CloudflareContracts35.Radar.Ranking.TimeseriesGroups.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts35.Radar.Ranking {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Top: Top.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts35.Radar.Ranking.Top.Request.GetQuery) async throws(Cloudflare.Failure) -> CloudflareContracts35.Radar.Ranking.Top.Reply.Get
        }
    }
}

extension CloudflareContracts35.Radar.Ranking.Top: HTTP.Interface {}

extension CloudflareContracts35.Radar.Ranking.Top.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/ranking/top"
        HTTP.Query.form(CloudflareContracts35.Radar.Ranking.Top.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts35.Radar.Ranking.Top.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts35.Radar.Ranking.Top.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Radar.Ranking.Top {
    public enum Request {}
}

extension CloudflareContracts35.Radar.Ranking.Top.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var name: [String]?
        public var location: [String]?
        @Named("domainCategory")
        public var domainCategory: [String]?
        public var date: [Coder::Coder.Text<IETF.RFC.`3339`.FullDate>]?
        @Named("rankingType")
        public var rankingType: CloudflareContracts35.Radar.Ranking.Top.Request.GetQuery.RankingType?
        public var format: CloudflareContracts35.Radar.Ranking.Top.Request.GetQuery.Format?

        public init(
            limit: Int64? = nil,
            name: [String]? = nil,
            location: [String]? = nil,
            domainCategory: [String]? = nil,
            date: [Coder::Coder.Text<IETF.RFC.`3339`.FullDate>]? = nil,
            rankingType: CloudflareContracts35.Radar.Ranking.Top.Request.GetQuery.RankingType? = nil,
            format: CloudflareContracts35.Radar.Ranking.Top.Request.GetQuery.Format? = nil
        ) {
            self.limit = limit
            self.name = name
            self.location = location
            self.domainCategory = domainCategory
            self.date = date
            self.rankingType = rankingType
            self.format = format
        }
    }
}

extension CloudflareContracts35.Radar.Ranking.Top {
    public enum Reply {}
}

extension CloudflareContracts35.Radar.Ranking.Top.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts35.Radar.Ranking.Top.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts35.Radar.Ranking.Top.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts35.Radar.Ranking.Top.Request.GetQuery.RankingType {
    public var description: String { rawValue }
}

extension CloudflareContracts35.Radar.Ranking.Top.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts35.Radar.Ranking.Top.Request.GetQuery {
    public enum RankingType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case popular = "POPULAR"
        case trendingRise = "TRENDING_RISE"
        case trendingSteady = "TRENDING_STEADY"
    }
}

extension CloudflareContracts35.Radar.Ranking.Top.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts35.Radar.Ranking.Top.Reply.Get.Result.Meta.Normalization {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PERCENTAGE": .percentage
            case "MIN0_MAX": .min0Max
            case "MIN_MAX": .minMax
            case "RAW_VALUES": .rawValues
            case "PERCENTAGE_CHANGE": .percentageChange
            case "ROLLING_AVERAGE": .rollingAverage
            case "OVERLAPPED_PERCENTAGE": .overlappedPercentage
            case "RATIO": .ratio
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .percentage: "PERCENTAGE"
        case .min0Max: "MIN0_MAX"
        case .minMax: "MIN_MAX"
        case .rawValues: "RAW_VALUES"
        case .percentageChange: "PERCENTAGE_CHANGE"
        case .rollingAverage: "ROLLING_AVERAGE"
        case .overlappedPercentage: "OVERLAPPED_PERCENTAGE"
        case .ratio: "RATIO"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts35.Radar.Ranking.Top.Reply.Get.Result.Meta {
    public enum Normalization: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case percentage
        case min0Max
        case minMax
        case rawValues
        case percentageChange
        case rollingAverage
        case overlappedPercentage
        case ratio
        case other(String)
    }
}

extension CloudflareContracts35.Radar.Ranking.Top.Reply.Get.Result.Meta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Top0: Hashable, Sendable, JSON.Coded {
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>

        public init(date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>) {
            self.date = date
        }
    }
}

extension CloudflareContracts35.Radar.Ranking.Top.Reply.Get.Result {
    @Coded(keys: .snake)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        @Named("dateRange")
        public var dateRange: [Cloudflare.DateRange]
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var normalization: CloudflareContracts35.Radar.Ranking.Top.Reply.Get.Result.Meta.Normalization
        @Named("top_0")
        public var top0: CloudflareContracts35.Radar.Ranking.Top.Reply.Get.Result.Meta.Top0
        public var units: [Cloudflare.Attributes]
        @Named("confidenceInfo")
        public var confidenceInfo: Cloudflare.ConfidenceInfo2?

        public init(
            dateRange: [Cloudflare.DateRange],
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            normalization: CloudflareContracts35.Radar.Ranking.Top.Reply.Get.Result.Meta.Normalization,
            top0: CloudflareContracts35.Radar.Ranking.Top.Reply.Get.Result.Meta.Top0,
            units: [Cloudflare.Attributes],
            confidenceInfo: Cloudflare.ConfidenceInfo2? = nil
        ) {
            self.dateRange = dateRange
            self.lastUpdated = lastUpdated
            self.normalization = normalization
            self.top0 = top0
            self.units = units
            self.confidenceInfo = confidenceInfo
        }
    }
}

extension CloudflareContracts35.Radar.Ranking.Top.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Top0: Hashable, Sendable, JSON.Coded {
        public var categories: [Cloudflare.Categories2]
        public var domain: String
        public var rank: Int64
        @Named("pctRankChange")
        public var pctRankChange: Double?

        public init(categories: [Cloudflare.Categories2], domain: String, rank: Int64, pctRankChange: Double? = nil) {
            self.categories = categories
            self.domain = domain
            self.rank = rank
            self.pctRankChange = pctRankChange
        }
    }
}

extension CloudflareContracts35.Radar.Ranking.Top.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: CloudflareContracts35.Radar.Ranking.Top.Reply.Get.Result.Meta
        @Named("top_0")
        public var top0: [CloudflareContracts35.Radar.Ranking.Top.Reply.Get.Result.Top0]

        public init(meta: CloudflareContracts35.Radar.Ranking.Top.Reply.Get.Result.Meta, top0: [CloudflareContracts35.Radar.Ranking.Top.Reply.Get.Result.Top0]) {
            self.meta = meta
            self.top0 = top0
        }
    }
}

extension CloudflareContracts35.Radar {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ranking: Ranking.Interface, Sendable {
        public protocol Interface {
            var domain: CloudflareContracts35.Radar.Ranking.Domain { get }
            var internetServices: CloudflareContracts35.Radar.Ranking.InternetServices { get }
            var timeseriesGroups: CloudflareContracts35.Radar.Ranking.TimeseriesGroups { get }
            var top: CloudflareContracts35.Radar.Ranking.Top { get }
        }
    }
}

extension CloudflareContracts35.Radar.Ranking: HTTP.Interface {}

extension CloudflareContracts35.Radar.RobotsTxt.Top {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DomainCategories: DomainCategories.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: CloudflareContracts35.Radar.RobotsTxt.Top.DomainCategories.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts35.Radar.RobotsTxt.Top.DomainCategories.Reply.Get
        }
    }
}

extension CloudflareContracts35.Radar.RobotsTxt.Top.DomainCategories: HTTP.Interface {}

extension CloudflareContracts35.Radar.RobotsTxt.Top.DomainCategories.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/robots_txt/top/domain_categories"
        HTTP.Query.form(CloudflareContracts35.Radar.RobotsTxt.Top.DomainCategories.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts35.Radar.RobotsTxt.Top.DomainCategories.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts35.Radar.RobotsTxt.Top.DomainCategories.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Radar.RobotsTxt.Top.DomainCategories {
    public enum Request {}
}

extension CloudflareContracts35.Radar.RobotsTxt.Top.DomainCategories.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("userAgentCategory")
        @Absent(CloudflareContracts35.Radar.RobotsTxt.Top.DomainCategories.Request.GetQuery.UserAgentCategory.ai)
        public let userAgentCategory: CloudflareContracts35.Radar.RobotsTxt.Top.DomainCategories.Request.GetQuery.UserAgentCategory
        public var limit: Int64?
        public var name: [String]?
        public var date: [Coder::Coder.Text<IETF.RFC.`3339`.FullDate>]?
        public var format: CloudflareContracts35.Radar.RobotsTxt.Top.DomainCategories.Request.GetQuery.Format?

        public init(
            limit: Int64? = nil,
            name: [String]? = nil,
            date: [Coder::Coder.Text<IETF.RFC.`3339`.FullDate>]? = nil,
            format: CloudflareContracts35.Radar.RobotsTxt.Top.DomainCategories.Request.GetQuery.Format? = nil
        ) {
            self.limit = limit
            self.name = name
            self.date = date
            self.format = format
            self.userAgentCategory = .ai
        }

        private init(
            userAgentCategory: CloudflareContracts35.Radar.RobotsTxt.Top.DomainCategories.Request.GetQuery.UserAgentCategory,
            limit: Int64?,
            name: [String]?,
            date: [Coder::Coder.Text<IETF.RFC.`3339`.FullDate>]?,
            format: CloudflareContracts35.Radar.RobotsTxt.Top.DomainCategories.Request.GetQuery.Format?
        ) {
            self.userAgentCategory = userAgentCategory
            self.limit = limit
            self.name = name
            self.date = date
            self.format = format
        }
    }
}

extension CloudflareContracts35.Radar.RobotsTxt.Top.DomainCategories {
    public enum Reply {}
}

extension CloudflareContracts35.Radar.RobotsTxt.Top.DomainCategories.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts35.Radar.RobotsTxt.Top.DomainCategories.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts35.Radar.RobotsTxt.Top.DomainCategories.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts35.Radar.RobotsTxt.Top.DomainCategories.Request.GetQuery.UserAgentCategory {
    public var description: String { rawValue }
}

extension CloudflareContracts35.Radar.RobotsTxt.Top.DomainCategories.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts35.Radar.RobotsTxt.Top.DomainCategories.Request.GetQuery {
    public enum UserAgentCategory: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ai = "AI"
    }
}

extension CloudflareContracts35.Radar.RobotsTxt.Top.DomainCategories.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts35.Radar.RobotsTxt.Top.DomainCategories.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta6
        @Named("top_0")
        public var top0: [Cloudflare.DomainCategories]

        public init(meta: Cloudflare.Meta6, top0: [Cloudflare.DomainCategories]) {
            self.meta = meta
            self.top0 = top0
        }
    }
}
