public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_2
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

extension CloudflareContracts30.Radar.AgentReadiness {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Summary: Summary.Interface, Sendable {
        public protocol Interface {
            func get(
                dimension: String,
                _ query: CloudflareContracts30.Radar.AgentReadiness.Summary.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts30.Radar.AgentReadiness.Summary.Reply.Get
        }
    }
}

extension CloudflareContracts30.Radar.AgentReadiness.Summary: HTTP.Interface {}

extension CloudflareContracts30.Radar.AgentReadiness.Summary.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/agent_readiness/summary"
        \.dimension
        HTTP.Query.form(CloudflareContracts30.Radar.AgentReadiness.Summary.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts30.Radar.AgentReadiness.Summary.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts30.Radar.AgentReadiness.Summary.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Radar.AgentReadiness.Summary {
    public enum Request {}
}

extension CloudflareContracts30.Radar.AgentReadiness.Summary.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("domainCategory")
        public var domainCategory: [String]?
        public var name: [String]?
        public var format: CloudflareContracts30.Radar.AgentReadiness.Summary.Request.GetQuery.Format?

        public init(
            date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            domainCategory: [String]? = nil,
            name: [String]? = nil,
            format: CloudflareContracts30.Radar.AgentReadiness.Summary.Request.GetQuery.Format? = nil
        ) {
            self.date = date
            self.domainCategory = domainCategory
            self.name = name
            self.format = format
        }
    }
}

extension CloudflareContracts30.Radar.AgentReadiness.Summary {
    public enum Reply {}
}

extension CloudflareContracts30.Radar.AgentReadiness.Summary.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts30.Radar.AgentReadiness.Summary.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts30.Radar.AgentReadiness.Summary.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts30.Radar.AgentReadiness.Summary.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts30.Radar.AgentReadiness.Summary.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts30.Radar.AgentReadiness.Summary.Reply.Get.Result.Meta.Normalization {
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

extension CloudflareContracts30.Radar.AgentReadiness.Summary.Reply.Get.Result.Meta {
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

extension CloudflareContracts30.Radar.AgentReadiness.Summary.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("domainCategories")
        public var domainCategories: [Cloudflare.DomainCategories]
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var normalization: CloudflareContracts30.Radar.AgentReadiness.Summary.Reply.Get.Result.Meta.Normalization
        @Named("successfulDomains")
        public var successfulDomains: Int64
        @Named("totalDomains")
        public var totalDomains: Int64
        public var units: [Cloudflare.Attributes]

        public init(
            date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            domainCategories: [Cloudflare.DomainCategories],
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            normalization: CloudflareContracts30.Radar.AgentReadiness.Summary.Reply.Get.Result.Meta.Normalization,
            successfulDomains: Int64,
            totalDomains: Int64,
            units: [Cloudflare.Attributes]
        ) {
            self.date = date
            self.domainCategories = domainCategories
            self.lastUpdated = lastUpdated
            self.normalization = normalization
            self.successfulDomains = successfulDomains
            self.totalDomains = totalDomains
            self.units = units
        }
    }
}

extension CloudflareContracts30.Radar.AgentReadiness.Summary.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: CloudflareContracts30.Radar.AgentReadiness.Summary.Reply.Get.Result.Meta
        @Named("summary_0")
        public var summary0: [String: String]

        public init(meta: CloudflareContracts30.Radar.AgentReadiness.Summary.Reply.Get.Result.Meta, summary0: [String: String]) {
            self.meta = meta
            self.summary0 = summary0
        }
    }
}

extension CloudflareContracts30.Radar {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AgentReadiness: AgentReadiness.Interface, Sendable {
        public protocol Interface {
            var summary: CloudflareContracts30.Radar.AgentReadiness.Summary { get }
        }
    }
}

extension CloudflareContracts30.Radar.AgentReadiness: HTTP.Interface {}
