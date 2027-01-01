public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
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

extension CloudflareContracts35.Radar.VerifiedBots.Top {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Categories: Categories.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: CloudflareContracts35.Radar.VerifiedBots.Top.Categories.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts35.Radar.VerifiedBots.Top.Categories.Reply.Get
        }
    }
}

extension CloudflareContracts35.Radar.VerifiedBots.Top.Categories: HTTP.Interface {}

extension CloudflareContracts35.Radar.VerifiedBots.Top.Categories.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/verified_bots/top/categories"
        HTTP.Query.form(CloudflareContracts35.Radar.VerifiedBots.Top.Categories.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts35.Radar.VerifiedBots.Top.Categories.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts35.Radar.VerifiedBots.Top.Categories.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Radar.VerifiedBots.Top.Categories {
    public enum Request {}
}

extension CloudflareContracts35.Radar.VerifiedBots.Top.Categories.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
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
        public var format: CloudflareContracts35.Radar.VerifiedBots.Top.Categories.Request.GetQuery.Format?

        public init(
            limit: Int64? = nil,
            name: [String]? = nil,
            dateRange: [String]? = nil,
            dateStart: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            dateEnd: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            asn: [String]? = nil,
            location: [String]? = nil,
            continent: [String]? = nil,
            format: CloudflareContracts35.Radar.VerifiedBots.Top.Categories.Request.GetQuery.Format? = nil
        ) {
            self.limit = limit
            self.name = name
            self.dateRange = dateRange
            self.dateStart = dateStart
            self.dateEnd = dateEnd
            self.asn = asn
            self.location = location
            self.continent = continent
            self.format = format
        }
    }
}

extension CloudflareContracts35.Radar.VerifiedBots.Top.Categories {
    public enum Reply {}
}

extension CloudflareContracts35.Radar.VerifiedBots.Top.Categories.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts35.Radar.VerifiedBots.Top.Categories.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts35.Radar.VerifiedBots.Top.Categories.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts35.Radar.VerifiedBots.Top.Categories.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts35.Radar.VerifiedBots.Top.Categories.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json = "JSON"
        case csv = "CSV"
    }
}

extension CloudflareContracts35.Radar.VerifiedBots.Top.Categories.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Top0: Hashable, Sendable, JSON.Coded {
        @Named("botCategory")
        public var botCategory: String
        public var value: String

        public init(botCategory: String, value: String) {
            self.botCategory = botCategory
            self.value = value
        }
    }
}

extension CloudflareContracts35.Radar.VerifiedBots.Top.Categories.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var meta: Cloudflare.Meta6
        @Named("top_0")
        public var top0: [CloudflareContracts35.Radar.VerifiedBots.Top.Categories.Reply.Get.Result.Top0]

        public init(meta: Cloudflare.Meta6, top0: [CloudflareContracts35.Radar.VerifiedBots.Top.Categories.Reply.Get.Result.Top0]) {
            self.meta = meta
            self.top0 = top0
        }
    }
}

extension CloudflareContracts35.Radar.VerifiedBots {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Top: Top.Interface, Sendable {
        public protocol Interface {
            var bots: CloudflareContracts35.Radar.VerifiedBots.Top.Bots { get }
            var categories: CloudflareContracts35.Radar.VerifiedBots.Top.Categories { get }
        }
    }
}

extension CloudflareContracts35.Radar.VerifiedBots.Top: HTTP.Interface {}

extension CloudflareContracts35.Radar {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct VerifiedBots: VerifiedBots.Interface, Sendable {
        public protocol Interface {
            var top: CloudflareContracts35.Radar.VerifiedBots.Top { get }
        }
    }
}

extension CloudflareContracts35.Radar.VerifiedBots: HTTP.Interface {}

extension CloudflareContracts35.Radar.ZeroWire {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Briefings: Briefings.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts35.Radar.ZeroWire.Briefings.Request.GetQuery) async throws(Cloudflare.Failure) -> CloudflareContracts35.Radar.ZeroWire.Briefings.Reply.GetQuery
            func get(slug: String) async throws(Cloudflare.Failure) -> CloudflareContracts35.Radar.ZeroWire.Briefings.Reply.GetSlug
        }
    }
}

extension CloudflareContracts35.Radar.ZeroWire.Briefings: HTTP.Interface {}

extension CloudflareContracts35.Radar.ZeroWire.Briefings.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/zero_wire/briefings"
        HTTP.Query.form(CloudflareContracts35.Radar.ZeroWire.Briefings.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts35.Radar.ZeroWire.Briefings.Reply.GetQuery.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts35.Radar.ZeroWire.Briefings.Reply.GetQuery.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Radar.ZeroWire.Briefings.GetSlug: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/radar/zero_wire/briefings"
        \.slug
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts35.Radar.ZeroWire.Briefings.Reply.GetSlug.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts35.Radar.ZeroWire.Briefings.Reply.GetSlug.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Radar.ZeroWire.Briefings {
    public enum Request {}
}

extension CloudflareContracts35.Radar.ZeroWire.Briefings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var query: String?
        public var tag: [String]?
        public var cve: String?
        @Named("mainAction")
        public var mainAction: [CloudflareContracts35.Radar.ZeroWire.Briefings.Request.GetQuery.MainAction]?
        public var limit: Int64?
        public var offset: Int64?

        public init(
            query: String? = nil,
            tag: [String]? = nil,
            cve: String? = nil,
            mainAction: [CloudflareContracts35.Radar.ZeroWire.Briefings.Request.GetQuery.MainAction]? = nil,
            limit: Int64? = nil,
            offset: Int64? = nil
        ) {
            self.query = query
            self.tag = tag
            self.cve = cve
            self.mainAction = mainAction
            self.limit = limit
            self.offset = offset
        }
    }
}

extension CloudflareContracts35.Radar.ZeroWire.Briefings {
    public enum Reply {}
}

extension CloudflareContracts35.Radar.ZeroWire.Briefings.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts35.Radar.ZeroWire.Briefings.Reply.GetQuery.Result
        public var success: Bool

        public init(result: CloudflareContracts35.Radar.ZeroWire.Briefings.Reply.GetQuery.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts35.Radar.ZeroWire.Briefings.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetSlug: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts35.Radar.ZeroWire.Briefings.Reply.GetSlug.Result
        public var success: Bool

        public init(result: CloudflareContracts35.Radar.ZeroWire.Briefings.Reply.GetSlug.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts35.Radar.ZeroWire.Briefings.Request.GetQuery.MainAction {
    public var description: String { rawValue }
}

extension CloudflareContracts35.Radar.ZeroWire.Briefings.Request.GetQuery {
    public enum MainAction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case patch = "PATCH"
        case assess = "ASSESS"
        case update = "UPDATE"
        case review = "REVIEW"
    }
}

extension CloudflareContracts35.Radar.ZeroWire.Briefings.Reply.GetQuery.Result.Briefings.MainAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PATCH": .patch
            case "ASSESS": .assess
            case "UPDATE": .update
            case "REVIEW": .review
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .patch: "PATCH"
        case .assess: "ASSESS"
        case .update: "UPDATE"
        case .review: "REVIEW"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts35.Radar.ZeroWire.Briefings.Reply.GetQuery.Result.Briefings {
    public enum MainAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case patch
        case assess
        case update
        case review
        case other(String)
    }
}

extension CloudflareContracts35.Radar.ZeroWire.Briefings.Reply.GetQuery.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Briefings: Hashable, Sendable, JSON.Coded {
        public var cves: [String]
        @Named("dateModified")
        public var dateModified: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("datePublished")
        public var datePublished: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("lastReviewed")
        public var lastReviewed: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("mitigationAvailable")
        public var mitigationAvailable: Bool
        @Named("recommendedAction")
        public var recommendedAction: String
        public var risk: String
        public var slug: String
        public var summary: String
        public var tags: [String]
        public var title: String
        @Named("mainAction")
        public var mainAction: CloudflareContracts35.Radar.ZeroWire.Briefings.Reply.GetQuery.Result.Briefings.MainAction?

        public init(
            cves: [String],
            dateModified: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            datePublished: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            lastReviewed: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            mitigationAvailable: Bool,
            recommendedAction: String,
            risk: String,
            slug: String,
            summary: String,
            tags: [String],
            title: String,
            mainAction: CloudflareContracts35.Radar.ZeroWire.Briefings.Reply.GetQuery.Result.Briefings.MainAction? = nil
        ) {
            self.cves = cves
            self.dateModified = dateModified
            self.datePublished = datePublished
            self.lastReviewed = lastReviewed
            self.mitigationAvailable = mitigationAvailable
            self.recommendedAction = recommendedAction
            self.risk = risk
            self.slug = slug
            self.summary = summary
            self.tags = tags
            self.title = title
            self.mainAction = mainAction
        }
    }
}

extension CloudflareContracts35.Radar.ZeroWire.Briefings.Reply.GetQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var briefings: [CloudflareContracts35.Radar.ZeroWire.Briefings.Reply.GetQuery.Result.Briefings]
        @Named("totalCount")
        public var totalCount: Int64

        public init(briefings: [CloudflareContracts35.Radar.ZeroWire.Briefings.Reply.GetQuery.Result.Briefings], totalCount: Int64) {
            self.briefings = briefings
            self.totalCount = totalCount
        }
    }
}

extension CloudflareContracts35.Radar.ZeroWire.Briefings.Reply.GetSlug.Result.Briefing.MainAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PATCH": .patch
            case "ASSESS": .assess
            case "UPDATE": .update
            case "REVIEW": .review
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .patch: "PATCH"
        case .assess: "ASSESS"
        case .update: "UPDATE"
        case .review: "REVIEW"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts35.Radar.ZeroWire.Briefings.Reply.GetSlug.Result.Briefing.ProductCoverage.Mitigations.Waf.Rules.DefaultAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BLOCK": .block
            case "LOG": .log
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .block: "BLOCK"
        case .log: "LOG"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts35.Radar.ZeroWire.Briefings.Reply.GetSlug.Result.Briefing.ProductCoverage.Mitigations.Waf.Rules.Plans {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FREE": .free
            case "PAID": .paid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .free: "FREE"
        case .paid: "PAID"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts35.Radar.ZeroWire.Briefings.Reply.GetSlug.Result.Briefing.ProductCoverage.Mitigations.Waf.Rules {
    public enum DefaultAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case block
        case log
        case other(String)
    }
}

extension CloudflareContracts35.Radar.ZeroWire.Briefings.Reply.GetSlug.Result.Briefing.ProductCoverage.Mitigations.Waf.Rules {
    public enum Plans: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case free
        case paid
        case other(String)
    }
}

extension CloudflareContracts35.Radar.ZeroWire.Briefings.Reply.GetSlug.Result.Briefing.ProductCoverage.Mitigations.Waf {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rules: Hashable, Sendable, JSON.Coded {
        public var cves: [String]
        public var name: String
        public var plans: [CloudflareContracts35.Radar.ZeroWire.Briefings.Reply.GetSlug.Result.Briefing.ProductCoverage.Mitigations.Waf.Rules.Plans]
        @Named("defaultAction")
        public var defaultAction: CloudflareContracts35.Radar.ZeroWire.Briefings.Reply.GetSlug.Result.Briefing.ProductCoverage.Mitigations.Waf.Rules.DefaultAction?

        public init(
            cves: [String],
            name: String,
            plans: [CloudflareContracts35.Radar.ZeroWire.Briefings.Reply.GetSlug.Result.Briefing.ProductCoverage.Mitigations.Waf.Rules.Plans],
            defaultAction: CloudflareContracts35.Radar.ZeroWire.Briefings.Reply.GetSlug.Result.Briefing.ProductCoverage.Mitigations.Waf.Rules.DefaultAction? = nil
        ) {
            self.cves = cves
            self.name = name
            self.plans = plans
            self.defaultAction = defaultAction
        }
    }
}

extension CloudflareContracts35.Radar.ZeroWire.Briefings.Reply.GetSlug.Result.Briefing.ProductCoverage.Mitigations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Waf: Hashable, Sendable, JSON.Coded {
        public var rules: [CloudflareContracts35.Radar.ZeroWire.Briefings.Reply.GetSlug.Result.Briefing.ProductCoverage.Mitigations.Waf.Rules]

        public init(rules: [CloudflareContracts35.Radar.ZeroWire.Briefings.Reply.GetSlug.Result.Briefing.ProductCoverage.Mitigations.Waf.Rules]) {
            self.rules = rules
        }
    }
}

extension CloudflareContracts35.Radar.ZeroWire.Briefings.Reply.GetSlug.Result.Briefing.ProductCoverage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallToAction: Hashable, Sendable, JSON.Coded {
        public var links: [Cloudflare.BlogPost]
        public var description: String?

        public init(links: [Cloudflare.BlogPost], description: String? = nil) {
            self.links = links
            self.description = description
        }
    }
}

extension CloudflareContracts35.Radar.ZeroWire.Briefings.Reply.GetSlug.Result.Briefing.ProductCoverage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mitigations: Hashable, Sendable, JSON.Coded {
        public var waf: CloudflareContracts35.Radar.ZeroWire.Briefings.Reply.GetSlug.Result.Briefing.ProductCoverage.Mitigations.Waf?

        public init(waf: CloudflareContracts35.Radar.ZeroWire.Briefings.Reply.GetSlug.Result.Briefing.ProductCoverage.Mitigations.Waf? = nil) {
            self.waf = waf
        }
    }
}

extension CloudflareContracts35.Radar.ZeroWire.Briefings.Reply.GetSlug.Result.Briefing.RecommendedAction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Steps: Hashable, Sendable, JSON.Coded {
        public var links: [Cloudflare.BlogPost]
        public var text: String

        public init(links: [Cloudflare.BlogPost], text: String) {
            self.links = links
            self.text = text
        }
    }
}

extension CloudflareContracts35.Radar.ZeroWire.Briefings.Reply.GetSlug.Result.Briefing.Updates {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var text: String
        public var url: String

        public init(text: String, url: String) {
            self.text = text
            self.url = url
        }
    }
}

extension CloudflareContracts35.Radar.ZeroWire.Briefings.Reply.GetSlug.Result.Briefing {
    public enum MainAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case patch
        case assess
        case update
        case review
        case other(String)
    }
}

extension CloudflareContracts35.Radar.ZeroWire.Briefings.Reply.GetSlug.Result.Briefing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductCoverage: Hashable, Sendable, JSON.Coded {
        public var mitigations: CloudflareContracts35.Radar.ZeroWire.Briefings.Reply.GetSlug.Result.Briefing.ProductCoverage.Mitigations
        @Named("callToAction")
        public var callToAction: CloudflareContracts35.Radar.ZeroWire.Briefings.Reply.GetSlug.Result.Briefing.ProductCoverage.CallToAction?
        public var text: String?

        public init(
            mitigations: CloudflareContracts35.Radar.ZeroWire.Briefings.Reply.GetSlug.Result.Briefing.ProductCoverage.Mitigations,
            callToAction: CloudflareContracts35.Radar.ZeroWire.Briefings.Reply.GetSlug.Result.Briefing.ProductCoverage.CallToAction? = nil,
            text: String? = nil
        ) {
            self.mitigations = mitigations
            self.callToAction = callToAction
            self.text = text
        }
    }
}

extension CloudflareContracts35.Radar.ZeroWire.Briefings.Reply.GetSlug.Result.Briefing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecommendedAction: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var steps: [CloudflareContracts35.Radar.ZeroWire.Briefings.Reply.GetSlug.Result.Briefing.RecommendedAction.Steps]
        @Named("assessmentPrompt")
        public var assessmentPrompt: String?

        public init(description: String, steps: [CloudflareContracts35.Radar.ZeroWire.Briefings.Reply.GetSlug.Result.Briefing.RecommendedAction.Steps], assessmentPrompt: String? = nil) {
            self.description = description
            self.steps = steps
            self.assessmentPrompt = assessmentPrompt
        }
    }
}

extension CloudflareContracts35.Radar.ZeroWire.Briefings.Reply.GetSlug.Result.Briefing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sources: Hashable, Sendable, JSON.Coded {
        public var links: [Cloudflare.BlogPost]
        public var title: String
        public var description: String?

        public init(links: [Cloudflare.BlogPost], title: String, description: String? = nil) {
            self.links = links
            self.title = title
            self.description = description
        }
    }
}

extension CloudflareContracts35.Radar.ZeroWire.Briefings.Reply.GetSlug.Result.Briefing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Updates: Hashable, Sendable, JSON.Coded {
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var links: [CloudflareContracts35.Radar.ZeroWire.Briefings.Reply.GetSlug.Result.Briefing.Updates.Links]
        public var text: String

        public init(date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>, links: [CloudflareContracts35.Radar.ZeroWire.Briefings.Reply.GetSlug.Result.Briefing.Updates.Links], text: String) {
            self.date = date
            self.links = links
            self.text = text
        }
    }
}

extension CloudflareContracts35.Radar.ZeroWire.Briefings.Reply.GetSlug.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Briefing: Hashable, Sendable, JSON.Coded {
        public var cves: [String]
        @Named("dateModified")
        public var dateModified: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("datePublished")
        public var datePublished: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("lastReviewed")
        public var lastReviewed: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("mitigationAvailable")
        public var mitigationAvailable: Bool
        @Named("recommendedAction")
        public var recommendedAction: CloudflareContracts35.Radar.ZeroWire.Briefings.Reply.GetSlug.Result.Briefing.RecommendedAction
        public var risk: String
        public var slug: String
        public var sources: [CloudflareContracts35.Radar.ZeroWire.Briefings.Reply.GetSlug.Result.Briefing.Sources]
        public var summary: String
        public var tags: [String]
        public var title: String
        public var updates: [CloudflareContracts35.Radar.ZeroWire.Briefings.Reply.GetSlug.Result.Briefing.Updates]
        @Named("affectedDeployments")
        public var affectedDeployments: String?
        @Named("blogPost")
        public var blogPost: Cloudflare.BlogPost?
        public var details: String?
        @Named("mainAction")
        public var mainAction: CloudflareContracts35.Radar.ZeroWire.Briefings.Reply.GetSlug.Result.Briefing.MainAction?
        @Named("productCoverage")
        public var productCoverage: CloudflareContracts35.Radar.ZeroWire.Briefings.Reply.GetSlug.Result.Briefing.ProductCoverage?
        @Named("serviceStatus")
        public var serviceStatus: String?

        public init(
            cves: [String],
            dateModified: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            datePublished: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            lastReviewed: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            mitigationAvailable: Bool,
            recommendedAction: CloudflareContracts35.Radar.ZeroWire.Briefings.Reply.GetSlug.Result.Briefing.RecommendedAction,
            risk: String,
            slug: String,
            sources: [CloudflareContracts35.Radar.ZeroWire.Briefings.Reply.GetSlug.Result.Briefing.Sources],
            summary: String,
            tags: [String],
            title: String,
            updates: [CloudflareContracts35.Radar.ZeroWire.Briefings.Reply.GetSlug.Result.Briefing.Updates],
            affectedDeployments: String? = nil,
            blogPost: Cloudflare.BlogPost? = nil,
            details: String? = nil,
            mainAction: CloudflareContracts35.Radar.ZeroWire.Briefings.Reply.GetSlug.Result.Briefing.MainAction? = nil,
            productCoverage: CloudflareContracts35.Radar.ZeroWire.Briefings.Reply.GetSlug.Result.Briefing.ProductCoverage? = nil,
            serviceStatus: String? = nil
        ) {
            self.cves = cves
            self.dateModified = dateModified
            self.datePublished = datePublished
            self.lastReviewed = lastReviewed
            self.mitigationAvailable = mitigationAvailable
            self.recommendedAction = recommendedAction
            self.risk = risk
            self.slug = slug
            self.sources = sources
            self.summary = summary
            self.tags = tags
            self.title = title
            self.updates = updates
            self.affectedDeployments = affectedDeployments
            self.blogPost = blogPost
            self.details = details
            self.mainAction = mainAction
            self.productCoverage = productCoverage
            self.serviceStatus = serviceStatus
        }
    }
}

extension CloudflareContracts35.Radar.ZeroWire.Briefings.Reply.GetSlug {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var briefing: CloudflareContracts35.Radar.ZeroWire.Briefings.Reply.GetSlug.Result.Briefing

        public init(briefing: CloudflareContracts35.Radar.ZeroWire.Briefings.Reply.GetSlug.Result.Briefing) {
            self.briefing = briefing
        }
    }
}
