public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_2
public import Cloudflare_Types_4
public import Cloudflare_Types_6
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

extension CloudflareContracts47.Accounts.CloudforceOne.Rules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Structured: Structured.Interface, Sendable {
        public protocol Interface {
            var approvals: CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Approvals { get }
            var schema: CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Schema { get }
            var validate: CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Validate { get }
            func list(
                accountId: String,
                _ query: CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.CloudforceOneEmailRulesListResponse
            func create(
                accountId: String,
                _ request: CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Request.Create
            ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Reply.CreateReply>
            func get(accountId: String, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.CloudforceOneRulePreview
            func replace(
                accountId: String,
                id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Request.Replace
            ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Reply.ReplaceReply>
            func delete(
                accountId: String,
                id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Reply.DeleteReply>
            func test(
                accountId: String,
                id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Request.Test
            ) async throws(Cloudflare.Failure) -> CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Reply.Test
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured: HTTP.Interface {}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/rules/structured"
        HTTP.Query.form(CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Request.ListQuery.self)
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/rules/structured"
        HTTP.Body.json(CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Cases<CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Reply.CreateReply>>, Cloudflare.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Reply.CreateReply.coder), or: Cloudflare.Failure.refusal)
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/cloudforce-one/rules/structured/schema")
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/rules/structured"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/rules/structured"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Request.Replace.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Cases<CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Reply.ReplaceReply>>, Cloudflare.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Reply.ReplaceReply.coder), or: Cloudflare.Failure.refusal)
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/rules/structured"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Cases<CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Reply.DeleteReply>>, Cloudflare.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Reply.DeleteReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Test: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/rules/structured"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "test"
        HTTP.Body.json(CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Request.Test.self)
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured {
    public enum Request {}
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var offset: Int64?
        public var search: String?

        public init(limit: Int64? = nil, offset: Int64? = nil, search: String? = nil) {
            self.limit = limit
            self.offset = offset
            self.search = search
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var condition: Cloudflare.CloudforceOneEmailRuleConditionGroup
        public var name: String
        public var description: String?
        public var enabled: Bool?
        public var meta: [Cloudflare.CloudforceOneMetaInputEntry]?
        public var status: CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Request.Create.Status?
        public var strings: [Cloudflare.Strings]?

        public init(
            condition: Cloudflare.CloudforceOneEmailRuleConditionGroup,
            name: String,
            description: String? = nil,
            enabled: Bool? = nil,
            meta: [Cloudflare.CloudforceOneMetaInputEntry]? = nil,
            status: CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Request.Create.Status? = nil,
            strings: [Cloudflare.Strings]? = nil
        ) {
            self.condition = condition
            self.name = name
            self.description = description
            self.enabled = enabled
            self.meta = meta
            self.status = status
            self.strings = strings
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var condition: Cloudflare.CloudforceOneEmailRuleConditionGroup?
        public var description: String?
        public var enabled: Bool?
        public var meta: [Cloudflare.CloudforceOneMetaInputEntry]?
        public var name: String?
        public var status: CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Request.Replace.Status?
        public var strings: [Cloudflare.Strings]?

        public init(
            condition: Cloudflare.CloudforceOneEmailRuleConditionGroup? = nil,
            description: String? = nil,
            enabled: Bool? = nil,
            meta: [Cloudflare.CloudforceOneMetaInputEntry]? = nil,
            name: String? = nil,
            status: CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Request.Replace.Status? = nil,
            strings: [Cloudflare.Strings]? = nil
        ) {
            self.condition = condition
            self.description = description
            self.enabled = enabled
            self.meta = meta
            self.name = name
            self.status = status
            self.strings = strings
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Test: Hashable, Sendable, JSON.Coded {
        public var sampleJson: String

        public init(sampleJson: String) {
            self.sampleJson = sampleJson
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured {
    public enum Reply {}
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Reply {
    public enum CreateReply: Hashable, Sendable {
        case created(Cloudflare.CloudforceOneRulePreview)
        case accepted(Cloudflare.CloudforceOneApprovalPendingResponse)
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Reply {
    public enum ReplaceReply: Hashable, Sendable {
        case ok(Cloudflare.CloudforceOneRulePreview)
        case accepted(Cloudflare.CloudforceOneApprovalPendingResponse)
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Reply {
    public enum DeleteReply: Hashable, Sendable {
        case ok(Cloudflare.CloudforceOneSuccessResponse)
        case accepted(Cloudflare.CloudforceOneApprovalPendingResponse)
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Test: Hashable, Sendable, JSON.Coded {
        public var matched: Bool
        public var rules: [String]
        public var error: String?

        public init(matched: Bool, rules: [String], error: String? = nil) {
            self.matched = matched
            self.rules = rules
            self.error = error
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Request.Create.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "silent": .silent
            case "blocking": .blocking
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .silent: "silent"
        case .blocking: "blocking"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Request.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case silent
        case blocking
        case other(String)
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Reply.CreateReply {
    static var coder: HTTP.Reply.Cases<CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Reply.CreateReply> {
        .init(
            reading: { (status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch status.code {
                case 201: .created(try HTTP.Reply.JSON(Cloudflare.CloudforceOneRulePreview.coder).parse(&reply))
                case 202: .accepted(try HTTP.Reply.JSON(Cloudflare.CloudforceOneApprovalPendingResponse.coder).parse(&reply))
                default: throw .malformed
                }
            },
            writing: { (value: CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Reply.CreateReply, status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch (value, status.code) {
                case (.created(let value), 201): try HTTP.Reply.JSON(Cloudflare.CloudforceOneRulePreview.coder).serialize(value, into: &reply)
                case (.accepted(let value), 202): try HTTP.Reply.JSON(Cloudflare.CloudforceOneApprovalPendingResponse.coder).serialize(value, into: &reply)
                default: throw .unprintable
                }
            }
        )
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Request.Replace.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "silent": .silent
            case "blocking": .blocking
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .silent: "silent"
        case .blocking: "blocking"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Request.Replace {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case silent
        case blocking
        case other(String)
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Reply.ReplaceReply {
    static var coder: HTTP.Reply.Cases<CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Reply.ReplaceReply> {
        .init(
            reading: { (status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch status.code {
                case 200: .ok(try HTTP.Reply.JSON(Cloudflare.CloudforceOneRulePreview.coder).parse(&reply))
                case 202: .accepted(try HTTP.Reply.JSON(Cloudflare.CloudforceOneApprovalPendingResponse.coder).parse(&reply))
                default: throw .malformed
                }
            },
            writing: { (value: CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Reply.ReplaceReply, status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch (value, status.code) {
                case (.ok(let value), 200): try HTTP.Reply.JSON(Cloudflare.CloudforceOneRulePreview.coder).serialize(value, into: &reply)
                case (.accepted(let value), 202): try HTTP.Reply.JSON(Cloudflare.CloudforceOneApprovalPendingResponse.coder).serialize(value, into: &reply)
                default: throw .unprintable
                }
            }
        )
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Reply.DeleteReply {
    static var coder: HTTP.Reply.Cases<CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Reply.DeleteReply> {
        .init(
            reading: { (status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch status.code {
                case 200: .ok(try HTTP.Reply.JSON(Cloudflare.CloudforceOneSuccessResponse.coder).parse(&reply))
                case 202: .accepted(try HTTP.Reply.JSON(Cloudflare.CloudforceOneApprovalPendingResponse.coder).parse(&reply))
                default: throw .malformed
                }
            },
            writing: { (value: CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Reply.DeleteReply, status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch (value, status.code) {
                case (.ok(let value), 200): try HTTP.Reply.JSON(Cloudflare.CloudforceOneSuccessResponse.coder).serialize(value, into: &reply)
                case (.accepted(let value), 202): try HTTP.Reply.JSON(Cloudflare.CloudforceOneApprovalPendingResponse.coder).serialize(value, into: &reply)
                default: throw .unprintable
                }
            }
        )
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tree: Tree.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.CloudforceOneTreeResponse
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Tree: HTTP.Interface {}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Tree.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/rules/tree"
    }
}
