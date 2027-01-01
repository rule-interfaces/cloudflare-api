public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_3
public import Cloudflare_Types_7
public import Cloudflare_Types_8
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts27.Accounts.Rum.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rule: Rule.Interface, Sendable {
        public protocol Interface {
            func create(accountId: String, rulesetId: String, _ request: CloudflareContracts27.Accounts.Rum.V2.Rule.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.RumRuleResponseSingle
            func replace(
                accountId: String,
                rulesetId: String,
                ruleId: String,
                _ request: CloudflareContracts27.Accounts.Rum.V2.Rule.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.RumRuleResponseSingle
            func delete(accountId: String, rulesetId: String, ruleId: String) async throws(Cloudflare.Failure) -> Cloudflare.RumRuleIdResponseSingle
        }
    }
}

extension CloudflareContracts27.Accounts.Rum.V2.Rule: HTTP.Interface {}

extension CloudflareContracts27.Accounts.Rum.V2.Rule.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "rum/v2"
        \.rulesetId
        "rule"
        HTTP.Body.json(CloudflareContracts27.Accounts.Rum.V2.Rule.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RumRuleResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RumRuleResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.Rum.V2.Rule.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "rum/v2"
        \.rulesetId
        "rule"
        \.ruleId
        HTTP.Body.json(CloudflareContracts27.Accounts.Rum.V2.Rule.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RumRuleResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RumRuleResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.Rum.V2.Rule.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "rum/v2"
        \.rulesetId
        "rule"
        \.ruleId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RumRuleIdResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RumRuleIdResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.Rum.V2.Rule {
    public enum Request {}
}

extension CloudflareContracts27.Accounts.Rum.V2.Rule.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var host: String?
        public var inclusive: Bool?
        public var isPaused: Bool?
        public var paths: [String]?

        public init(host: String? = nil, inclusive: Bool? = nil, isPaused: Bool? = nil, paths: [String]? = nil) {
            self.host = host
            self.inclusive = inclusive
            self.isPaused = isPaused
            self.paths = paths
        }
    }
}

extension CloudflareContracts27.Accounts.Rum.V2.Rule.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var host: String?
        public var inclusive: Bool?
        public var isPaused: Bool?
        public var paths: [String]?

        public init(host: String? = nil, inclusive: Bool? = nil, isPaused: Bool? = nil, paths: [String]? = nil) {
            self.host = host
            self.inclusive = inclusive
            self.isPaused = isPaused
            self.paths = paths
        }
    }
}

extension CloudflareContracts27.Accounts.Rum.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rules: Rules.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, rulesetId: String) async throws(Cloudflare.Failure) -> Cloudflare.RumRulesResponseCollection
            func create(
                accountId: String,
                rulesetId: String,
                _ request: CloudflareContracts27.Accounts.Rum.V2.Rules.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.RumRulesResponseCollection
        }
    }
}

extension CloudflareContracts27.Accounts.Rum.V2.Rules: HTTP.Interface {}

extension CloudflareContracts27.Accounts.Rum.V2.Rules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "rum/v2"
        \.rulesetId
        "rules"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RumRulesResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RumRulesResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.Rum.V2.Rules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "rum/v2"
        \.rulesetId
        "rules"
        HTTP.Body.json(CloudflareContracts27.Accounts.Rum.V2.Rules.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RumRulesResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RumRulesResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts27.Accounts.Rum.V2.Rules {
    public enum Request {}
}

extension CloudflareContracts27.Accounts.Rum.V2.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var deleteRules: [String]?
        public var rules: [CloudflareContracts27.Accounts.Rum.V2.Rules.Request.Create.Rules]?

        public init(deleteRules: [String]? = nil, rules: [CloudflareContracts27.Accounts.Rum.V2.Rules.Request.Create.Rules]? = nil) {
            self.deleteRules = deleteRules
            self.rules = rules
        }
    }
}

extension CloudflareContracts27.Accounts.Rum.V2.Rules.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rules: Hashable, Sendable, JSON.Coded {
        public var host: String?
        public var id: String?
        public var inclusive: Bool?
        public var isPaused: Bool?
        public var paths: [String]?

        public init(host: String? = nil, id: String? = nil, inclusive: Bool? = nil, isPaused: Bool? = nil, paths: [String]? = nil) {
            self.host = host
            self.id = id
            self.inclusive = inclusive
            self.isPaused = isPaused
            self.paths = paths
        }
    }
}

extension CloudflareContracts27.Accounts.Rum {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V2: V2.Interface, Sendable {
        public protocol Interface {
            var rule: CloudflareContracts27.Accounts.Rum.V2.Rule { get }
            var rules: CloudflareContracts27.Accounts.Rum.V2.Rules { get }
        }
    }
}

extension CloudflareContracts27.Accounts.Rum.V2: HTTP.Interface {}

extension CloudflareContracts27.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rum: Rum.Interface, Sendable {
        public protocol Interface {
            var siteInfo: CloudflareContracts27.Accounts.Rum.SiteInfo { get }
            var v2: CloudflareContracts27.Accounts.Rum.V2 { get }
        }
    }
}

extension CloudflareContracts27.Accounts.Rum: HTTP.Interface {}

extension CloudflareContracts27.Accounts.Scim.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Groups: Groups.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, _ query: CloudflareContracts27.Accounts.Scim.V2.Groups.Request.GetAccountIdQuery) async throws(Cloudflare.Failure) -> Cloudflare.IamScimGroupListResponse
            func create(accountId: String, _ request: CloudflareContracts27.Accounts.Scim.V2.Groups.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.IamScimGroup
            func get(accountId: String, groupId: String) async throws(Cloudflare.Failure) -> Cloudflare.IamScimGroup
            func replace(accountId: String, groupId: String, _ request: CloudflareContracts27.Accounts.Scim.V2.Groups.Request.Replace) async throws(Cloudflare.Failure) -> Cloudflare.IamScimGroup
            func update(accountId: String, groupId: String, _ request: CloudflareContracts27.Accounts.Scim.V2.Groups.Request.Update) async throws(Cloudflare.Failure) -> Cloudflare.IamScimGroup
            func delete(accountId: String, groupId: String) async throws(Cloudflare.Failure)
        }
    }
}

extension CloudflareContracts27.Accounts.Scim.V2.Groups: HTTP.Interface {}

extension CloudflareContracts27.Accounts.Scim.V2.Groups.GetAccountIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "scim/v2/Groups"
        HTTP.Query.form(CloudflareContracts27.Accounts.Scim.V2.Groups.Request.GetAccountIdQuery.self)
    }
}

extension CloudflareContracts27.Accounts.Scim.V2.Groups.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "scim/v2/Groups"
        HTTP.Body.json(CloudflareContracts27.Accounts.Scim.V2.Groups.Request.Create.self, type: "application", subtype: "scim+json")
    }
}

extension CloudflareContracts27.Accounts.Scim.V2.Groups.GetAccountIdGroupId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "scim/v2/Groups"
        \.groupId
    }
}

extension CloudflareContracts27.Accounts.Scim.V2.Groups.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "scim/v2/Groups"
        \.groupId
        HTTP.Body.json(CloudflareContracts27.Accounts.Scim.V2.Groups.Request.Replace.self, type: "application", subtype: "scim+json")
    }
}

extension CloudflareContracts27.Accounts.Scim.V2.Groups.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "scim/v2/Groups"
        \.groupId
        HTTP.Body.json(CloudflareContracts27.Accounts.Scim.V2.Groups.Request.Update.self, type: "application", subtype: "scim+json")
    }
}

extension CloudflareContracts27.Accounts.Scim.V2.Groups.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "scim/v2/Groups"
        \.groupId
    }
}

extension CloudflareContracts27.Accounts.Scim.V2.Groups {
    public enum Request {}
}

extension CloudflareContracts27.Accounts.Scim.V2.Groups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAccountIdQuery: Hashable, Sendable, Form.Coded {
        @Named("startIndex")
        public var startIndex: Int64?
        public var count: Int64?
        public var filter: String?

        public init(startIndex: Int64? = nil, count: Int64? = nil, filter: String? = nil) {
            self.startIndex = startIndex
            self.count = count
            self.filter = filter
        }
    }
}

extension CloudflareContracts27.Accounts.Scim.V2.Groups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String
        @Named("externalId")
        public var externalId: String?

        public init(displayName: String, externalId: String? = nil) {
            self.displayName = displayName
            self.externalId = externalId
        }
    }
}

extension CloudflareContracts27.Accounts.Scim.V2.Groups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String
        public var schemas: [String]
        @Named("externalId")
        public var externalId: String?
        public var members: [Cloudflare.IamScimGroupPatchMemberValue]?

        public init(displayName: String, schemas: [String], externalId: String? = nil, members: [Cloudflare.IamScimGroupPatchMemberValue]? = nil) {
            self.displayName = displayName
            self.schemas = schemas
            self.externalId = externalId
            self.members = members
        }
    }
}

extension CloudflareContracts27.Accounts.Scim.V2.Groups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("Operations")
        public var operations: [Cloudflare.IamScimGroupPatchOperation]
        public var schemas: [String]

        public init(operations: [Cloudflare.IamScimGroupPatchOperation], schemas: [String]) {
            self.operations = operations
            self.schemas = schemas
        }
    }
}
