public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_8
public import Coder
public import Form
import Form_IETF_RFC_3986
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3986
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3986
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Skills: Skills.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                feedId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Skills.Reply.Get
            func replace(
                accountId: String,
                feedId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Skills.Request.Replace
            ) async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Skills.Reply.Replace
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Skills: HTTP.Interface {}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Skills.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/threat-signals/feeds"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "skills"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Skills.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Skills.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Skills.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/threat-signals/feeds"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "skills"
        HTTP.Body.json(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Skills.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Skills.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Skills.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Skills {
    public enum Request {}
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Skills.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var skillIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]

        public init(skillIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]) {
            self.skillIds = skillIds
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Skills {
    public enum Reply {}
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Skills.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors5]
        public var messages: [Cloudflare.Messages2]
        public var result: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Skills.Reply.Get.Result
        public let success: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Skills.Reply.Get.Success

        public init(errors: [Cloudflare.Errors5], messages: [Cloudflare.Messages2], result: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Skills.Reply.Get.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors5],
            messages: [Cloudflare.Messages2],
            result: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Skills.Reply.Get.Result,
            success: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Skills.Reply.Get.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Skills.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors5]
        public var messages: [Cloudflare.Messages2]
        public var result: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Skills.Reply.Replace.Result
        public let success: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Skills.Reply.Replace.Success

        public init(errors: [Cloudflare.Errors5], messages: [Cloudflare.Messages2], result: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Skills.Reply.Replace.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors5],
            messages: [Cloudflare.Messages2],
            result: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Skills.Reply.Replace.Result,
            success: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Skills.Reply.Replace.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Skills.Reply.Get.Success {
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

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Skills.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var feedId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var skills: [Cloudflare.Skills]

        public init(feedId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, skills: [Cloudflare.Skills]) {
            self.feedId = feedId
            self.skills = skills
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Skills.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Skills.Reply.Replace.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Skills: Hashable, Sendable, JSON.Coded {
        public var position: Int64
        public var skillId: String

        public init(position: Int64, skillId: String) {
            self.position = position
            self.skillId = skillId
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Skills.Reply.Replace.Success {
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

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Skills.Reply.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var feedId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var skills: [CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Skills.Reply.Replace.Result.Skills]

        public init(feedId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, skills: [CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Skills.Reply.Replace.Result.Skills]) {
            self.feedId = feedId
            self.skills = skills
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Skills.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Feeds: Feeds.Interface, Sendable {
        public protocol Interface {
            var poll: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Poll { get }
            var raw: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Raw { get }
            var skills: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Skills { get }
            func get(
                accountId: String,
                _ query: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Reply.Get
            func create(
                accountId: String,
                _ request: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.RssFeedCreateReply
            func update(
                accountId: String,
                feedId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.RssFeedCreateReply
            func delete(
                accountId: String,
                feedId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Reply.Delete
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds: HTTP.Interface {}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/threat-signals/feeds"
        HTTP.Query.form(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/threat-signals/feeds"
        HTTP.Body.json(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RssFeedCreateReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RssFeedCreateReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/threat-signals/feeds"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RssFeedCreateReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RssFeedCreateReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/threat-signals/feeds"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds {
    public enum Request {}
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var limit: Int64?
        public var sort: String?
        public var category: String?
        public var sourceType: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Request.GetQuery.SourceType?
        public var enabled: Bool?
        public var status: String?

        public init(
            page: Int64? = nil,
            perPage: Int64? = nil,
            limit: Int64? = nil,
            sort: String? = nil,
            category: String? = nil,
            sourceType: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Request.GetQuery.SourceType? = nil,
            enabled: Bool? = nil,
            status: String? = nil
        ) {
            self.page = page
            self.perPage = perPage
            self.limit = limit
            self.sort = sort
            self.category = category
            self.sourceType = sourceType
            self.enabled = enabled
            self.status = status
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var categoryId: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Request.Create.CategoryId?
        public var curatedFeedId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var displayName: String?
        public var enabled: Bool?
        public var pollIntervalS: Int64?
        public var taggingEnabled: Bool?
        public var title: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            categoryId: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Request.Create.CategoryId? = nil,
            curatedFeedId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            displayName: String? = nil,
            enabled: Bool? = nil,
            pollIntervalS: Int64? = nil,
            taggingEnabled: Bool? = nil,
            title: String? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.categoryId = categoryId
            self.curatedFeedId = curatedFeedId
            self.displayName = displayName
            self.enabled = enabled
            self.pollIntervalS = pollIntervalS
            self.taggingEnabled = taggingEnabled
            self.title = title
            self.url = url
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var categoryId: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Request.Update.CategoryId?
        public var displayName: String?
        public var enabled: Bool?
        public var pollIntervalS: Int64?
        public var taggingEnabled: Bool?
        public var title: String?

        public init(
            categoryId: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Request.Update.CategoryId? = nil,
            displayName: String? = nil,
            enabled: Bool? = nil,
            pollIntervalS: Int64? = nil,
            taggingEnabled: Bool? = nil,
            title: String? = nil
        ) {
            self.categoryId = categoryId
            self.displayName = displayName
            self.enabled = enabled
            self.pollIntervalS = pollIntervalS
            self.taggingEnabled = taggingEnabled
            self.title = title
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds {
    public enum Reply {}
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors5]
        public var messages: [Cloudflare.Messages2]
        public var result: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Reply.Get.Result
        public let success: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Reply.Get.Success

        public init(errors: [Cloudflare.Errors5], messages: [Cloudflare.Messages2], result: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Reply.Get.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors5],
            messages: [Cloudflare.Messages2],
            result: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Reply.Get.Result,
            success: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Reply.Get.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors5]
        public var messages: [Cloudflare.Messages2]
        public var result: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Reply.Delete.Result
        public let success: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Reply.Delete.Success

        public init(errors: [Cloudflare.Errors5], messages: [Cloudflare.Messages2], result: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Reply.Delete.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors5],
            messages: [Cloudflare.Messages2],
            result: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Reply.Delete.Result,
            success: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Reply.Delete.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Request.GetQuery.SourceType {
    public var description: String { rawValue }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Request.GetQuery {
    public enum SourceType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case curated
        case custom
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Reply.Get.Success {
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

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var customFeedCount: Int64
        public var customFeedLimit: Int64
        public var feeds: [Cloudflare.Feeds]
        public var page: Int64
        public var perPage: Int64
        public var totalCount: Int64

        public init(count: Int64, customFeedCount: Int64, customFeedLimit: Int64, feeds: [Cloudflare.Feeds], page: Int64, perPage: Int64, totalCount: Int64) {
            self.count = count
            self.customFeedCount = customFeedCount
            self.customFeedLimit = customFeedLimit
            self.feeds = feeds
            self.page = page
            self.perPage = perPage
            self.totalCount = totalCount
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Request.Create.CategoryId {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "b12a0fd6-f7b9-5393-9ef3-f888d506c550": .b12a0fd6F7b953939Ef3F888d506c550
            case "d5b70eaa-626f-5761-b55b-6d9590df49fb": .d5b70eaa626F5761B55b6D9590df49fb
            case "3b572d2b-890d-5286-9433-f18c85079030": ._3B572d2b890D52869433F18c85079030
            case "17f90d3b-37d3-5241-8ad4-7d6abbc2006c": ._17F90d3b37D352418Ad47D6abbc2006c
            case "c68f28e9-7e8f-5d4b-853b-f3076893a9ee": .c68f28e97E8f5D4b853BF3076893a9ee
            case "bb0e4a94-38ab-5c14-80a7-28cee9f4b139": .bb0e4a9438Ab5C1480A728Cee9f4b139
            case "b1ef66d9-a73c-58dc-b269-22d34dfd11f4": .b1ef66d9A73c58DcB26922D34dfd11f4
            case "ab02a976-0a20-5c76-a553-7f6325afacfe": .ab02a9760A205C76A5537F6325afacfe
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .b12a0fd6F7b953939Ef3F888d506c550: "b12a0fd6-f7b9-5393-9ef3-f888d506c550"
        case .d5b70eaa626F5761B55b6D9590df49fb: "d5b70eaa-626f-5761-b55b-6d9590df49fb"
        case ._3B572d2b890D52869433F18c85079030: "3b572d2b-890d-5286-9433-f18c85079030"
        case ._17F90d3b37D352418Ad47D6abbc2006c: "17f90d3b-37d3-5241-8ad4-7d6abbc2006c"
        case .c68f28e97E8f5D4b853BF3076893a9ee: "c68f28e9-7e8f-5d4b-853b-f3076893a9ee"
        case .bb0e4a9438Ab5C1480A728Cee9f4b139: "bb0e4a94-38ab-5c14-80a7-28cee9f4b139"
        case .b1ef66d9A73c58DcB26922D34dfd11f4: "b1ef66d9-a73c-58dc-b269-22d34dfd11f4"
        case .ab02a9760A205C76A5537F6325afacfe: "ab02a976-0a20-5c76-a553-7f6325afacfe"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Request.Create {
    public enum CategoryId: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case b12a0fd6F7b953939Ef3F888d506c550
        case d5b70eaa626F5761B55b6D9590df49fb
        case _3B572d2b890D52869433F18c85079030
        case _17F90d3b37D352418Ad47D6abbc2006c
        case c68f28e97E8f5D4b853BF3076893a9ee
        case bb0e4a9438Ab5C1480A728Cee9f4b139
        case b1ef66d9A73c58DcB26922D34dfd11f4
        case ab02a9760A205C76A5537F6325afacfe
        case other(String)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Request.Update.CategoryId {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "b12a0fd6-f7b9-5393-9ef3-f888d506c550": .b12a0fd6F7b953939Ef3F888d506c550
            case "d5b70eaa-626f-5761-b55b-6d9590df49fb": .d5b70eaa626F5761B55b6D9590df49fb
            case "3b572d2b-890d-5286-9433-f18c85079030": ._3B572d2b890D52869433F18c85079030
            case "17f90d3b-37d3-5241-8ad4-7d6abbc2006c": ._17F90d3b37D352418Ad47D6abbc2006c
            case "c68f28e9-7e8f-5d4b-853b-f3076893a9ee": .c68f28e97E8f5D4b853BF3076893a9ee
            case "bb0e4a94-38ab-5c14-80a7-28cee9f4b139": .bb0e4a9438Ab5C1480A728Cee9f4b139
            case "b1ef66d9-a73c-58dc-b269-22d34dfd11f4": .b1ef66d9A73c58DcB26922D34dfd11f4
            case "ab02a976-0a20-5c76-a553-7f6325afacfe": .ab02a9760A205C76A5537F6325afacfe
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .b12a0fd6F7b953939Ef3F888d506c550: "b12a0fd6-f7b9-5393-9ef3-f888d506c550"
        case .d5b70eaa626F5761B55b6D9590df49fb: "d5b70eaa-626f-5761-b55b-6d9590df49fb"
        case ._3B572d2b890D52869433F18c85079030: "3b572d2b-890d-5286-9433-f18c85079030"
        case ._17F90d3b37D352418Ad47D6abbc2006c: "17f90d3b-37d3-5241-8ad4-7d6abbc2006c"
        case .c68f28e97E8f5D4b853BF3076893a9ee: "c68f28e9-7e8f-5d4b-853b-f3076893a9ee"
        case .bb0e4a9438Ab5C1480A728Cee9f4b139: "bb0e4a94-38ab-5c14-80a7-28cee9f4b139"
        case .b1ef66d9A73c58DcB26922D34dfd11f4: "b1ef66d9-a73c-58dc-b269-22d34dfd11f4"
        case .ab02a9760A205C76A5537F6325afacfe: "ab02a976-0a20-5c76-a553-7f6325afacfe"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Request.Update {
    public enum CategoryId: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case b12a0fd6F7b953939Ef3F888d506c550
        case d5b70eaa626F5761B55b6D9590df49fb
        case _3B572d2b890D52869433F18c85079030
        case _17F90d3b37D352418Ad47D6abbc2006c
        case c68f28e97E8f5D4b853BF3076893a9ee
        case bb0e4a9438Ab5C1480A728Cee9f4b139
        case b1ef66d9A73c58DcB26922D34dfd11f4
        case ab02a9760A205C76A5537F6325afacfe
        case other(String)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Reply.Delete.Success {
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

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Reply.Delete {
    @Coded(keys: .snake)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var createdAt: String
        public var enabled: Bool
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var pollIntervalS: Int64
        public var sourceType: String
        public var status: String
        public var taggingEnabled: Bool
        public var updatedAt: String
        public var url: String
        public var categoryId: String?
        public var categoryName: String?
        public var curatedFeedId: String?
        public var displayName: String?
        public var lastPolledAt: String?
        public var subscribedAt: String?
        public var title: String?

        public init(
            createdAt: String,
            enabled: Bool,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            pollIntervalS: Int64,
            sourceType: String,
            status: String,
            taggingEnabled: Bool,
            updatedAt: String,
            url: String,
            categoryId: String? = nil,
            categoryName: String? = nil,
            curatedFeedId: String? = nil,
            displayName: String? = nil,
            lastPolledAt: String? = nil,
            subscribedAt: String? = nil,
            title: String? = nil
        ) {
            self.createdAt = createdAt
            self.enabled = enabled
            self.id = id
            self.pollIntervalS = pollIntervalS
            self.sourceType = sourceType
            self.status = status
            self.taggingEnabled = taggingEnabled
            self.updatedAt = updatedAt
            self.url = url
            self.categoryId = categoryId
            self.categoryName = categoryName
            self.curatedFeedId = curatedFeedId
            self.displayName = displayName
            self.lastPolledAt = lastPolledAt
            self.subscribedAt = subscribedAt
            self.title = title
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds.Reply.Delete {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
