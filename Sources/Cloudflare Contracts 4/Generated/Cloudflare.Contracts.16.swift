public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_8
public import Coder
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Skills {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TagCategories: TagCategories.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, skillId: String) async throws(Cloudflare.Failure) -> Cloudflare.RssSkillTagCategoriesGetReply
            func replace(
                accountId: String,
                skillId: String,
                _ request: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Skills.TagCategories.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.RssSkillTagCategoriesGetReply
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Skills.TagCategories: HTTP.Interface {}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Skills.TagCategories.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/threat-signals/skills"
        \.skillId
        "tag-categories"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RssSkillTagCategoriesGetReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RssSkillTagCategoriesGetReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Skills.TagCategories.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/threat-signals/skills"
        \.skillId
        "tag-categories"
        HTTP.Body.json(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Skills.TagCategories.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RssSkillTagCategoriesGetReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RssSkillTagCategoriesGetReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Skills.TagCategories {
    public enum Request {}
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Skills.TagCategories.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var categoryUuids: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]

        public init(categoryUuids: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]) {
            self.categoryUuids = categoryUuids
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Skills: Skills.Interface, Sendable {
        public protocol Interface {
            var tagCategories: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Skills.TagCategories { get }
            func get(
                accountId: String,
                _ query: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Skills.Request.GetAccountIdQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Skills.Reply.GetAccountIdQuery
            func create(
                accountId: String,
                _ request: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Skills.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.RssSkillCreateReply
            func get(accountId: String, skillId: String) async throws(Cloudflare.Failure) -> Cloudflare.RssSkillCreateReply
            func update(
                accountId: String,
                skillId: String,
                _ request: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Skills.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.RssSkillCreateReply
            func delete(accountId: String, skillId: String) async throws(Cloudflare.Failure) -> Cloudflare.RssSkillCreateReply
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Skills: HTTP.Interface {}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Skills.GetAccountIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/threat-signals/skills"
        HTTP.Query.form(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Skills.Request.GetAccountIdQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Skills.Reply.GetAccountIdQuery.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Skills.Reply.GetAccountIdQuery.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Skills.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/threat-signals/skills"
        HTTP.Body.json(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Skills.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RssSkillCreateReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RssSkillCreateReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Skills.GetAccountIdSkillId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/threat-signals/skills"
        \.skillId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RssSkillCreateReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RssSkillCreateReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Skills.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/threat-signals/skills"
        \.skillId
        HTTP.Body.json(CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Skills.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RssSkillCreateReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RssSkillCreateReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Skills.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/threat-signals/skills"
        \.skillId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RssSkillCreateReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RssSkillCreateReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Skills {
    public enum Request {}
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Skills.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAccountIdQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?

        public init(page: Int64? = nil, perPage: Int64? = nil) {
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Skills.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var outputSchema: String
        public var prompt: String
        public var type: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Skills.Request.Create.TypeValue?

        public init(name: String, outputSchema: String, prompt: String, type: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Skills.Request.Create.TypeValue? = nil) {
            self.name = name
            self.outputSchema = outputSchema
            self.prompt = prompt
            self.type = type
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Skills.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var config: String?
        public var isActive: Bool?
        public var name: String?
        public var outputSchema: String?
        public var prompt: String?

        public init(config: String? = nil, isActive: Bool? = nil, name: String? = nil, outputSchema: String? = nil, prompt: String? = nil) {
            self.config = config
            self.isActive = isActive
            self.name = name
            self.outputSchema = outputSchema
            self.prompt = prompt
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Skills {
    public enum Reply {}
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Skills.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAccountIdQuery: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors5]
        public var messages: [Cloudflare.Messages2]
        public var result: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Skills.Reply.GetAccountIdQuery.Result
        public let success: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Skills.Reply.GetAccountIdQuery.Success

        public init(errors: [Cloudflare.Errors5], messages: [Cloudflare.Messages2], result: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Skills.Reply.GetAccountIdQuery.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors5],
            messages: [Cloudflare.Messages2],
            result: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Skills.Reply.GetAccountIdQuery.Result,
            success: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Skills.Reply.GetAccountIdQuery.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Skills.Reply.GetAccountIdQuery.Success {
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

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Skills.Reply.GetAccountIdQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var customSkillsAvailable: Bool
        public var page: Int64
        public var perPage: Int64
        public var skills: [Cloudflare.Skills]
        public var totalCount: Int64

        public init(count: Int64, customSkillsAvailable: Bool, page: Int64, perPage: Int64, skills: [Cloudflare.Skills], totalCount: Int64) {
            self.count = count
            self.customSkillsAvailable = customSkillsAvailable
            self.page = page
            self.perPage = perPage
            self.skills = skills
            self.totalCount = totalCount
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Skills.Reply.GetAccountIdQuery {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Skills.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "summary": .summary
            case "tags": .tags
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .summary: "summary"
        case .tags: "tags"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Skills.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case summary
        case tags
        case other(String)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ThreatSignals: ThreatSignals.Interface, Sendable {
        public protocol Interface {
            var articles: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Articles { get }
            var categories: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Categories { get }
            var feeds: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Feeds { get }
            var indicators: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Indicators { get }
            var search: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Search { get }
            var skills: CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals.Skills { get }
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.ThreatSignals: HTTP.Interface {}
