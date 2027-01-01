public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_13
public import Cloudflare_Types_2
public import Cloudflare_Types_6
public import Cloudflare_Types_7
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
    public struct Domain: Domain.Interface, Sendable {
        public protocol Interface {
            func get(domain: String, _ query: CloudflareContracts35.Radar.Ranking.Domain.Request.GetQuery) async throws(Cloudflare.Failure) -> CloudflareContracts35.Radar.Ranking.Domain.Reply.Get
        }
    }
}

extension CloudflareContracts35.Radar.Ranking.Domain: HTTP.Interface {}

extension CloudflareContracts35.Radar.Ranking.Domain.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/ranking/domain"
        \.domain
        HTTP.Query.form(CloudflareContracts35.Radar.Ranking.Domain.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts35.Radar.Ranking.Domain.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts35.Radar.Ranking.Domain.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Radar.Ranking.Domain {
    public enum Request {}
}

extension CloudflareContracts35.Radar.Ranking.Domain.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        @Named("rankingType")
        public var rankingType: CloudflareContracts35.Radar.Ranking.Domain.Request.GetQuery.RankingType?
        public var name: [String]?
        @Named("includeTopLocations")
        public var includeTopLocations: Bool?
        public var date: [Coder::Coder.Text<IETF.RFC.`3339`.FullDate>]?
        public var format: CloudflareContracts35.Radar.Ranking.Domain.Request.GetQuery.Format?

        public init(
            limit: Int64? = nil,
            rankingType: CloudflareContracts35.Radar.Ranking.Domain.Request.GetQuery.RankingType? = nil,
            name: [String]? = nil,
            includeTopLocations: Bool? = nil,
            date: [Coder::Coder.Text<IETF.RFC.`3339`.FullDate>]? = nil,
            format: CloudflareContracts35.Radar.Ranking.Domain.Request.GetQuery.Format? = nil
        ) {
            self.limit = limit
            self.rankingType = rankingType
            self.name = name
            self.includeTopLocations = includeTopLocations
            self.date = date
            self.format = format
        }
    }
}

extension CloudflareContracts35.Radar.Ranking.Domain {
    public enum Reply {}
}

extension CloudflareContracts35.Radar.Ranking.Domain.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts35.Radar.Ranking.Domain.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts35.Radar.Ranking.Domain.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts35.Radar.Ranking.Domain.Request.GetQuery.RankingType {
    public var description: String { rawValue }
}

extension CloudflareContracts35.Radar.Ranking.Domain.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts35.Radar.Ranking.Domain.Request.GetQuery {
    public enum RankingType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case popular = "POPULAR"
        case trendingRise = "TRENDING_RISE"
        case trendingSteady = "TRENDING_STEADY"
    }
}

extension CloudflareContracts35.Radar.Ranking.Domain.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts35.Radar.Ranking.Domain.Reply.Get.Result.Details0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TopLocations: Hashable, Sendable, JSON.Coded {
        @Named("locationCode")
        public var locationCode: String
        @Named("locationName")
        public var locationName: String
        public var rank: Int64

        public init(locationCode: String, locationName: String, rank: Int64) {
            self.locationCode = locationCode
            self.locationName = locationName
            self.rank = rank
        }
    }
}

extension CloudflareContracts35.Radar.Ranking.Domain.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Details0: Hashable, Sendable, JSON.Coded {
        public var categories: [Cloudflare.Categories2]
        public var bucket: String?
        public var rank: Int64?
        public var topLocations: [CloudflareContracts35.Radar.Ranking.Domain.Reply.Get.Result.Details0.TopLocations]?

        public init(
            categories: [Cloudflare.Categories2],
            bucket: String? = nil,
            rank: Int64? = nil,
            topLocations: [CloudflareContracts35.Radar.Ranking.Domain.Reply.Get.Result.Details0.TopLocations]? = nil
        ) {
            self.categories = categories
            self.bucket = bucket
            self.rank = rank
            self.topLocations = topLocations
        }
    }
}

extension CloudflareContracts35.Radar.Ranking.Domain.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        @Named("details_0")
        public var details0: CloudflareContracts35.Radar.Ranking.Domain.Reply.Get.Result.Details0
        public var meta: Cloudflare.Meta10

        public init(details0: CloudflareContracts35.Radar.Ranking.Domain.Reply.Get.Result.Details0, meta: Cloudflare.Meta10) {
            self.details0 = details0
            self.meta = meta
        }
    }
}

extension CloudflareContracts35.Radar.Ranking.InternetServices {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Categories: Categories.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: CloudflareContracts35.Radar.Ranking.InternetServices.Categories.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts35.Radar.Ranking.InternetServices.Categories.Reply.Get
        }
    }
}

extension CloudflareContracts35.Radar.Ranking.InternetServices.Categories: HTTP.Interface {}

extension CloudflareContracts35.Radar.Ranking.InternetServices.Categories.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/ranking/internet_services/categories"
        HTTP.Query.form(CloudflareContracts35.Radar.Ranking.InternetServices.Categories.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts35.Radar.Ranking.InternetServices.Categories.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts35.Radar.Ranking.InternetServices.Categories.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Radar.Ranking.InternetServices.Categories {
    public enum Request {}
}

extension CloudflareContracts35.Radar.Ranking.InternetServices.Categories.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var name: [String]?
        public var date: [Coder::Coder.Text<IETF.RFC.`3339`.FullDate>]?
        public var format: CloudflareContracts35.Radar.Ranking.InternetServices.Categories.Request.GetQuery.Format?

        public init(
            limit: Int64? = nil,
            name: [String]? = nil,
            date: [Coder::Coder.Text<IETF.RFC.`3339`.FullDate>]? = nil,
            format: CloudflareContracts35.Radar.Ranking.InternetServices.Categories.Request.GetQuery.Format? = nil
        ) {
            self.limit = limit
            self.name = name
            self.date = date
            self.format = format
        }
    }
}

extension CloudflareContracts35.Radar.Ranking.InternetServices.Categories {
    public enum Reply {}
}

extension CloudflareContracts35.Radar.Ranking.InternetServices.Categories.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts35.Radar.Ranking.InternetServices.Categories.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts35.Radar.Ranking.InternetServices.Categories.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts35.Radar.Ranking.InternetServices.Categories.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts35.Radar.Ranking.InternetServices.Categories.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts35.Radar.Ranking.InternetServices.Categories.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        @Named("categories_0")
        public var categories0: [Cloudflare.Headers2]

        public init(categories0: [Cloudflare.Headers2]) {
            self.categories0 = categories0
        }
    }
}

extension CloudflareContracts35.Radar.Ranking.InternetServices {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TimeseriesGroups: TimeseriesGroups.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: CloudflareContracts35.Radar.Ranking.InternetServices.TimeseriesGroups.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.RadarGetRankingInternetServicesTimeseriesReply
        }
    }
}

extension CloudflareContracts35.Radar.Ranking.InternetServices.TimeseriesGroups: HTTP.Interface {}

extension CloudflareContracts35.Radar.Ranking.InternetServices.TimeseriesGroups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/ranking/internet_services/timeseries_groups"
        HTTP.Query.form(CloudflareContracts35.Radar.Ranking.InternetServices.TimeseriesGroups.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RadarGetRankingInternetServicesTimeseriesReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RadarGetRankingInternetServicesTimeseriesReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Radar.Ranking.InternetServices.TimeseriesGroups {
    public enum Request {}
}

extension CloudflareContracts35.Radar.Ranking.InternetServices.TimeseriesGroups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("serviceCategory")
        public var serviceCategory: [String]?
        public var limit: Int64?
        public var name: [String]?
        @Named("dateRange")
        public var dateRange: [String]?
        @Named("dateStart")
        public var dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("dateEnd")
        public var dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        public var format: CloudflareContracts35.Radar.Ranking.InternetServices.TimeseriesGroups.Request.GetQuery.Format?

        public init(
            serviceCategory: [String]? = nil,
            limit: Int64? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            format: CloudflareContracts35.Radar.Ranking.InternetServices.TimeseriesGroups.Request.GetQuery.Format? = nil
        ) {
            self.serviceCategory = serviceCategory
            self.limit = limit
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.format = format
        }
    }
}

extension CloudflareContracts35.Radar.Ranking.InternetServices.TimeseriesGroups.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts35.Radar.Ranking.InternetServices.TimeseriesGroups.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts35.Radar.Ranking.InternetServices {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Top: Top.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: CloudflareContracts35.Radar.Ranking.InternetServices.Top.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts35.Radar.Ranking.InternetServices.Top.Reply.Get
        }
    }
}

extension CloudflareContracts35.Radar.Ranking.InternetServices.Top: HTTP.Interface {}

extension CloudflareContracts35.Radar.Ranking.InternetServices.Top.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/ranking/internet_services/top"
        HTTP.Query.form(CloudflareContracts35.Radar.Ranking.InternetServices.Top.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts35.Radar.Ranking.InternetServices.Top.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts35.Radar.Ranking.InternetServices.Top.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Radar.Ranking.InternetServices.Top {
    public enum Request {}
}

extension CloudflareContracts35.Radar.Ranking.InternetServices.Top.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("serviceCategory")
        public var serviceCategory: [String]?
        public var limit: Int64?
        public var name: [String]?
        public var date: [Coder::Coder.Text<IETF.RFC.`3339`.FullDate>]?
        public var format: CloudflareContracts35.Radar.Ranking.InternetServices.Top.Request.GetQuery.Format?

        public init(
            serviceCategory: [String]? = nil,
            limit: Int64? = nil,
            name: [String]? = nil,
            date: [Coder::Coder.Text<IETF.RFC.`3339`.FullDate>]? = nil,
            format: CloudflareContracts35.Radar.Ranking.InternetServices.Top.Request.GetQuery.Format? = nil
        ) {
            self.serviceCategory = serviceCategory
            self.limit = limit
            self.name = name
            self.date = date
            self.format = format
        }
    }
}

extension CloudflareContracts35.Radar.Ranking.InternetServices.Top {
    public enum Reply {}
}

extension CloudflareContracts35.Radar.Ranking.InternetServices.Top.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts35.Radar.Ranking.InternetServices.Top.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts35.Radar.Ranking.InternetServices.Top.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts35.Radar.Ranking.InternetServices.Top.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts35.Radar.Ranking.InternetServices.Top.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts35.Radar.Ranking.InternetServices.Top.Reply.Get.Result.Meta.Normalization {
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

extension CloudflareContracts35.Radar.Ranking.InternetServices.Top.Reply.Get.Result.Meta {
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

extension CloudflareContracts35.Radar.Ranking.InternetServices.Top.Reply.Get.Result.Meta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Top0: Hashable, Sendable, JSON.Coded {
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("serviceCategory")
        public var serviceCategory: String

        public init(date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>, serviceCategory: String) {
            self.date = date
            self.serviceCategory = serviceCategory
        }
    }
}

extension CloudflareContracts35.Radar.Ranking.InternetServices.Top.Reply.Get.Result {
    @Coded(keys: .snake)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        @Named("dateRange")
        public var dateRange: [Cloudflare.DateRange]
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var normalization: CloudflareContracts35.Radar.Ranking.InternetServices.Top.Reply.Get.Result.Meta.Normalization
        @Named("top_0")
        public var top0: CloudflareContracts35.Radar.Ranking.InternetServices.Top.Reply.Get.Result.Meta.Top0
        public var units: [Cloudflare.Attributes]
        @Named("confidenceInfo")
        public var confidenceInfo: Cloudflare.ConfidenceInfo2?

        public init(
            dateRange: [Cloudflare.DateRange],
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            normalization: CloudflareContracts35.Radar.Ranking.InternetServices.Top.Reply.Get.Result.Meta.Normalization,
            top0: CloudflareContracts35.Radar.Ranking.InternetServices.Top.Reply.Get.Result.Meta.Top0,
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

extension CloudflareContracts35.Radar.Ranking.InternetServices.Top.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Top0: Hashable, Sendable, JSON.Coded {
        public var rank: Int64
        public var service: String

        public init(rank: Int64, service: String) {
            self.rank = rank
            self.service = service
        }
    }
}

extension CloudflareContracts35.Radar.Ranking.InternetServices.Top.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: CloudflareContracts35.Radar.Ranking.InternetServices.Top.Reply.Get.Result.Meta
        @Named("top_0")
        public var top0: [CloudflareContracts35.Radar.Ranking.InternetServices.Top.Reply.Get.Result.Top0]

        public init(meta: CloudflareContracts35.Radar.Ranking.InternetServices.Top.Reply.Get.Result.Meta, top0: [CloudflareContracts35.Radar.Ranking.InternetServices.Top.Reply.Get.Result.Top0]) {
            self.meta = meta
            self.top0 = top0
        }
    }
}
