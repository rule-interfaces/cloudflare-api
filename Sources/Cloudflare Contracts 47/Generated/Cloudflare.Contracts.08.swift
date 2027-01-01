public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_2
public import Cloudflare_Types_6
public import Coder
public import Form
import Form_IETF_RFC_4122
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

extension CloudflareContracts47.Accounts.CloudforceOne.Rules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Approvals: Approvals.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts47.Accounts.CloudforceOne.Rules.Approvals.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.CloudforceOneRuleApprovalsListResponse
            func get(accountId: String, id: String) async throws(Cloudflare.Failure) -> Cloudflare.CloudforceOneRuleApprovalDetailResponse
            func cancel(accountId: String, id: String) async throws(Cloudflare.Failure) -> Cloudflare.CloudforceOneSuccessResponse
            func resubmit(
                accountId: String,
                id: String,
                _ request: CloudflareContracts47.Accounts.CloudforceOne.Rules.Approvals.Request.Resubmit
            ) async throws(Cloudflare.Failure) -> Cloudflare.CloudforceOneResubmitApprovalResponse
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Approvals: HTTP.Interface {}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Approvals.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/rules/approvals"
        HTTP.Query.form(CloudflareContracts47.Accounts.CloudforceOne.Rules.Approvals.Request.ListQuery.self)
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Approvals.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/rules/approvals"
        \.id
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Approvals.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/rules/approvals"
        \.id
        "cancel"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CloudforceOneSuccessResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CloudforceOneSuccessResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Approvals.Resubmit: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/rules/approvals"
        \.id
        "resubmit"
        HTTP.Body.json(CloudflareContracts47.Accounts.CloudforceOne.Rules.Approvals.Request.Resubmit.self)
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Approvals {
    public enum Request {}
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Approvals.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var status: CloudflareContracts47.Accounts.CloudforceOne.Rules.Approvals.Request.ListQuery.Status?
        public var latestOnly: CloudflareContracts47.Accounts.CloudforceOne.Rules.Approvals.Request.ListQuery.LatestOnly?
        public var limit: Int64?
        public var offset: Int64?
        public var reviewerScope: CloudflareContracts47.Accounts.CloudforceOne.Rules.Approvals.Request.ListQuery.ReviewerScope?
        public var changeType: CloudflareContracts47.Accounts.CloudforceOne.Rules.Approvals.Request.ListQuery.ChangeType?
        public var ruleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            status: CloudflareContracts47.Accounts.CloudforceOne.Rules.Approvals.Request.ListQuery.Status? = nil,
            latestOnly: CloudflareContracts47.Accounts.CloudforceOne.Rules.Approvals.Request.ListQuery.LatestOnly? = nil,
            limit: Int64? = nil,
            offset: Int64? = nil,
            reviewerScope: CloudflareContracts47.Accounts.CloudforceOne.Rules.Approvals.Request.ListQuery.ReviewerScope? = nil,
            changeType: CloudflareContracts47.Accounts.CloudforceOne.Rules.Approvals.Request.ListQuery.ChangeType? = nil,
            ruleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.status = status
            self.latestOnly = latestOnly
            self.limit = limit
            self.offset = offset
            self.reviewerScope = reviewerScope
            self.changeType = changeType
            self.ruleId = ruleId
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Approvals.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Resubmit: Hashable, Sendable, JSON.Coded {
        public var commitMessage: String?
        public var content: String?
        public var description: String?
        public var enabled: Bool?
        public var name: String?
        public var namespaces: [String]?

        public init(commitMessage: String? = nil, content: String? = nil, description: String? = nil, enabled: Bool? = nil, name: String? = nil, namespaces: [String]? = nil) {
            self.commitMessage = commitMessage
            self.content = content
            self.description = description
            self.enabled = enabled
            self.name = name
            self.namespaces = namespaces
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Approvals.Request.ListQuery.Status.Choice {
    public var description: String { rawValue }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Approvals.Request.ListQuery.Status.List {
    public var description: String { rawValue }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Approvals.Request.ListQuery.Status {
    public static var fields: Cloudflare.ChoicesValue<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Cloudflare.read(CloudflareContracts47.Accounts.CloudforceOne.Rules.Approvals.Request.ListQuery.Status.Choice.fields, node) { return .choice(value) }
                if let value = Cloudflare.read(Form.Repeated(CloudflareContracts47.Accounts.CloudforceOne.Rules.Approvals.Request.ListQuery.Status.List.fields), node) { return .list(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .choice(let value): try CloudflareContracts47.Accounts.CloudforceOne.Rules.Approvals.Request.ListQuery.Status.Choice.fields.serialize(value, into: &node)
                case .list(let value): try Form.Repeated(CloudflareContracts47.Accounts.CloudforceOne.Rules.Approvals.Request.ListQuery.Status.List.fields).serialize(value, into: &node)
                }
            }
        )
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Approvals.Request.ListQuery.Status {
    public enum Choice: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pending
        case approved
        case rejected
        case cancelled
        case all
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Approvals.Request.ListQuery.Status {
    public enum List: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pending
        case approved
        case rejected
        case cancelled
        case all
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Approvals.Request.ListQuery.LatestOnly {
    public var description: String { rawValue }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Approvals.Request.ListQuery.ReviewerScope {
    public var description: String { rawValue }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Approvals.Request.ListQuery.ChangeType {
    public var description: String { rawValue }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Approvals.Request.ListQuery {
    public indirect enum Status: Hashable, Sendable, Form.Coded {
        case choice(CloudflareContracts47.Accounts.CloudforceOne.Rules.Approvals.Request.ListQuery.Status.Choice)
        case list([CloudflareContracts47.Accounts.CloudforceOne.Rules.Approvals.Request.ListQuery.Status.List])
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Approvals.Request.ListQuery {
    public enum LatestOnly: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Approvals.Request.ListQuery {
    public enum ReviewerScope: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `default`
        case email
        case unresolved
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Approvals.Request.ListQuery {
    public enum ChangeType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case create
        case update
        case delete
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Exemptions: Exemptions.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.CloudforceOneAccountExemptions
            func create(
                accountId: String,
                _ request: CloudflareContracts47.Accounts.CloudforceOne.Rules.Exemptions.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.CloudforceOneAccountExemptions
            func replace(
                accountId: String,
                _ request: CloudflareContracts47.Accounts.CloudforceOne.Rules.Exemptions.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.CloudforceOneAccountExemptions
            func delete(
                accountId: String,
                _ request: CloudflareContracts47.Accounts.CloudforceOne.Rules.Exemptions.Request.Delete
            ) async throws(Cloudflare.Failure) -> Cloudflare.CloudforceOneAccountExemptions
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Exemptions: HTTP.Interface {}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Exemptions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/rules/exemptions"
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Exemptions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/rules/exemptions"
        HTTP.Body.json(CloudflareContracts47.Accounts.CloudforceOne.Rules.Exemptions.Request.Create.self)
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Exemptions.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/rules/exemptions"
        HTTP.Body.json(CloudflareContracts47.Accounts.CloudforceOne.Rules.Exemptions.Request.Replace.self)
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Exemptions.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/rules/exemptions"
        HTTP.Body.json(CloudflareContracts47.Accounts.CloudforceOne.Rules.Exemptions.Request.Delete.self)
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Exemptions {
    public enum Request {}
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Exemptions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var namespace: [String]?
        public var tagMatch: [String]?
        public var workerName: [String]?

        public init(namespace: [String]? = nil, tagMatch: [String]? = nil, workerName: [String]? = nil) {
            self.namespace = namespace
            self.tagMatch = tagMatch
            self.workerName = workerName
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Exemptions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var namespace: [Cloudflare.CloudforceOneExemptionUpdateEntry]?
        public var tagMatch: [Cloudflare.CloudforceOneExemptionUpdateEntry]?
        public var workerName: [Cloudflare.CloudforceOneExemptionUpdateEntry]?

        public init(
            namespace: [Cloudflare.CloudforceOneExemptionUpdateEntry]? = nil,
            tagMatch: [Cloudflare.CloudforceOneExemptionUpdateEntry]? = nil,
            workerName: [Cloudflare.CloudforceOneExemptionUpdateEntry]? = nil
        ) {
            self.namespace = namespace
            self.tagMatch = tagMatch
            self.workerName = workerName
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Exemptions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var namespace: [String]?
        public var tagMatch: [String]?
        public var workerName: [String]?

        public init(namespace: [String]? = nil, tagMatch: [String]? = nil, workerName: [String]? = nil) {
            self.namespace = namespace
            self.tagMatch = tagMatch
            self.workerName = workerName
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Managed: Managed.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> CloudflareContracts47.Accounts.CloudforceOne.Rules.Managed.Reply.Get
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Managed: HTTP.Interface {}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Managed.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/rules/managed"
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Managed {
    public enum Reply {}
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Managed.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var metadata: CloudflareContracts47.Accounts.CloudforceOne.Rules.Managed.Reply.Get.Metadata
        public var rules: [CloudflareContracts47.Accounts.CloudforceOne.Rules.Managed.Reply.Get.Rules]

        public init(metadata: CloudflareContracts47.Accounts.CloudforceOne.Rules.Managed.Reply.Get.Metadata, rules: [CloudflareContracts47.Accounts.CloudforceOne.Rules.Managed.Reply.Get.Rules]) {
            self.metadata = metadata
            self.rules = rules
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Managed.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        public var fetchedAt: String
        public var totalRules: Double

        public init(fetchedAt: String, totalRules: Double) {
            self.fetchedAt = fetchedAt
            self.totalRules = totalRules
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Managed.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rules: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var name: String

        public init(description: String, name: String) {
            self.description = description
            self.name = name
        }
    }
}
