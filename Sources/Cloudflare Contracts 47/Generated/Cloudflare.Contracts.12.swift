public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_2
public import Cloudflare_Types_6
public import Coder
import Coder_Macros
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
    public struct Validate: Validate.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: CloudflareContracts47.Accounts.CloudforceOne.Rules.Validate.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.CloudforceOneValidationResponse
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Validate: HTTP.Interface {}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Validate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/rules/validate"
        HTTP.Body.json(CloudflareContracts47.Accounts.CloudforceOne.Rules.Validate.Request.Create.self)
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Validate {
    public enum Request {}
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Validate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var content: String
        public var name: String
        @Named("excludeRuleId")
        public var excludeRuleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var namespaces: [String]?
        public var path: String?

        public init(content: String, name: String, excludeRuleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, namespaces: [String]? = nil, path: String? = nil) {
            self.content = content
            self.name = name
            self.excludeRuleId = excludeRuleId
            self.namespaces = namespaces
            self.path = path
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rules: Rules.Interface, Sendable {
        public protocol Interface {
            var approvals: CloudflareContracts47.Accounts.CloudforceOne.Rules.Approvals { get }
            var exemptions: CloudflareContracts47.Accounts.CloudforceOne.Rules.Exemptions { get }
            var managed: CloudflareContracts47.Accounts.CloudforceOne.Rules.Managed { get }
            var search: CloudflareContracts47.Accounts.CloudforceOne.Rules.Search { get }
            var stats: CloudflareContracts47.Accounts.CloudforceOne.Rules.Stats { get }
            var structured: CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured { get }
            var tree: CloudflareContracts47.Accounts.CloudforceOne.Rules.Tree { get }
            var validate: CloudflareContracts47.Accounts.CloudforceOne.Rules.Validate { get }
            func list(
                accountId: String,
                _ query: CloudflareContracts47.Accounts.CloudforceOne.Rules.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.CloudforceOneRulesPreviewListResponse
            func create(
                accountId: String,
                _ request: CloudflareContracts47.Accounts.CloudforceOne.Rules.Request.Create
            ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, CloudflareContracts47.Accounts.CloudforceOne.Rules.Reply.CreateReply>
            func delete(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.CloudforceOneDeleteAllResponse
            func get(accountId: String, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.CloudforceOneRulePreview
            func replace(
                accountId: String,
                id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts47.Accounts.CloudforceOne.Rules.Request.Replace
            ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, CloudflareContracts47.Accounts.CloudforceOne.Rules.Reply.ReplaceReply>
            func delete(
                accountId: String,
                id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts47.Accounts.CloudforceOne.Rules.Request.DeleteAccountIdId
            ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, CloudflareContracts47.Accounts.CloudforceOne.Rules.Reply.DeleteAccountIdIdReply>
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules: HTTP.Interface {}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/rules"
        HTTP.Query.form(CloudflareContracts47.Accounts.CloudforceOne.Rules.Request.ListQuery.self)
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/rules"
        HTTP.Body.json(CloudflareContracts47.Accounts.CloudforceOne.Rules.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Cases<CloudflareContracts47.Accounts.CloudforceOne.Rules.Reply.CreateReply>>, Cloudflare.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), CloudflareContracts47.Accounts.CloudforceOne.Rules.Reply.CreateReply.coder), or: Cloudflare.Failure.refusal)
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.DeleteAccountId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/rules"
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except(
            "client/v4/accounts/{}/cloudforce-one/rules/approvals",
            "client/v4/accounts/{}/cloudforce-one/rules/exemptions",
            "client/v4/accounts/{}/cloudforce-one/rules/managed",
            "client/v4/accounts/{}/cloudforce-one/rules/search",
            "client/v4/accounts/{}/cloudforce-one/rules/stats",
            "client/v4/accounts/{}/cloudforce-one/rules/structured",
            "client/v4/accounts/{}/cloudforce-one/rules/tree"
        )
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/rules"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("client/v4/accounts/{}/cloudforce-one/rules/exemptions")
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/rules"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(CloudflareContracts47.Accounts.CloudforceOne.Rules.Request.Replace.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Cases<CloudflareContracts47.Accounts.CloudforceOne.Rules.Reply.ReplaceReply>>, Cloudflare.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), CloudflareContracts47.Accounts.CloudforceOne.Rules.Reply.ReplaceReply.coder), or: Cloudflare.Failure.refusal)
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.DeleteAccountIdId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("client/v4/accounts/{}/cloudforce-one/rules/exemptions")
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/rules"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(CloudflareContracts47.Accounts.CloudforceOne.Rules.Request.DeleteAccountIdId.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Cases<CloudflareContracts47.Accounts.CloudforceOne.Rules.Reply.DeleteAccountIdIdReply>>, Cloudflare.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), CloudflareContracts47.Accounts.CloudforceOne.Rules.Reply.DeleteAccountIdIdReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules {
    public enum Request {}
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var namespace: CloudflareContracts47.Accounts.CloudforceOne.Rules.Request.ListQuery.Namespace?
        public var path: CloudflareContracts47.Accounts.CloudforceOne.Rules.Request.ListQuery.Path?
        public var recursive: CloudflareContracts47.Accounts.CloudforceOne.Rules.Request.ListQuery.Recursive?
        public var search: String?
        public var isPublic: CloudflareContracts47.Accounts.CloudforceOne.Rules.Request.ListQuery.IsPublic?
        public var limit: Int64?
        public var offset: Int64?

        public init(
            namespace: CloudflareContracts47.Accounts.CloudforceOne.Rules.Request.ListQuery.Namespace? = nil,
            path: CloudflareContracts47.Accounts.CloudforceOne.Rules.Request.ListQuery.Path? = nil,
            recursive: CloudflareContracts47.Accounts.CloudforceOne.Rules.Request.ListQuery.Recursive? = nil,
            search: String? = nil,
            isPublic: CloudflareContracts47.Accounts.CloudforceOne.Rules.Request.ListQuery.IsPublic? = nil,
            limit: Int64? = nil,
            offset: Int64? = nil
        ) {
            self.namespace = namespace
            self.path = path
            self.recursive = recursive
            self.search = search
            self.isPublic = isPublic
            self.limit = limit
            self.offset = offset
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var content: String
        public var name: String
        public var path: String
        public var actions: [Cloudflare.CloudforceOneRuleAction]?
        public var commitMessage: String?
        public var description: String?
        public var enabled: Bool?
        public var isPublic: Bool?
        public var meta: [Cloudflare.CloudforceOneMetaInputEntry]?
        public var namespaces: [String]?

        public init(
            content: String,
            name: String,
            path: String,
            actions: [Cloudflare.CloudforceOneRuleAction]? = nil,
            commitMessage: String? = nil,
            description: String? = nil,
            enabled: Bool? = nil,
            isPublic: Bool? = nil,
            meta: [Cloudflare.CloudforceOneMetaInputEntry]? = nil,
            namespaces: [String]? = nil
        ) {
            self.content = content
            self.name = name
            self.path = path
            self.actions = actions
            self.commitMessage = commitMessage
            self.description = description
            self.enabled = enabled
            self.isPublic = isPublic
            self.meta = meta
            self.namespaces = namespaces
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var commitMessage: String?
        public var content: String?
        public var description: String?
        public var enabled: Bool?
        public var isPublic: Bool?
        public var meta: [Cloudflare.CloudforceOneMetaInputEntry]?
        public var name: String?
        public var namespaces: [String]?
        public var path: String?

        public init(
            commitMessage: String? = nil,
            content: String? = nil,
            description: String? = nil,
            enabled: Bool? = nil,
            isPublic: Bool? = nil,
            meta: [Cloudflare.CloudforceOneMetaInputEntry]? = nil,
            name: String? = nil,
            namespaces: [String]? = nil,
            path: String? = nil
        ) {
            self.commitMessage = commitMessage
            self.content = content
            self.description = description
            self.enabled = enabled
            self.isPublic = isPublic
            self.meta = meta
            self.name = name
            self.namespaces = namespaces
            self.path = path
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteAccountIdId: Hashable, Sendable, JSON.Coded {
        public var commitMessage: String?

        public init(commitMessage: String? = nil) {
            self.commitMessage = commitMessage
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules {
    public enum Reply {}
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Reply {
    public enum CreateReply: Hashable, Sendable {
        case created(Cloudflare.CloudforceOneRule)
        case accepted(Cloudflare.CloudforceOneApprovalPendingResponse)
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Reply {
    public enum ReplaceReply: Hashable, Sendable {
        case ok(Cloudflare.CloudforceOneRulePreview)
        case accepted(Cloudflare.CloudforceOneApprovalPendingResponse)
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Reply {
    public enum DeleteAccountIdIdReply: Hashable, Sendable {
        case ok(Cloudflare.CloudforceOneSuccessResponse)
        case accepted(Cloudflare.CloudforceOneApprovalPendingResponse)
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Request.ListQuery.Namespace {
    public static var fields: Cloudflare.ChoicesValue<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Cloudflare.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Cloudflare.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Request.ListQuery.Path {
    public static var fields: Cloudflare.ChoicesValue<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Cloudflare.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Cloudflare.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Request.ListQuery.Recursive {
    public var description: String { rawValue }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Request.ListQuery.IsPublic {
    public var description: String { rawValue }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Request.ListQuery {
    public indirect enum Namespace: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Request.ListQuery {
    public indirect enum Path: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Request.ListQuery {
    public enum Recursive: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Request.ListQuery {
    public enum IsPublic: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Reply.CreateReply {
    static var coder: HTTP.Reply.Cases<CloudflareContracts47.Accounts.CloudforceOne.Rules.Reply.CreateReply> {
        .init(
            reading: { (status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch status.code {
                case 201: .created(try HTTP.Reply.JSON(Cloudflare.CloudforceOneRule.coder).parse(&reply))
                case 202: .accepted(try HTTP.Reply.JSON(Cloudflare.CloudforceOneApprovalPendingResponse.coder).parse(&reply))
                default: throw .malformed
                }
            },
            writing: { (value: CloudflareContracts47.Accounts.CloudforceOne.Rules.Reply.CreateReply, status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch (value, status.code) {
                case (.created(let value), 201): try HTTP.Reply.JSON(Cloudflare.CloudforceOneRule.coder).serialize(value, into: &reply)
                case (.accepted(let value), 202): try HTTP.Reply.JSON(Cloudflare.CloudforceOneApprovalPendingResponse.coder).serialize(value, into: &reply)
                default: throw .unprintable
                }
            }
        )
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Reply.ReplaceReply {
    static var coder: HTTP.Reply.Cases<CloudflareContracts47.Accounts.CloudforceOne.Rules.Reply.ReplaceReply> {
        .init(
            reading: { (status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch status.code {
                case 200: .ok(try HTTP.Reply.JSON(Cloudflare.CloudforceOneRulePreview.coder).parse(&reply))
                case 202: .accepted(try HTTP.Reply.JSON(Cloudflare.CloudforceOneApprovalPendingResponse.coder).parse(&reply))
                default: throw .malformed
                }
            },
            writing: { (value: CloudflareContracts47.Accounts.CloudforceOne.Rules.Reply.ReplaceReply, status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch (value, status.code) {
                case (.ok(let value), 200): try HTTP.Reply.JSON(Cloudflare.CloudforceOneRulePreview.coder).serialize(value, into: &reply)
                case (.accepted(let value), 202): try HTTP.Reply.JSON(Cloudflare.CloudforceOneApprovalPendingResponse.coder).serialize(value, into: &reply)
                default: throw .unprintable
                }
            }
        )
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Reply.DeleteAccountIdIdReply {
    static var coder: HTTP.Reply.Cases<CloudflareContracts47.Accounts.CloudforceOne.Rules.Reply.DeleteAccountIdIdReply> {
        .init(
            reading: { (status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch status.code {
                case 200: .ok(try HTTP.Reply.JSON(Cloudflare.CloudforceOneSuccessResponse.coder).parse(&reply))
                case 202: .accepted(try HTTP.Reply.JSON(Cloudflare.CloudforceOneApprovalPendingResponse.coder).parse(&reply))
                default: throw .malformed
                }
            },
            writing: { (value: CloudflareContracts47.Accounts.CloudforceOne.Rules.Reply.DeleteAccountIdIdReply, status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch (value, status.code) {
                case (.ok(let value), 200): try HTTP.Reply.JSON(Cloudflare.CloudforceOneSuccessResponse.coder).serialize(value, into: &reply)
                case (.accepted(let value), 202): try HTTP.Reply.JSON(Cloudflare.CloudforceOneApprovalPendingResponse.coder).serialize(value, into: &reply)
                default: throw .unprintable
                }
            }
        )
    }
}
