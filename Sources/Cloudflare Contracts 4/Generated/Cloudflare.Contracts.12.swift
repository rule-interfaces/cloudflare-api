public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_6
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

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Articles: Articles.Interface, Sendable {
        public protocol Interface {
            var relevance: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Relevance { get }
            var severity: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Severity { get }
            var content: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Content { get }
            var processing: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Processing { get }
            var skills: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Skills { get }
            var tags: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Tags { get }
            func get(
                accountId: String,
                _ query: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Request.GetAccountIdQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.GetAccountIdQuery
            func update(
                accountId: String,
                _ request: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Request.UpdateAccountIdRequest
            ) async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.UpdateAccountIdRequest
            func get(
                accountId: String,
                articleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.GetAccountIdArticleId
            func update(
                accountId: String,
                articleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Request.UpdateAccountIdArticleId
            ) async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.UpdateAccountIdArticleId
            func reprocess(
                accountId: String,
                articleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Request.Reprocess
            ) async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.Reprocess
            func tag(
                accountId: String,
                articleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.Tag
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles: HTTP.Interface {}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.GetAccountIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/threat-signals/articles"
        HTTP.Query.form(
            CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Request.GetAccountIdQuery.self
        ).minimum(1, "feed_id") { $0.feedId?.count }.minimum(1, "article_id") { $0.articleId?.count }.minimum(1, "tag_category_id") { $0.tagCategoryId?.count }.minimum(
            1,
            "feed_category_id"
        ) { $0.feedCategoryId?.count }.minimum(1, "severity") {
            $0.severity?.count
        }
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.GetAccountIdQuery.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.GetAccountIdQuery.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.UpdateAccountIdRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/threat-signals/articles"
        HTTP.Body.json(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Request.UpdateAccountIdRequest.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.UpdateAccountIdRequest.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.UpdateAccountIdRequest.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.GetAccountIdArticleId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/threat-signals/articles"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.GetAccountIdArticleId.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.GetAccountIdArticleId.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.UpdateAccountIdArticleId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/threat-signals/articles"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Request.UpdateAccountIdArticleId.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.UpdateAccountIdArticleId.Codec>, Cloudflare.Failure.Refusal>
    {
        .init(HTTP.Reply.JSON(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.UpdateAccountIdArticleId.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reprocess: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/threat-signals/articles"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "reprocess"
        HTTP.Body.json(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Request.Reprocess.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.Reprocess.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.Reprocess.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Tag: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/threat-signals/articles"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "tag"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.Tag.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.Tag.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles {
    public enum Request {}
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAccountIdQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?
        public var perPage: Int64?
        public var feedId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var articleId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var read: Bool?
        public var tagId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var tagCategoryId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var tag: String?
        public var tagCategory: String?
        public var includeTotal: Bool?
        public var search: String?
        public var publishedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var publishedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var fetchedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var fetchedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var feedCategory: String?
        public var feedCategoryId: [CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Request.GetAccountIdQuery.FeedCategoryId]?
        public var sourceType: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Request.GetAccountIdQuery.SourceType?
        public var tagAppliedBy: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Request.GetAccountIdQuery.TagAppliedBy?
        public var pirId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var minRelevance: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Request.GetAccountIdQuery.MinRelevance?
        public var severity: [CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Request.GetAccountIdQuery.Severity]?
        public var sort: String?

        public init(
            cursor: String? = nil,
            perPage: Int64? = nil,
            feedId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            articleId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            read: Bool? = nil,
            tagId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            tagCategoryId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            tag: String? = nil,
            tagCategory: String? = nil,
            includeTotal: Bool? = nil,
            search: String? = nil,
            publishedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            publishedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            fetchedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            fetchedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            feedCategory: String? = nil,
            feedCategoryId: [CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Request.GetAccountIdQuery.FeedCategoryId]? = nil,
            sourceType: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Request.GetAccountIdQuery.SourceType? = nil,
            tagAppliedBy: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Request.GetAccountIdQuery.TagAppliedBy? = nil,
            pirId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            minRelevance: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Request.GetAccountIdQuery.MinRelevance? = nil,
            severity: [CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Request.GetAccountIdQuery.Severity]? = nil,
            sort: String? = nil
        ) {
            self.cursor = cursor
            self.perPage = perPage
            self.feedId = feedId
            self.articleId = articleId
            self.read = read
            self.tagId = tagId
            self.tagCategoryId = tagCategoryId
            self.tag = tag
            self.tagCategory = tagCategory
            self.includeTotal = includeTotal
            self.search = search
            self.publishedAfter = publishedAfter
            self.publishedBefore = publishedBefore
            self.fetchedAfter = fetchedAfter
            self.fetchedBefore = fetchedBefore
            self.feedCategory = feedCategory
            self.feedCategoryId = feedCategoryId
            self.sourceType = sourceType
            self.tagAppliedBy = tagAppliedBy
            self.pirId = pirId
            self.minRelevance = minRelevance
            self.severity = severity
            self.sort = sort
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAccountIdRequest: Hashable, Sendable, JSON.Coded {
        public var articleIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]
        public var read: Bool

        public init(articleIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>], read: Bool) {
            self.articleIds = articleIds
            self.read = read
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAccountIdArticleId: Hashable, Sendable, JSON.Coded {
        public var read: Bool

        public init(read: Bool) {
            self.read = read
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reprocess: Hashable, Sendable, JSON.Coded {

        public init() {
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles {
    public enum Reply {}
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAccountIdQuery: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors5]
        public var result: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.GetAccountIdQuery.Result
        public let success: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.GetAccountIdQuery.Success

        public init(errors: [Cloudflare.Errors5], result: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.GetAccountIdQuery.Result) {
            self.errors = errors
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors5],
            result: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.GetAccountIdQuery.Result,
            success: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.GetAccountIdQuery.Success
        ) {
            self.errors = errors
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAccountIdRequest: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors5]
        public var messages: [Cloudflare.Messages2]
        public var result: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.UpdateAccountIdRequest.Result
        public let success: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.UpdateAccountIdRequest.Success

        public init(errors: [Cloudflare.Errors5], messages: [Cloudflare.Messages2], result: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.UpdateAccountIdRequest.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors5],
            messages: [Cloudflare.Messages2],
            result: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.UpdateAccountIdRequest.Result,
            success: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.UpdateAccountIdRequest.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAccountIdArticleId: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors5]
        public var result: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.GetAccountIdArticleId.Result
        public let success: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.GetAccountIdArticleId.Success

        @inline(never)
        public init(errors: [Cloudflare.Errors5], result: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.GetAccountIdArticleId.Result) {
            self.errors = errors
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors5],
            result: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.GetAccountIdArticleId.Result,
            success: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.GetAccountIdArticleId.Success
        ) {
            self.errors = errors
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAccountIdArticleId: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors5]
        public var result: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.UpdateAccountIdArticleId.Result
        public let success: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.UpdateAccountIdArticleId.Success

        public init(errors: [Cloudflare.Errors5], result: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.UpdateAccountIdArticleId.Result) {
            self.errors = errors
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors5],
            result: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.UpdateAccountIdArticleId.Result,
            success: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.UpdateAccountIdArticleId.Success
        ) {
            self.errors = errors
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reprocess: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Messages2]
        public var messages: [Cloudflare.Messages2]
        public var result: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.Reprocess.Result
        public let success: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.Reprocess.Success

        public init(errors: [Cloudflare.Messages2], messages: [Cloudflare.Messages2], result: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.Reprocess.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Messages2],
            messages: [Cloudflare.Messages2],
            result: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.Reprocess.Result,
            success: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.Reprocess.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tag: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors5]
        public var messages: [Cloudflare.Messages2]
        public var result: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.Tag.Result
        public let success: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.Tag.Success

        public init(errors: [Cloudflare.Errors5], messages: [Cloudflare.Messages2], result: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.Tag.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors5],
            messages: [Cloudflare.Messages2],
            result: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.Tag.Result,
            success: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.Tag.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Request.GetAccountIdQuery.FeedCategoryId {
    public var description: String { rawValue }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Request.GetAccountIdQuery.SourceType {
    public var description: String { rawValue }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Request.GetAccountIdQuery.TagAppliedBy {
    public var description: String { rawValue }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Request.GetAccountIdQuery.MinRelevance {
    public var description: String { rawValue }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Request.GetAccountIdQuery.Severity {
    public var description: String { rawValue }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Request.GetAccountIdQuery {
    public enum FeedCategoryId: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case b12a0fd6F7b953939Ef3F888d506c550 = "b12a0fd6-f7b9-5393-9ef3-f888d506c550"
        case d5b70eaa626F5761B55b6D9590df49fb = "d5b70eaa-626f-5761-b55b-6d9590df49fb"
        case _3B572d2b890D52869433F18c85079030 = "3b572d2b-890d-5286-9433-f18c85079030"
        case _17F90d3b37D352418Ad47D6abbc2006c = "17f90d3b-37d3-5241-8ad4-7d6abbc2006c"
        case c68f28e97E8f5D4b853BF3076893a9ee = "c68f28e9-7e8f-5d4b-853b-f3076893a9ee"
        case bb0e4a9438Ab5C1480A728Cee9f4b139 = "bb0e4a94-38ab-5c14-80a7-28cee9f4b139"
        case b1ef66d9A73c58DcB26922D34dfd11f4 = "b1ef66d9-a73c-58dc-b269-22d34dfd11f4"
        case ab02a9760A205C76A5537F6325afacfe = "ab02a976-0a20-5c76-a553-7f6325afacfe"
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Request.GetAccountIdQuery {
    public enum SourceType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case curated
        case custom
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Request.GetAccountIdQuery {
    public enum TagAppliedBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ai
        case analyst
        case system
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Request.GetAccountIdQuery {
    public enum MinRelevance: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case low
        case medium
        case high
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Request.GetAccountIdQuery {
    public enum Severity: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case informational
        case low
        case medium
        case high
        case critical
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.GetAccountIdQuery.Result.Articles.Processing.Content {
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

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.GetAccountIdQuery.Result.Articles.Processing.Enrichment {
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

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.GetAccountIdQuery.Result.Articles.Processing.Indicators {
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

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.GetAccountIdQuery.Result.Articles.Processing {
    public enum Content: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case running
        case succeeded
        case failed
        case skipped
        case other(String)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.GetAccountIdQuery.Result.Articles.Processing {
    public enum Enrichment: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case running
        case succeeded
        case failed
        case skipped
        case other(String)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.GetAccountIdQuery.Result.Articles.Processing {
    public enum Indicators: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case running
        case succeeded
        case failed
        case skipped
        case other(String)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.GetAccountIdQuery.Result.Articles.RelevanceCoverage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "current": .current
            case "stale": .stale
            case "pending": .pending
            case "unavailable": .unavailable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .current: "current"
        case .stale: "stale"
        case .pending: "pending"
        case .unavailable: "unavailable"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.GetAccountIdQuery.Result.Articles.Severity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "informational": .informational
            case "low": .low
            case "medium": .medium
            case "high": .high
            case "critical": .critical
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .informational: "informational"
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .critical: "critical"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.GetAccountIdQuery.Result.Articles {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Processing: Hashable, Sendable, JSON.Coded {
        public var content: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.GetAccountIdQuery.Result.Articles.Processing.Content
        public var done: Bool
        public var enrichment: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.GetAccountIdQuery.Result.Articles.Processing.Enrichment
        public var indicators: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.GetAccountIdQuery.Result.Articles.Processing.Indicators

        public init(
            content: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.GetAccountIdQuery.Result.Articles.Processing.Content,
            done: Bool,
            enrichment: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.GetAccountIdQuery.Result.Articles.Processing.Enrichment,
            indicators: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.GetAccountIdQuery.Result.Articles.Processing.Indicators
        ) {
            self.content = content
            self.done = done
            self.enrichment = enrichment
            self.indicators = indicators
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.GetAccountIdQuery.Result.Articles {
    public enum RelevanceCoverage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case current
        case stale
        case pending
        case unavailable
        case other(String)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.GetAccountIdQuery.Result.Articles {
    public enum Severity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case informational
        case low
        case medium
        case high
        case critical
        case other(String)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.GetAccountIdQuery.Result {
    @Coded(keys: .snake)
    public struct Articles: Hashable, Sendable, JSON.Coded {
        public var feedId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var fetchedAt: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var read: Bool
        public var tags: [Cloudflare.Tags4]
        public var datasetId: String?
        public var eventId: String?
        public var feedDisplayName: String?
        public var link: String?
        public var processing: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.GetAccountIdQuery.Result.Articles.Processing?
        public var publishedAt: String?
        public var readAt: String?
        public var relevance: Cloudflare.Relevance?
        public var relevanceCoverage: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.GetAccountIdQuery.Result.Articles.RelevanceCoverage?
        public var severity: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.GetAccountIdQuery.Result.Articles.Severity?
        public var summary: String?
        public var title: String?

        public init(
            feedId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            fetchedAt: String,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            read: Bool,
            tags: [Cloudflare.Tags4],
            datasetId: String? = nil,
            eventId: String? = nil,
            feedDisplayName: String? = nil,
            link: String? = nil,
            processing: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.GetAccountIdQuery.Result.Articles.Processing? = nil,
            publishedAt: String? = nil,
            readAt: String? = nil,
            relevance: Cloudflare.Relevance? = nil,
            relevanceCoverage: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.GetAccountIdQuery.Result.Articles.RelevanceCoverage? = nil,
            severity: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.GetAccountIdQuery.Result.Articles.Severity? = nil,
            summary: String? = nil,
            title: String? = nil
        ) {
            self.feedId = feedId
            self.fetchedAt = fetchedAt
            self.id = id
            self.read = read
            self.tags = tags
            self.datasetId = datasetId
            self.eventId = eventId
            self.feedDisplayName = feedDisplayName
            self.link = link
            self.processing = processing
            self.publishedAt = publishedAt
            self.readAt = readAt
            self.relevance = relevance
            self.relevanceCoverage = relevanceCoverage
            self.severity = severity
            self.summary = summary
            self.title = title
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.GetAccountIdQuery.Success {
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

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.GetAccountIdQuery {
    @Coded(keys: .snake)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var articles: [CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.GetAccountIdQuery.Result.Articles]
        public var hasMore: Bool
        public var totalCountIsExact: Bool
        public var nextCursor: String?
        public var totalCount: Int64?

        public init(
            articles: [CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.GetAccountIdQuery.Result.Articles],
            hasMore: Bool,
            totalCountIsExact: Bool,
            nextCursor: String? = nil,
            totalCount: Int64? = nil
        ) {
            self.articles = articles
            self.hasMore = hasMore
            self.totalCountIsExact = totalCountIsExact
            self.nextCursor = nextCursor
            self.totalCount = totalCount
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.GetAccountIdQuery {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.UpdateAccountIdRequest.Success {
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

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.UpdateAccountIdRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var updatedCount: Double

        public init(updatedCount: Double) {
            self.updatedCount = updatedCount
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.UpdateAccountIdRequest {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.GetAccountIdArticleId.Result.IndicatorExtractionStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_progress": .inProgress
            case "complete": .complete
            case "failed": .failed
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "in_progress"
        case .complete: "complete"
        case .failed: "failed"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.GetAccountIdArticleId.Result.Processing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Stages: Hashable, Sendable, JSON.Coded {
        public var content: Cloudflare.Content
        public var enrichment: Cloudflare.Content
        public var indicators: Cloudflare.Content

        public init(content: Cloudflare.Content, enrichment: Cloudflare.Content, indicators: Cloudflare.Content) {
            self.content = content
            self.enrichment = enrichment
            self.indicators = indicators
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.GetAccountIdArticleId.Result.RelevanceCoverage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "current": .current
            case "stale": .stale
            case "pending": .pending
            case "unavailable": .unavailable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .current: "current"
        case .stale: "stale"
        case .pending: "pending"
        case .unavailable: "unavailable"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.GetAccountIdArticleId.Result.Severity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "informational": .informational
            case "low": .low
            case "medium": .medium
            case "high": .high
            case "critical": .critical
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .informational: "informational"
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .critical: "critical"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.GetAccountIdArticleId.Result {
    public enum IndicatorExtractionStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case complete
        case failed
        case unknown
        case other(String)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.GetAccountIdArticleId.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Processing: Hashable, Sendable, JSON.Coded {
        public var counts: Cloudflare.Counts
        public var done: Bool
        public var stages: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.GetAccountIdArticleId.Result.Processing.Stages
        public var updatedAt: String

        public init(
            counts: Cloudflare.Counts,
            done: Bool,
            stages: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.GetAccountIdArticleId.Result.Processing.Stages,
            updatedAt: String
        ) {
            self.counts = counts
            self.done = done
            self.stages = stages
            self.updatedAt = updatedAt
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.GetAccountIdArticleId.Result {
    public enum RelevanceCoverage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case current
        case stale
        case pending
        case unavailable
        case other(String)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.GetAccountIdArticleId.Result {
    public enum Severity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case informational
        case low
        case medium
        case high
        case critical
        case other(String)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.GetAccountIdArticleId.Success {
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

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.GetAccountIdArticleId {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var feedId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var fetchedAt: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var indicatorExtractionStatus: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.GetAccountIdArticleId.Result.IndicatorExtractionStatus
        public var read: Bool
        public var sourceCount: Double
        public var tags: [Cloudflare.Tags4]
        public var bulletPoints: Cloudflare.BulletPoints?
        public var contentR2Key: String?
        public var feedDisplayName: String?
        public var link: String?
        public var metadata: JSON?
        public var processing: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.GetAccountIdArticleId.Result.Processing?
        public var publishedAt: String?
        public var readAt: String?
        public var relevance: Cloudflare.Relevance?
        public var relevanceCoverage: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.GetAccountIdArticleId.Result.RelevanceCoverage?
        public var severity: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.GetAccountIdArticleId.Result.Severity?
        public var skillVersion: String?
        public var summary: String?
        public var summaryR2Key: String?
        public var tagSkillVersion: String?
        public var title: String?

        @inline(never)
        public init(
            feedId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            fetchedAt: String,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            indicatorExtractionStatus: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.GetAccountIdArticleId.Result.IndicatorExtractionStatus,
            read: Bool,
            sourceCount: Double,
            tags: [Cloudflare.Tags4],
            bulletPoints: Cloudflare.BulletPoints? = nil,
            contentR2Key: String? = nil,
            feedDisplayName: String? = nil,
            link: String? = nil,
            metadata: JSON? = nil,
            processing: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.GetAccountIdArticleId.Result.Processing? = nil,
            publishedAt: String? = nil,
            readAt: String? = nil,
            relevance: Cloudflare.Relevance? = nil,
            relevanceCoverage: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.GetAccountIdArticleId.Result.RelevanceCoverage? = nil,
            severity: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.GetAccountIdArticleId.Result.Severity? = nil,
            skillVersion: String? = nil,
            summary: String? = nil,
            summaryR2Key: String? = nil,
            tagSkillVersion: String? = nil,
            title: String? = nil
        ) {
            self.feedId = feedId
            self.fetchedAt = fetchedAt
            self.id = id
            self.indicatorExtractionStatus = indicatorExtractionStatus
            self.read = read
            self.sourceCount = sourceCount
            self.tags = tags
            self.bulletPoints = bulletPoints
            self.contentR2Key = contentR2Key
            self.feedDisplayName = feedDisplayName
            self.link = link
            self.metadata = metadata
            self.processing = processing
            self.publishedAt = publishedAt
            self.readAt = readAt
            self.relevance = relevance
            self.relevanceCoverage = relevanceCoverage
            self.severity = severity
            self.skillVersion = skillVersion
            self.summary = summary
            self.summaryR2Key = summaryR2Key
            self.tagSkillVersion = tagSkillVersion
            self.title = title
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.GetAccountIdArticleId {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.UpdateAccountIdArticleId.Result.IndicatorExtractionStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_progress": .inProgress
            case "complete": .complete
            case "failed": .failed
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "in_progress"
        case .complete: "complete"
        case .failed: "failed"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.UpdateAccountIdArticleId.Result.Severity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "informational": .informational
            case "low": .low
            case "medium": .medium
            case "high": .high
            case "critical": .critical
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .informational: "informational"
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .critical: "critical"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.UpdateAccountIdArticleId.Result {
    public enum IndicatorExtractionStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case complete
        case failed
        case unknown
        case other(String)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.UpdateAccountIdArticleId.Result {
    public enum Severity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case informational
        case low
        case medium
        case high
        case critical
        case other(String)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.UpdateAccountIdArticleId.Success {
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

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.UpdateAccountIdArticleId {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var feedId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var fetchedAt: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var indicatorExtractionStatus: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.UpdateAccountIdArticleId.Result.IndicatorExtractionStatus
        public var read: Bool
        public var sourceCount: Double
        public var tags: [Cloudflare.Tags4]
        public var bulletPoints: Cloudflare.BulletPoints?
        public var contentR2Key: String?
        public var feedDisplayName: String?
        public var link: String?
        public var metadata: JSON?
        public var publishedAt: String?
        public var readAt: String?
        public var severity: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.UpdateAccountIdArticleId.Result.Severity?
        public var skillVersion: String?
        public var summary: String?
        public var summaryR2Key: String?
        public var tagSkillVersion: String?
        public var title: String?

        public init(
            feedId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            fetchedAt: String,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            indicatorExtractionStatus: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.UpdateAccountIdArticleId.Result.IndicatorExtractionStatus,
            read: Bool,
            sourceCount: Double,
            tags: [Cloudflare.Tags4],
            bulletPoints: Cloudflare.BulletPoints? = nil,
            contentR2Key: String? = nil,
            feedDisplayName: String? = nil,
            link: String? = nil,
            metadata: JSON? = nil,
            publishedAt: String? = nil,
            readAt: String? = nil,
            severity: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.UpdateAccountIdArticleId.Result.Severity? = nil,
            skillVersion: String? = nil,
            summary: String? = nil,
            summaryR2Key: String? = nil,
            tagSkillVersion: String? = nil,
            title: String? = nil
        ) {
            self.feedId = feedId
            self.fetchedAt = fetchedAt
            self.id = id
            self.indicatorExtractionStatus = indicatorExtractionStatus
            self.read = read
            self.sourceCount = sourceCount
            self.tags = tags
            self.bulletPoints = bulletPoints
            self.contentR2Key = contentR2Key
            self.feedDisplayName = feedDisplayName
            self.link = link
            self.metadata = metadata
            self.publishedAt = publishedAt
            self.readAt = readAt
            self.severity = severity
            self.skillVersion = skillVersion
            self.summary = summary
            self.summaryR2Key = summaryR2Key
            self.tagSkillVersion = tagSkillVersion
            self.title = title
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.UpdateAccountIdArticleId {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.Reprocess.Result.Outcome {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "completed": .completed
            case "failed": .failed
            case "superseded": .superseded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .completed: "completed"
        case .failed: "failed"
        case .superseded: "superseded"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.Reprocess.Result.Steps.Outcome {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "completed": .completed
            case "noop": .noop
            case "failed": .failed
            case "skipped": .skipped
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .completed: "completed"
        case .noop: "noop"
        case .failed: "failed"
        case .skipped: "skipped"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.Reprocess.Result.Steps.Step {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pull": .pull
            case "clean": .clean
            case "extract": .extract
            case "filter": .filter
            case "summary": .summary
            case "cves": .cves
            case "ioc_context": .iocContext
            case "tags": .tags
            case "event": .event
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pull: "pull"
        case .clean: "clean"
        case .extract: "extract"
        case .filter: "filter"
        case .summary: "summary"
        case .cves: "cves"
        case .iocContext: "ioc_context"
        case .tags: "tags"
        case .event: "event"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.Reprocess.Result.Steps {
    public enum Outcome: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case completed
        case noop
        case failed
        case skipped
        case other(String)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.Reprocess.Result.Steps {
    public enum Step: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pull
        case clean
        case extract
        case filter
        case summary
        case cves
        case iocContext
        case tags
        case event
        case other(String)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.Reprocess.Result {
    public enum Outcome: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case completed
        case failed
        case superseded
        case other(String)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.Reprocess.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Steps: Hashable, Sendable, JSON.Coded {
        public var outcome: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.Reprocess.Result.Steps.Outcome
        public var step: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.Reprocess.Result.Steps.Step

        public init(
            outcome: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.Reprocess.Result.Steps.Outcome,
            step: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.Reprocess.Result.Steps.Step
        ) {
            self.outcome = outcome
            self.step = step
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.Reprocess.Success {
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

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.Reprocess {
    @Coded(keys: .snake)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var articleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var outcome: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.Reprocess.Result.Outcome
        public var pendingRetry: Bool
        public var steps: [CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.Reprocess.Result.Steps]
        public var eventId: String?

        public init(
            articleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            outcome: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.Reprocess.Result.Outcome,
            pendingRetry: Bool,
            steps: [CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.Reprocess.Result.Steps],
            eventId: String? = nil
        ) {
            self.articleId = articleId
            self.outcome = outcome
            self.pendingRetry = pendingRetry
            self.steps = steps
            self.eventId = eventId
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.Reprocess {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.Tag.Success {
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

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.Tag {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var tagSkillVersion: String
        public var tags: [Cloudflare.Tags4]

        public init(tagSkillVersion: String, tags: [Cloudflare.Tags4]) {
            self.tagSkillVersion = tagSkillVersion
            self.tags = tags
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles.Reply.Tag {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
