public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_13
public import Cloudflare_Types_2
public import Cloudflare_Types_4
public import Cloudflare_Types_6
public import Cloudflare_Types_7
public import Coder
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router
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

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Matches: Matches.Interface, Sendable {
        public protocol Interface {
            var aggregate: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Aggregate { get }
            var series: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Series { get }
            func get(
                accountId: String,
                priorityId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Request.GetQuery
            ) async throws(Cloudflare.Failure)
            func update(
                accountId: String,
                priorityId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Request.Update
            ) async throws(Cloudflare.Failure)
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches: HTTP.Interface {}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Get: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/priority-intelligence"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "matches"
        HTTP.Query.form(CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Request.GetQuery.self)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        HTTP.Segments.Except("client/v4/accounts/{}/cloudforce-one/v2/priority-intelligence/interests/{}")
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/priority-intelligence"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "matches"
        HTTP.Body.json(CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Request.Update.self)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches {
    public enum Request {}
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?
        public var perPage: Int64?
        public var triageState: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Request.GetQuery.TriageState?

        public init(cursor: String? = nil, perPage: Int64? = nil, triageState: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Request.GetQuery.TriageState? = nil) {
            self.cursor = cursor
            self.perPage = perPage
            self.triageState = triageState
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var matches: [CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Request.Update.Matches]
        public var triageState: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Request.Update.TriageState

        public init(
            matches: [CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Request.Update.Matches],
            triageState: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Request.Update.TriageState
        ) {
            self.matches = matches
            self.triageState = triageState
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Request.GetQuery.TriageState {
    public var description: String { rawValue }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Request.GetQuery {
    public enum TriageState: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case new
        case relevant
        case notRelevant = "not_relevant"
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Request.Update.TriageState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "new": .new
            case "relevant": .relevant
            case "not_relevant": .notRelevant
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .new: "new"
        case .relevant: "relevant"
        case .notRelevant: "not_relevant"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Matches: Hashable, Sendable, JSON.Coded {
        public var datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var eventId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, eventId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.datasetId = datasetId
            self.eventId = eventId
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches.Request.Update {
    public enum TriageState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case new
        case relevant
        case notRelevant
        case other(String)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Profile: Profile.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure)
            func replace(accountId: String, _ request: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Profile.Request.ReplaceBody) async throws(Cloudflare.Failure)
            func delete(accountId: String) async throws(Cloudflare.Failure)
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Profile: HTTP.Interface {}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Profile.Get: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/priority-intelligence/profile"
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Profile.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/priority-intelligence/profile"
        HTTP.Body.json(CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Profile.Request.ReplaceBody.self)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Profile.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/priority-intelligence/profile"
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Profile {
    public enum Request {}
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Profile.Request {
    public enum ReplaceBody: Hashable, Sendable, JSON.Coded {
        indirect case organization(CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Profile.Request.ReplaceBody.Organization)
        indirect case profile(CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Profile.Request.ReplaceBody.Profile)
        case other(JSON)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Profile.Request.ReplaceBody {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["organization", "revision"]) {
                    return .organization(try CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Profile.Request.ReplaceBody.Organization.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["profile"]) {
                    return .profile(try CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Profile.Request.ReplaceBody.Profile.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .organization(let value): try CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Profile.Request.ReplaceBody.Organization.coder.json(value)
                case .profile(let value): try CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Profile.Request.ReplaceBody.Profile.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Profile.Request.ReplaceBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Organization: Hashable, Sendable, JSON.Coded {
        public var organization: Cloudflare.CloudforceOneEventsPirOrganizationProfile
        public var revision: Int64

        public init(organization: Cloudflare.CloudforceOneEventsPirOrganizationProfile, revision: Int64) {
            self.organization = organization
            self.revision = revision
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Profile.Request.ReplaceBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Profile: Hashable, Sendable, JSON.Coded {
        public var profile: String
        public var revision: Int64?

        public init(profile: String, revision: Int64? = nil) {
            self.profile = profile
            self.revision = revision
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Quota: Quota.Interface, Sendable {
        public protocol Interface {
            func create(accountId: String) async throws(Cloudflare.Failure)
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Quota: HTTP.Interface {}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Quota.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/priority-intelligence/quota"
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Resolve: Resolve.Interface, Sendable {
        public protocol Interface {
            func create(accountId: String, _ request: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Resolve.Request.Create) async throws(Cloudflare.Failure)
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Resolve: HTTP.Interface {}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Resolve.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/priority-intelligence/resolve"
        HTTP.Body.json(CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Resolve.Request.Create.self)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Resolve {
    public enum Request {}
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Resolve.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var definition: Cloudflare.CloudforceOneEventsPirDefinition

        public init(definition: Cloudflare.CloudforceOneEventsPirDefinition) {
            self.definition = definition
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Topics: Topics.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Topics.Reply.Get
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Topics: HTTP.Interface {}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Topics.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/priority-intelligence/topics"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Topics.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Topics.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Topics {
    public enum Reply {}
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Topics.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors5]
        public var messages: [Cloudflare.Errors5]
        public var result: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Topics.Reply.Get.Result
        public let success: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Topics.Reply.Get.Success

        public init(errors: [Cloudflare.Errors5], messages: [Cloudflare.Errors5], result: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Topics.Reply.Get.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors5],
            messages: [Cloudflare.Errors5],
            result: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Topics.Reply.Get.Result,
            success: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Topics.Reply.Get.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Topics.Reply.Get.Success {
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

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Topics.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var organizationTypes: [Cloudflare.CloudforceOneEventsPirOrganizationType]
        public var topicFamilies: [Cloudflare.CloudforceOneEventsPirTopicFamily]
        public var topics: [Cloudflare.CloudforceOneEventsPirTopic]

        public init(
            organizationTypes: [Cloudflare.CloudforceOneEventsPirOrganizationType],
            topicFamilies: [Cloudflare.CloudforceOneEventsPirTopicFamily],
            topics: [Cloudflare.CloudforceOneEventsPirTopic]
        ) {
            self.organizationTypes = organizationTypes
            self.topicFamilies = topicFamilies
            self.topics = topics
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Topics.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PriorityIntelligence: PriorityIntelligence.Interface, Sendable {
        public protocol Interface {
            var constants: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Constants { get }
            var filters: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Filters { get }
            var interests: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Interests { get }
            var matches: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Matches { get }
            var profile: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Profile { get }
            var quota: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Quota { get }
            var resolve: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Resolve { get }
            var topics: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Topics { get }
            func get(accountId: String, _ query: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Request.GetAccountIdQuery) async throws(Cloudflare.Failure)
            func create(accountId: String, _ request: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Request.Create) async throws(Cloudflare.Failure)
            func get(accountId: String, priorityId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure)
            func replace(
                accountId: String,
                priorityId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Request.Replace
            ) async throws(Cloudflare.Failure)
            func delete(accountId: String, priorityId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure)
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence: HTTP.Interface {}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.GetAccountIdQuery: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/priority-intelligence"
        HTTP.Query.form(CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Request.GetAccountIdQuery.self)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/priority-intelligence"
        HTTP.Body.json(CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Request.Create.self)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.GetAccountIdPriorityId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except(
            "client/v4/accounts/{}/cloudforce-one/v2/priority-intelligence/constants",
            "client/v4/accounts/{}/cloudforce-one/v2/priority-intelligence/interests",
            "client/v4/accounts/{}/cloudforce-one/v2/priority-intelligence/profile",
            "client/v4/accounts/{}/cloudforce-one/v2/priority-intelligence/topics"
        )
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/priority-intelligence"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("client/v4/accounts/{}/cloudforce-one/v2/priority-intelligence/profile")
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/priority-intelligence"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Request.Replace.self)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("client/v4/accounts/{}/cloudforce-one/v2/priority-intelligence/profile")
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/priority-intelligence"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence {
    public enum Request {}
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Request {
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

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var basedOn: Cloudflare.BasedOn?
        public var datasetScope: Cloudflare.DatasetScope?
        public var definition: Cloudflare.CloudforceOneEventsPirDefinition?
        public var digestIntervalHours: Int64?
        public var intent: Cloudflare.Intent?
        public var labels: [String]?
        public var model: String?
        public var notificationMode: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Request.Create.NotificationMode?
        public var priority: Int64?
        public var query: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Request.Create.Query?
        public var querySource: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Request.Create.QuerySource?
        public var requirement: String?
        public var status: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Request.Create.Status?
        public var title: String?
        public var tlp: String?

        public init(
            basedOn: Cloudflare.BasedOn? = nil,
            datasetScope: Cloudflare.DatasetScope? = nil,
            definition: Cloudflare.CloudforceOneEventsPirDefinition? = nil,
            digestIntervalHours: Int64? = nil,
            intent: Cloudflare.Intent? = nil,
            labels: [String]? = nil,
            model: String? = nil,
            notificationMode: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Request.Create.NotificationMode? = nil,
            priority: Int64? = nil,
            query: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Request.Create.Query? = nil,
            querySource: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Request.Create.QuerySource? = nil,
            requirement: String? = nil,
            status: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Request.Create.Status? = nil,
            title: String? = nil,
            tlp: String? = nil
        ) {
            self.basedOn = basedOn
            self.datasetScope = datasetScope
            self.definition = definition
            self.digestIntervalHours = digestIntervalHours
            self.intent = intent
            self.labels = labels
            self.model = model
            self.notificationMode = notificationMode
            self.priority = priority
            self.query = query
            self.querySource = querySource
            self.requirement = requirement
            self.status = status
            self.title = title
            self.tlp = tlp
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var basedOn: Cloudflare.BasedOn?
        public var confirmQuery: Bool?
        public var datasetScope: Cloudflare.DatasetScope?
        public var definition: Cloudflare.CloudforceOneEventsPirDefinition?
        public var digestIntervalHours: Int64?
        public var intent: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Request.Replace.Intent?
        public var labels: [String]?
        public var model: String?
        public var notificationMode: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Request.Replace.NotificationMode?
        public var priority: Int64?
        public var query: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Request.Replace.Query?
        public var querySource: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Request.Replace.QuerySource?
        public var requirement: String?
        public var revision: Int64?
        public var status: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Request.Replace.Status?
        public var title: String?
        public var tlp: String?

        public init(
            basedOn: Cloudflare.BasedOn? = nil,
            confirmQuery: Bool? = nil,
            datasetScope: Cloudflare.DatasetScope? = nil,
            definition: Cloudflare.CloudforceOneEventsPirDefinition? = nil,
            digestIntervalHours: Int64? = nil,
            intent: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Request.Replace.Intent? = nil,
            labels: [String]? = nil,
            model: String? = nil,
            notificationMode: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Request.Replace.NotificationMode? = nil,
            priority: Int64? = nil,
            query: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Request.Replace.Query? = nil,
            querySource: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Request.Replace.QuerySource? = nil,
            requirement: String? = nil,
            revision: Int64? = nil,
            status: CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Request.Replace.Status? = nil,
            title: String? = nil,
            tlp: String? = nil
        ) {
            self.basedOn = basedOn
            self.confirmQuery = confirmQuery
            self.datasetScope = datasetScope
            self.definition = definition
            self.digestIntervalHours = digestIntervalHours
            self.intent = intent
            self.labels = labels
            self.model = model
            self.notificationMode = notificationMode
            self.priority = priority
            self.query = query
            self.querySource = querySource
            self.requirement = requirement
            self.revision = revision
            self.status = status
            self.title = title
            self.tlp = tlp
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Request.Create.NotificationMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "immediate": .immediate
            case "digest": .digest
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .immediate: "immediate"
        case .digest: "digest"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Request.Create.QuerySource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "generated": .generated
            case "edited": .edited
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .generated: "generated"
        case .edited: "edited"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Request.Create.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "draft": .draft
            case "active": .active
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draft: "draft"
        case .active: "active"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Request.Create {
    public enum NotificationMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case immediate
        case digest
        case other(String)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Query: Hashable, Sendable, JSON.Coded {
        public var branches: [[Cloudflare.Search]]
        public var version: Int64?

        public init(branches: [[Cloudflare.Search]], version: Int64? = nil) {
            self.branches = branches
            self.version = version
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Request.Create {
    public enum QuerySource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case generated
        case edited
        case other(String)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Request.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case active
        case other(String)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Request.Replace.NotificationMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "immediate": .immediate
            case "digest": .digest
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .immediate: "immediate"
        case .digest: "digest"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Request.Replace.QuerySource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "generated": .generated
            case "edited": .edited
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .generated: "generated"
        case .edited: "edited"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Request.Replace.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "draft": .draft
            case "active": .active
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draft: "draft"
        case .active: "active"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Intent: Hashable, Sendable, JSON.Coded {
        public var clauses: [Cloudflare.Clauses]
        public var indicators: [String]
        public var unsupportedTerms: [String]
        public var exclusions: Cloudflare.Exclusions?

        public init(clauses: [Cloudflare.Clauses], indicators: [String], unsupportedTerms: [String], exclusions: Cloudflare.Exclusions? = nil) {
            self.clauses = clauses
            self.indicators = indicators
            self.unsupportedTerms = unsupportedTerms
            self.exclusions = exclusions
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Request.Replace {
    public enum NotificationMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case immediate
        case digest
        case other(String)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Query: Hashable, Sendable, JSON.Coded {
        public var branches: [[Cloudflare.Search]]
        public var version: Int64?

        public init(branches: [[Cloudflare.Search]], version: Int64? = nil) {
            self.branches = branches
            self.version = version
        }
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Request.Replace {
    public enum QuerySource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case generated
        case edited
        case other(String)
    }
}

extension CloudflareContracts4.Accounts.CloudforceOne.V2.PriorityIntelligence.Request.Replace {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case active
        case other(String)
    }
}
