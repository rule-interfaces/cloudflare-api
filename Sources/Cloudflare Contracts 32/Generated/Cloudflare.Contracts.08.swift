public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_6
public import Cloudflare_Types_8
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

extension CloudflareContracts32.Radar.Cves {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Cwes: Cwes.Interface, Sendable {
        public protocol Interface {
            func get(cweId: String, _ query: CloudflareContracts32.Radar.Cves.Cwes.Request.GetQuery) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Cves.Cwes.Reply.Get
        }
    }
}

extension CloudflareContracts32.Radar.Cves.Cwes: HTTP.Interface {}

extension CloudflareContracts32.Radar.Cves.Cwes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/cves/cwes"
        \.cweId
        HTTP.Query.form(CloudflareContracts32.Radar.Cves.Cwes.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts32.Radar.Cves.Cwes.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts32.Radar.Cves.Cwes.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts32.Radar.Cves.Cwes {
    public enum Request {}
}

extension CloudflareContracts32.Radar.Cves.Cwes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var format: CloudflareContracts32.Radar.Cves.Cwes.Request.GetQuery.Format?

        public init(format: CloudflareContracts32.Radar.Cves.Cwes.Request.GetQuery.Format? = nil) {
            self.format = format
        }
    }
}

extension CloudflareContracts32.Radar.Cves.Cwes {
    public enum Reply {}
}

extension CloudflareContracts32.Radar.Cves.Cwes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts32.Radar.Cves.Cwes.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts32.Radar.Cves.Cwes.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts32.Radar.Cves.Cwes.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Cves.Cwes.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts32.Radar.Cves.Cwes.Reply.Get.Result.Cwe.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "WEAKNESS": .weakness
            case "CATEGORY": .category
            case "GROUPING": .grouping
            case "VIEW": .view
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .weakness: "WEAKNESS"
        case .category: "CATEGORY"
        case .grouping: "GROUPING"
        case .view: "VIEW"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts32.Radar.Cves.Cwes.Reply.Get.Result.Cwe {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case weakness
        case category
        case grouping
        case view
        case other(String)
    }
}

extension CloudflareContracts32.Radar.Cves.Cwes.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cwe: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var kind: CloudflareContracts32.Radar.Cves.Cwes.Reply.Get.Result.Cwe.Kind
        public var name: String
        public var status: String
        public var abstraction: String?
        @Named("affectedResources")
        public var affectedResources: [String]?
        @Named("alternateTerms")
        public var alternateTerms: [Cloudflare.AlternateTerms]?
        @Named("attackPatterns")
        public var attackPatterns: [String]?
        @Named("backgroundDetails")
        public var backgroundDetails: [String]?
        public var consequences: [Cloudflare.Consequences]?
        public var description: String?
        @Named("detectionMethods")
        public var detectionMethods: [Cloudflare.DetectionMethods]?
        @Named("extendedDescription")
        public var extendedDescription: String?
        @Named("functionalAreas")
        public var functionalAreas: [String]?
        public var introduction: [Cloudflare.Introduction]?
        @Named("likelihoodOfExploit")
        public var likelihoodOfExploit: String?
        @Named("mappingUsage")
        public var mappingUsage: String?
        public var mitigations: [Cloudflare.Mitigations]?
        public var modified: String?
        public var notes: [Cloudflare.Notes]?
        @Named("observedExamples")
        public var observedExamples: [Cloudflare.ObservedExamples]?
        public var ordinalities: [Cloudflare.Ordinalities]?
        public var parents: [Cloudflare.AttackTechniques]?
        public var platforms: Cloudflare.Platforms?
        public var references: [Cloudflare.References]?
        @Named("relatedWeaknesses")
        public var relatedWeaknesses: [Cloudflare.RelatedWeaknesses]?
        public var submitted: String?
        @Named("taxonomyMappings")
        public var taxonomyMappings: [Cloudflare.TaxonomyMappings]?
        @Named("technicalNuance")
        public var technicalNuance: String?

        public init(
            id: String,
            kind: CloudflareContracts32.Radar.Cves.Cwes.Reply.Get.Result.Cwe.Kind,
            name: String,
            status: String,
            abstraction: String? = nil,
            affectedResources: [String]? = nil,
            alternateTerms: [Cloudflare.AlternateTerms]? = nil,
            attackPatterns: [String]? = nil,
            backgroundDetails: [String]? = nil,
            consequences: [Cloudflare.Consequences]? = nil,
            description: String? = nil,
            detectionMethods: [Cloudflare.DetectionMethods]? = nil,
            extendedDescription: String? = nil,
            functionalAreas: [String]? = nil,
            introduction: [Cloudflare.Introduction]? = nil,
            likelihoodOfExploit: String? = nil,
            mappingUsage: String? = nil,
            mitigations: [Cloudflare.Mitigations]? = nil,
            modified: String? = nil,
            notes: [Cloudflare.Notes]? = nil,
            observedExamples: [Cloudflare.ObservedExamples]? = nil,
            ordinalities: [Cloudflare.Ordinalities]? = nil,
            parents: [Cloudflare.AttackTechniques]? = nil,
            platforms: Cloudflare.Platforms? = nil,
            references: [Cloudflare.References]? = nil,
            relatedWeaknesses: [Cloudflare.RelatedWeaknesses]? = nil,
            submitted: String? = nil,
            taxonomyMappings: [Cloudflare.TaxonomyMappings]? = nil,
            technicalNuance: String? = nil
        ) {
            self.id = id
            self.kind = kind
            self.name = name
            self.status = status
            self.abstraction = abstraction
            self.affectedResources = affectedResources
            self.alternateTerms = alternateTerms
            self.attackPatterns = attackPatterns
            self.backgroundDetails = backgroundDetails
            self.consequences = consequences
            self.description = description
            self.detectionMethods = detectionMethods
            self.extendedDescription = extendedDescription
            self.functionalAreas = functionalAreas
            self.introduction = introduction
            self.likelihoodOfExploit = likelihoodOfExploit
            self.mappingUsage = mappingUsage
            self.mitigations = mitigations
            self.modified = modified
            self.notes = notes
            self.observedExamples = observedExamples
            self.ordinalities = ordinalities
            self.parents = parents
            self.platforms = platforms
            self.references = references
            self.relatedWeaknesses = relatedWeaknesses
            self.submitted = submitted
            self.taxonomyMappings = taxonomyMappings
            self.technicalNuance = technicalNuance
        }
    }
}

extension CloudflareContracts32.Radar.Cves.Cwes.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var cwe: CloudflareContracts32.Radar.Cves.Cwes.Reply.Get.Result.Cwe

        public init(cwe: CloudflareContracts32.Radar.Cves.Cwes.Reply.Get.Result.Cwe) {
            self.cwe = cwe
        }
    }
}

extension CloudflareContracts32.Radar.Cves {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Summary: Summary.Interface, Sendable {
        public protocol Interface {
            func get(dimension: String, _ query: CloudflareContracts32.Radar.Cves.Summary.Request.GetQuery) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Cves.Summary.Reply.Get
        }
    }
}

extension CloudflareContracts32.Radar.Cves.Summary: HTTP.Interface {}

extension CloudflareContracts32.Radar.Cves.Summary.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/cves/summary"
        \.dimension
        HTTP.Query.form(CloudflareContracts32.Radar.Cves.Summary.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts32.Radar.Cves.Summary.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts32.Radar.Cves.Summary.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts32.Radar.Cves.Summary {
    public enum Request {}
}

extension CloudflareContracts32.Radar.Cves.Summary.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var name: [String]?
        @Named("dateRange")
        public var dateRange: [String]?
        @Named("dateStart")
        public var dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("dateEnd")
        public var dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        public var severity: [CloudflareContracts32.Radar.Cves.Summary.Request.GetQuery.Severity]?
        public var state: [CloudflareContracts32.Radar.Cves.Summary.Request.GetQuery.State]?
        public var kev: Bool?
        public var assigner: [String]?
        @Named("cvssSource")
        public var cvssSource: [String]?
        @Named("limitPerGroup")
        public var limitPerGroup: Int64?
        public var normalization: CloudflareContracts32.Radar.Cves.Summary.Request.GetQuery.Normalization?
        public var format: CloudflareContracts32.Radar.Cves.Summary.Request.GetQuery.Format?

        public init(
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            severity: [CloudflareContracts32.Radar.Cves.Summary.Request.GetQuery.Severity]? = nil,
            state: [CloudflareContracts32.Radar.Cves.Summary.Request.GetQuery.State]? = nil,
            kev: Bool? = nil,
            assigner: [String]? = nil,
            cvssSource: [String]? = nil,
            limitPerGroup: Int64? = nil,
            normalization: CloudflareContracts32.Radar.Cves.Summary.Request.GetQuery.Normalization? = nil,
            format: CloudflareContracts32.Radar.Cves.Summary.Request.GetQuery.Format? = nil
        ) {
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.severity = severity
            self.state = state
            self.kev = kev
            self.assigner = assigner
            self.cvssSource = cvssSource
            self.limitPerGroup = limitPerGroup
            self.normalization = normalization
            self.format = format
        }
    }
}

extension CloudflareContracts32.Radar.Cves.Summary {
    public enum Reply {}
}

extension CloudflareContracts32.Radar.Cves.Summary.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts32.Radar.Cves.Summary.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts32.Radar.Cves.Summary.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts32.Radar.Cves.Summary.Request.GetQuery.Severity {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Cves.Summary.Request.GetQuery.State {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Cves.Summary.Request.GetQuery.Normalization {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Cves.Summary.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Cves.Summary.Request.GetQuery {
    public enum Severity: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case critical = "CRITICAL"
        case high = "HIGH"
        case medium = "MEDIUM"
        case low = "LOW"
        case none = "NONE"
        case unscored = "UNSCORED"
    }
}

extension CloudflareContracts32.Radar.Cves.Summary.Request.GetQuery {
    public enum State: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case published = "PUBLISHED"
        case rejected = "REJECTED"
    }
}

extension CloudflareContracts32.Radar.Cves.Summary.Request.GetQuery {
    public enum Normalization: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case rawValues = "RAW_VALUES"
        case percentage = "PERCENTAGE"
    }
}

extension CloudflareContracts32.Radar.Cves.Summary.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts32.Radar.Cves.Summary.Reply.Get.Result.Meta.Normalization {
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

extension CloudflareContracts32.Radar.Cves.Summary.Reply.Get.Result.Meta {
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

extension CloudflareContracts32.Radar.Cves.Summary.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        @Named("confidenceInfo")
        public var confidenceInfo: Cloudflare.ConfidenceInfo
        @Named("dateRange")
        public var dateRange: [Cloudflare.DateRange]
        public var normalization: CloudflareContracts32.Radar.Cves.Summary.Reply.Get.Result.Meta.Normalization
        public var totals: [String: String]
        public var units: [Cloudflare.Attributes]
        public var labels: [String: String]?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            confidenceInfo: Cloudflare.ConfidenceInfo,
            dateRange: [Cloudflare.DateRange],
            normalization: CloudflareContracts32.Radar.Cves.Summary.Reply.Get.Result.Meta.Normalization,
            totals: [String: String],
            units: [Cloudflare.Attributes],
            labels: [String: String]? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.confidenceInfo = confidenceInfo
            self.dateRange = dateRange
            self.normalization = normalization
            self.totals = totals
            self.units = units
            self.labels = labels
            self.lastUpdated = lastUpdated
        }
    }
}

extension CloudflareContracts32.Radar.Cves.Summary.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: CloudflareContracts32.Radar.Cves.Summary.Reply.Get.Result.Meta
        @Rest
        public var additional: [String: [String: String]]

        public init(meta: CloudflareContracts32.Radar.Cves.Summary.Reply.Get.Result.Meta, additional: [String: [String: String]] = [:]) {
            self.meta = meta
            self.additional = additional
        }
    }
}

extension CloudflareContracts32.Radar.Cves {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Timeseries: Timeseries.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts32.Radar.Cves.Timeseries.Request.GetQuery) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Cves.Timeseries.Reply.Get
        }
    }
}

extension CloudflareContracts32.Radar.Cves.Timeseries: HTTP.Interface {}

extension CloudflareContracts32.Radar.Cves.Timeseries.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/cves/timeseries"
        HTTP.Query.form(CloudflareContracts32.Radar.Cves.Timeseries.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts32.Radar.Cves.Timeseries.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts32.Radar.Cves.Timeseries.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts32.Radar.Cves.Timeseries {
    public enum Request {}
}

extension CloudflareContracts32.Radar.Cves.Timeseries.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts32.Radar.Cves.Timeseries.Request.GetQuery.AggInterval?
        public var name: [String]?
        @Named("dateRange")
        public var dateRange: [String]?
        @Named("dateStart")
        public var dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("dateEnd")
        public var dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        public var severity: [CloudflareContracts32.Radar.Cves.Timeseries.Request.GetQuery.Severity]?
        public var state: [CloudflareContracts32.Radar.Cves.Timeseries.Request.GetQuery.State]?
        public var kev: Bool?
        public var assigner: [String]?
        @Named("cvssSource")
        public var cvssSource: [String]?
        public var format: CloudflareContracts32.Radar.Cves.Timeseries.Request.GetQuery.Format?

        public init(
            aggInterval: CloudflareContracts32.Radar.Cves.Timeseries.Request.GetQuery.AggInterval? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            severity: [CloudflareContracts32.Radar.Cves.Timeseries.Request.GetQuery.Severity]? = nil,
            state: [CloudflareContracts32.Radar.Cves.Timeseries.Request.GetQuery.State]? = nil,
            kev: Bool? = nil,
            assigner: [String]? = nil,
            cvssSource: [String]? = nil,
            format: CloudflareContracts32.Radar.Cves.Timeseries.Request.GetQuery.Format? = nil
        ) {
            self.aggInterval = aggInterval
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.severity = severity
            self.state = state
            self.kev = kev
            self.assigner = assigner
            self.cvssSource = cvssSource
            self.format = format
        }
    }
}

extension CloudflareContracts32.Radar.Cves.Timeseries {
    public enum Reply {}
}

extension CloudflareContracts32.Radar.Cves.Timeseries.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts32.Radar.Cves.Timeseries.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts32.Radar.Cves.Timeseries.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts32.Radar.Cves.Timeseries.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Cves.Timeseries.Request.GetQuery.Severity {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Cves.Timeseries.Request.GetQuery.State {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Cves.Timeseries.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Cves.Timeseries.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _1H = "1h"
        case _1D = "1d"
        case _1W = "1w"
        case _1M = "1M"
        case _1Y = "1y"
    }
}

extension CloudflareContracts32.Radar.Cves.Timeseries.Request.GetQuery {
    public enum Severity: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case critical = "CRITICAL"
        case high = "HIGH"
        case medium = "MEDIUM"
        case low = "LOW"
        case none = "NONE"
        case unscored = "UNSCORED"
    }
}

extension CloudflareContracts32.Radar.Cves.Timeseries.Request.GetQuery {
    public enum State: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case published = "PUBLISHED"
        case rejected = "REJECTED"
    }
}

extension CloudflareContracts32.Radar.Cves.Timeseries.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts32.Radar.Cves.Timeseries.Reply.Get.Result.Meta.AggInterval {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ONE_HOUR": .oneHour
            case "ONE_DAY": .oneDay
            case "ONE_WEEK": .oneWeek
            case "ONE_MONTH": .oneMonth
            case "ONE_YEAR": .oneYear
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .oneHour: "ONE_HOUR"
        case .oneDay: "ONE_DAY"
        case .oneWeek: "ONE_WEEK"
        case .oneMonth: "ONE_MONTH"
        case .oneYear: "ONE_YEAR"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts32.Radar.Cves.Timeseries.Reply.Get.Result.Meta.Normalization {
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

extension CloudflareContracts32.Radar.Cves.Timeseries.Reply.Get.Result.Meta {
    public enum AggInterval: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case oneHour
        case oneDay
        case oneWeek
        case oneMonth
        case oneYear
        case other(String)
    }
}

extension CloudflareContracts32.Radar.Cves.Timeseries.Reply.Get.Result.Meta {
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

extension CloudflareContracts32.Radar.Cves.Timeseries.Reply.Get.Result {
    @Coded(keys: .snake)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts32.Radar.Cves.Timeseries.Reply.Get.Result.Meta.AggInterval
        @Named("confidenceInfo")
        public var confidenceInfo: Cloudflare.ConfidenceInfo
        @Named("dateRange")
        public var dateRange: [Cloudflare.DateRange]
        public var normalization: CloudflareContracts32.Radar.Cves.Timeseries.Reply.Get.Result.Meta.Normalization
        public var units: [Cloudflare.Attributes]
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            aggInterval: CloudflareContracts32.Radar.Cves.Timeseries.Reply.Get.Result.Meta.AggInterval,
            confidenceInfo: Cloudflare.ConfidenceInfo,
            dateRange: [Cloudflare.DateRange],
            normalization: CloudflareContracts32.Radar.Cves.Timeseries.Reply.Get.Result.Meta.Normalization,
            units: [Cloudflare.Attributes],
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.aggInterval = aggInterval
            self.confidenceInfo = confidenceInfo
            self.dateRange = dateRange
            self.normalization = normalization
            self.units = units
            self.lastUpdated = lastUpdated
        }
    }
}

extension CloudflareContracts32.Radar.Cves.Timeseries.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: CloudflareContracts32.Radar.Cves.Timeseries.Reply.Get.Result.Meta
        @Rest
        public var additional: [String: Cloudflare.Result52]

        public init(meta: CloudflareContracts32.Radar.Cves.Timeseries.Reply.Get.Result.Meta, additional: [String: Cloudflare.Result52] = [:]) {
            self.meta = meta
            self.additional = additional
        }
    }
}

extension CloudflareContracts32.Radar.Cves {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TimeseriesGroups: TimeseriesGroups.Interface, Sendable {
        public protocol Interface {
            func get(
                dimension: String,
                _ query: CloudflareContracts32.Radar.Cves.TimeseriesGroups.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts32.Radar.Cves.TimeseriesGroups.Reply.Get
        }
    }
}

extension CloudflareContracts32.Radar.Cves.TimeseriesGroups: HTTP.Interface {}

extension CloudflareContracts32.Radar.Cves.TimeseriesGroups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/cves/timeseries_groups"
        \.dimension
        HTTP.Query.form(CloudflareContracts32.Radar.Cves.TimeseriesGroups.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts32.Radar.Cves.TimeseriesGroups.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts32.Radar.Cves.TimeseriesGroups.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts32.Radar.Cves.TimeseriesGroups {
    public enum Request {}
}

extension CloudflareContracts32.Radar.Cves.TimeseriesGroups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts32.Radar.Cves.TimeseriesGroups.Request.GetQuery.AggInterval?
        public var name: [String]?
        @Named("dateRange")
        public var dateRange: [String]?
        @Named("dateStart")
        public var dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("dateEnd")
        public var dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        public var severity: [CloudflareContracts32.Radar.Cves.TimeseriesGroups.Request.GetQuery.Severity]?
        public var state: [CloudflareContracts32.Radar.Cves.TimeseriesGroups.Request.GetQuery.State]?
        public var kev: Bool?
        public var assigner: [String]?
        @Named("cvssSource")
        public var cvssSource: [String]?
        @Named("limitPerGroup")
        public var limitPerGroup: Int64?
        public var normalization: CloudflareContracts32.Radar.Cves.TimeseriesGroups.Request.GetQuery.Normalization?
        public var format: CloudflareContracts32.Radar.Cves.TimeseriesGroups.Request.GetQuery.Format?

        public init(
            aggInterval: CloudflareContracts32.Radar.Cves.TimeseriesGroups.Request.GetQuery.AggInterval? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            severity: [CloudflareContracts32.Radar.Cves.TimeseriesGroups.Request.GetQuery.Severity]? = nil,
            state: [CloudflareContracts32.Radar.Cves.TimeseriesGroups.Request.GetQuery.State]? = nil,
            kev: Bool? = nil,
            assigner: [String]? = nil,
            cvssSource: [String]? = nil,
            limitPerGroup: Int64? = nil,
            normalization: CloudflareContracts32.Radar.Cves.TimeseriesGroups.Request.GetQuery.Normalization? = nil,
            format: CloudflareContracts32.Radar.Cves.TimeseriesGroups.Request.GetQuery.Format? = nil
        ) {
            self.aggInterval = aggInterval
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.severity = severity
            self.state = state
            self.kev = kev
            self.assigner = assigner
            self.cvssSource = cvssSource
            self.limitPerGroup = limitPerGroup
            self.normalization = normalization
            self.format = format
        }
    }
}

extension CloudflareContracts32.Radar.Cves.TimeseriesGroups {
    public enum Reply {}
}

extension CloudflareContracts32.Radar.Cves.TimeseriesGroups.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts32.Radar.Cves.TimeseriesGroups.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts32.Radar.Cves.TimeseriesGroups.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts32.Radar.Cves.TimeseriesGroups.Request.GetQuery.AggInterval {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Cves.TimeseriesGroups.Request.GetQuery.Severity {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Cves.TimeseriesGroups.Request.GetQuery.State {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Cves.TimeseriesGroups.Request.GetQuery.Normalization {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Cves.TimeseriesGroups.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts32.Radar.Cves.TimeseriesGroups.Request.GetQuery {
    public enum AggInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _1D = "1d"
        case _1W = "1w"
        case _1M = "1M"
        case _1Y = "1y"
    }
}

extension CloudflareContracts32.Radar.Cves.TimeseriesGroups.Request.GetQuery {
    public enum Severity: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case critical = "CRITICAL"
        case high = "HIGH"
        case medium = "MEDIUM"
        case low = "LOW"
        case none = "NONE"
        case unscored = "UNSCORED"
    }
}

extension CloudflareContracts32.Radar.Cves.TimeseriesGroups.Request.GetQuery {
    public enum State: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case published = "PUBLISHED"
        case rejected = "REJECTED"
    }
}

extension CloudflareContracts32.Radar.Cves.TimeseriesGroups.Request.GetQuery {
    public enum Normalization: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case rawValues = "RAW_VALUES"
        case percentage = "PERCENTAGE"
    }
}

extension CloudflareContracts32.Radar.Cves.TimeseriesGroups.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts32.Radar.Cves.TimeseriesGroups.Reply.Get.Result.Meta.AggInterval {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ONE_HOUR": .oneHour
            case "ONE_DAY": .oneDay
            case "ONE_WEEK": .oneWeek
            case "ONE_MONTH": .oneMonth
            case "ONE_YEAR": .oneYear
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .oneHour: "ONE_HOUR"
        case .oneDay: "ONE_DAY"
        case .oneWeek: "ONE_WEEK"
        case .oneMonth: "ONE_MONTH"
        case .oneYear: "ONE_YEAR"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts32.Radar.Cves.TimeseriesGroups.Reply.Get.Result.Meta.Normalization {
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

extension CloudflareContracts32.Radar.Cves.TimeseriesGroups.Reply.Get.Result.Meta {
    public enum AggInterval: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case oneHour
        case oneDay
        case oneWeek
        case oneMonth
        case oneYear
        case other(String)
    }
}

extension CloudflareContracts32.Radar.Cves.TimeseriesGroups.Reply.Get.Result.Meta {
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

extension CloudflareContracts32.Radar.Cves.TimeseriesGroups.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        @Named("aggInterval")
        public var aggInterval: CloudflareContracts32.Radar.Cves.TimeseriesGroups.Reply.Get.Result.Meta.AggInterval
        @Named("confidenceInfo")
        public var confidenceInfo: Cloudflare.ConfidenceInfo
        @Named("dateRange")
        public var dateRange: [Cloudflare.DateRange]
        public var normalization: CloudflareContracts32.Radar.Cves.TimeseriesGroups.Reply.Get.Result.Meta.Normalization
        public var units: [Cloudflare.Attributes]
        public var labels: [String: String]?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            aggInterval: CloudflareContracts32.Radar.Cves.TimeseriesGroups.Reply.Get.Result.Meta.AggInterval,
            confidenceInfo: Cloudflare.ConfidenceInfo,
            dateRange: [Cloudflare.DateRange],
            normalization: CloudflareContracts32.Radar.Cves.TimeseriesGroups.Reply.Get.Result.Meta.Normalization,
            units: [Cloudflare.Attributes],
            labels: [String: String]? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.aggInterval = aggInterval
            self.confidenceInfo = confidenceInfo
            self.dateRange = dateRange
            self.normalization = normalization
            self.units = units
            self.labels = labels
            self.lastUpdated = lastUpdated
        }
    }
}

extension CloudflareContracts32.Radar.Cves.TimeseriesGroups.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: CloudflareContracts32.Radar.Cves.TimeseriesGroups.Reply.Get.Result.Meta
        @Rest
        public var additional: [String: Cloudflare.Serie0]

        public init(meta: CloudflareContracts32.Radar.Cves.TimeseriesGroups.Reply.Get.Result.Meta, additional: [String: Cloudflare.Serie0] = [:]) {
            self.meta = meta
            self.additional = additional
        }
    }
}
