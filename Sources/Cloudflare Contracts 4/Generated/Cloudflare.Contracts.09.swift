public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Coder
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Relevance: Relevance.Interface, Sendable {
        public protocol Interface {
            var aggregate: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Relevance.Aggregate { get }
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Relevance: HTTP.Interface {}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Severity {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Aggregate: Aggregate.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                _ query: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Severity.Aggregate.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Severity.Aggregate.Reply.Get
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Severity.Aggregate: HTTP.Interface {}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Severity.Aggregate.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/threat-signals/articles/severity/aggregate"
        HTTP.Query.form(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Severity.Aggregate.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Severity.Aggregate.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Severity.Aggregate.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Severity.Aggregate {
    public enum Request {}
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Severity.Aggregate.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var publishedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var publishedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var read: Bool?
        public var pirId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var minRelevance: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Severity.Aggregate.Request.GetQuery.MinRelevance?

        public init(
            publishedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            publishedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            read: Bool? = nil,
            pirId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            minRelevance: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Severity.Aggregate.Request.GetQuery.MinRelevance? = nil
        ) {
            self.publishedAfter = publishedAfter
            self.publishedBefore = publishedBefore
            self.read = read
            self.pirId = pirId
            self.minRelevance = minRelevance
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Severity.Aggregate {
    public enum Reply {}
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Severity.Aggregate.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors5]
        public var result: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Severity.Aggregate.Reply.Get.Result
        public let success: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Severity.Aggregate.Reply.Get.Success

        public init(errors: [Cloudflare.Errors5], result: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Severity.Aggregate.Reply.Get.Result) {
            self.errors = errors
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors5],
            result: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Severity.Aggregate.Reply.Get.Result,
            success: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Severity.Aggregate.Reply.Get.Success
        ) {
            self.errors = errors
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Severity.Aggregate.Request.GetQuery.MinRelevance {
    public var description: String { rawValue }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Severity.Aggregate.Request.GetQuery {
    public enum MinRelevance: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case low
        case medium
        case high
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Severity.Aggregate.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Priorities: Hashable, Sendable, JSON.Coded {
        public var articles: Cloudflare.Articles2
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(articles: Cloudflare.Articles2, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.articles = articles
            self.id = id
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Severity.Aggregate.Reply.Get.Success {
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

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Severity.Aggregate.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var articles: Cloudflare.Articles2
        public var priorities: [CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Severity.Aggregate.Reply.Get.Result.Priorities]
        public var staleArticles: Int64

        public init(
            articles: Cloudflare.Articles2,
            priorities: [CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Severity.Aggregate.Reply.Get.Result.Priorities],
            staleArticles: Int64
        ) {
            self.articles = articles
            self.priorities = priorities
            self.staleArticles = staleArticles
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Severity.Aggregate.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Severity: Severity.Interface, Sendable {
        public protocol Interface {
            var aggregate: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Severity.Aggregate { get }
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Severity: HTTP.Interface {}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Content: Content.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                articleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Content.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> String
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Content: HTTP.Interface {}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Content.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/threat-signals/articles"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "content"
        HTTP.Query.form(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Content.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Text, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.Text(), or: Cloudflare.Failure.refusal)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Content {
    public enum Request {}
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Content.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var format: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Content.Request.GetQuery.Format?

        public init(format: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Content.Request.GetQuery.Format? = nil) {
            self.format = format
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Content.Request.GetQuery.Format {
    public var description: String { rawValue }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Content.Request.GetQuery {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case text
        case html
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Processing: Processing.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                articleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Processing.Reply.Get
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Processing: HTTP.Interface {}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Processing.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/threat-signals/articles"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "processing"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Processing.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Processing.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Processing {
    public enum Reply {}
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Processing.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors5]
        public var result: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Processing.Reply.Get.Result
        public let success: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Processing.Reply.Get.Success

        public init(errors: [Cloudflare.Errors5], result: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Processing.Reply.Get.Result) {
            self.errors = errors
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors5],
            result: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Processing.Reply.Get.Result,
            success: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Processing.Reply.Get.Success
        ) {
            self.errors = errors
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Processing.Reply.Get.Result.Stages.Stage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "content": .content
            case "indicators": .indicators
            case "enrichment": .enrichment
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .content: "content"
        case .indicators: "indicators"
        case .enrichment: "enrichment"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Processing.Reply.Get.Result.Stages.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "running": .running
            case "succeeded": .succeeded
            case "failed": .failed
            case "skipped": .skipped
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .running: "running"
        case .succeeded: "succeeded"
        case .failed: "failed"
        case .skipped: "skipped"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Processing.Reply.Get.Result.Stages.Steps.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "running": .running
            case "succeeded": .succeeded
            case "failed": .failed
            case "skipped": .skipped
            case "not_recorded": .notRecorded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .running: "running"
        case .succeeded: "succeeded"
        case .failed: "failed"
        case .skipped: "skipped"
        case .notRecorded: "not_recorded"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Processing.Reply.Get.Result.Stages.Steps {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case running
        case succeeded
        case failed
        case skipped
        case notRecorded
        case other(String)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Processing.Reply.Get.Result.Stages {
    public enum Stage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case content
        case indicators
        case enrichment
        case other(String)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Processing.Reply.Get.Result.Stages {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case running
        case succeeded
        case failed
        case skipped
        case other(String)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Processing.Reply.Get.Result.Stages {
    @Coded(keys: .snake)
    public struct Steps: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var status: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Processing.Reply.Get.Result.Stages.Steps.Status
        public var step: String
        public var finishedAt: String?
        public var startedAt: String?

        public init(
            key: String,
            status: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Processing.Reply.Get.Result.Stages.Steps.Status,
            step: String,
            finishedAt: String? = nil,
            startedAt: String? = nil
        ) {
            self.key = key
            self.status = status
            self.step = step
            self.finishedAt = finishedAt
            self.startedAt = startedAt
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Processing.Reply.Get.Result {
    @Coded(keys: .snake)
    public struct Stages: Hashable, Sendable, JSON.Coded {
        public var counts: Cloudflare.Counts
        public var stage: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Processing.Reply.Get.Result.Stages.Stage
        public var status: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Processing.Reply.Get.Result.Stages.Status
        public var steps: [CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Processing.Reply.Get.Result.Stages.Steps]
        public var finishedAt: String?
        public var startedAt: String?

        public init(
            counts: Cloudflare.Counts,
            stage: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Processing.Reply.Get.Result.Stages.Stage,
            status: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Processing.Reply.Get.Result.Stages.Status,
            steps: [CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Processing.Reply.Get.Result.Stages.Steps],
            finishedAt: String? = nil,
            startedAt: String? = nil
        ) {
            self.counts = counts
            self.stage = stage
            self.status = status
            self.steps = steps
            self.finishedAt = finishedAt
            self.startedAt = startedAt
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Processing.Reply.Get.Success {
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

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Processing.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var counts: Cloudflare.Counts
        public var done: Bool
        public var stages: [CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Processing.Reply.Get.Result.Stages]
        public var updatedAt: String

        public init(counts: Cloudflare.Counts, done: Bool, stages: [CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Processing.Reply.Get.Result.Stages], updatedAt: String) {
            self.counts = counts
            self.done = done
            self.stages = stages
            self.updatedAt = updatedAt
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Processing.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Output: Output.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                articleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                skillId: String
            ) async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Output.Reply.Get
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Output: HTTP.Interface {}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Output.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/threat-signals/articles"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "skills"
        \.skillId
        "output"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Output.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Output.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Output {
    public enum Reply {}
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Output.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors5]
        public var messages: [Cloudflare.Messages2]
        public var result: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Output.Reply.Get.Result
        public let success: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Output.Reply.Get.Success

        public init(errors: [Cloudflare.Errors5], messages: [Cloudflare.Messages2], result: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Output.Reply.Get.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors5],
            messages: [Cloudflare.Messages2],
            result: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Output.Reply.Get.Result,
            success: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Output.Reply.Get.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Output.Reply.Get.Result.CustomOutput.List {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .text(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isString { return .text2(try String.coder.parse(json: json)) }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .text2(let value): try String.coder.json(value)
                case .object(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Output.Reply.Get.Result.CustomOutput {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .text(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isString { return .text2(try String.coder.parse(json: json)) }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                if json.isArray {
                    return .list(try JSON.Array(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Output.Reply.Get.Result.CustomOutput.List.coder).parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .text2(let value): try String.coder.json(value)
                case .object(let value): try JSON.coder.json(value)
                case .list(let value): try JSON.Array(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Output.Reply.Get.Result.CustomOutput.List.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Output.Reply.Get.Result.CustomOutput {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        indirect case text2(String)
        indirect case object(JSON)
        case other(JSON)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Output.Reply.Get.Result.CustomOutputParseStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "parsed": .parsed
            case "invalid_json": .invalidJson
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .parsed: "parsed"
        case .invalidJson: "invalid_json"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Output.Reply.Get.Result.CustomOutputValidationStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "valid": .valid
            case "invalid_json": .invalidJson
            case "schema_invalid": .schemaInvalid
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .valid: "valid"
        case .invalidJson: "invalid_json"
        case .schemaInvalid: "schema_invalid"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Output.Reply.Get.Result {
    public enum CustomOutput: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        indirect case text2(String)
        indirect case object(JSON)
        indirect case list([CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Output.Reply.Get.Result.CustomOutput.List])
        case other(JSON)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Output.Reply.Get.Result {
    public enum CustomOutputParseStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case parsed
        case invalidJson
        case other(String)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Output.Reply.Get.Result {
    public enum CustomOutputValidationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case valid
        case invalidJson
        case schemaInvalid
        case unknown
        case other(String)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Output.Reply.Get.Success {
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

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Output.Reply.Get {
    @Coded(keys: .snake)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var articleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var customOutput: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Output.Reply.Get.Result.CustomOutput
        public var customOutputParseStatus: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Output.Reply.Get.Result.CustomOutputParseStatus
        public var customOutputValidationStatus: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Output.Reply.Get.Result.CustomOutputValidationStatus
        public var skillId: String
        public var customSkillVersion: String?
        public var outputSchema: String?

        public init(
            articleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            customOutput: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Output.Reply.Get.Result.CustomOutput,
            customOutputParseStatus: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Output.Reply.Get.Result.CustomOutputParseStatus,
            customOutputValidationStatus: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Output.Reply.Get.Result.CustomOutputValidationStatus,
            skillId: String,
            customSkillVersion: String? = nil,
            outputSchema: String? = nil
        ) {
            self.articleId = articleId
            self.customOutput = customOutput
            self.customOutputParseStatus = customOutputParseStatus
            self.customOutputValidationStatus = customOutputValidationStatus
            self.skillId = skillId
            self.customSkillVersion = customSkillVersion
            self.outputSchema = outputSchema
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills.Output.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
