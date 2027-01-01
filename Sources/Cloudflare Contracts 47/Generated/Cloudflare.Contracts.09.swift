public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_2
public import Cloudflare_Types_4
public import Cloudflare_Types_6
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts47.Accounts.CloudforceOne.Rules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts47.Accounts.CloudforceOne.Rules.Search.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.CloudforceOneRulesSearchResponse
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Search: HTTP.Interface {}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Search.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/rules/search"
        HTTP.Query.form(CloudflareContracts47.Accounts.CloudforceOne.Rules.Search.Request.ListQuery.self)
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Search {
    public enum Request {}
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Search.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var query: String
        public var namespace: CloudflareContracts47.Accounts.CloudforceOne.Rules.Search.Request.ListQuery.Namespace?
        public var path: CloudflareContracts47.Accounts.CloudforceOne.Rules.Search.Request.ListQuery.Path?
        public var recursive: CloudflareContracts47.Accounts.CloudforceOne.Rules.Search.Request.ListQuery.Recursive?
        public var search: String?
        public var isPublic: CloudflareContracts47.Accounts.CloudforceOne.Rules.Search.Request.ListQuery.IsPublic?
        public var limit: Int64?
        public var offset: Int64?
        public var mode: CloudflareContracts47.Accounts.CloudforceOne.Rules.Search.Request.ListQuery.Mode?
        public var language: CloudflareContracts47.Accounts.CloudforceOne.Rules.Search.Request.ListQuery.Language?

        public init(
            query: String,
            namespace: CloudflareContracts47.Accounts.CloudforceOne.Rules.Search.Request.ListQuery.Namespace? = nil,
            path: CloudflareContracts47.Accounts.CloudforceOne.Rules.Search.Request.ListQuery.Path? = nil,
            recursive: CloudflareContracts47.Accounts.CloudforceOne.Rules.Search.Request.ListQuery.Recursive? = nil,
            search: String? = nil,
            isPublic: CloudflareContracts47.Accounts.CloudforceOne.Rules.Search.Request.ListQuery.IsPublic? = nil,
            limit: Int64? = nil,
            offset: Int64? = nil,
            mode: CloudflareContracts47.Accounts.CloudforceOne.Rules.Search.Request.ListQuery.Mode? = nil,
            language: CloudflareContracts47.Accounts.CloudforceOne.Rules.Search.Request.ListQuery.Language? = nil
        ) {
            self.query = query
            self.namespace = namespace
            self.path = path
            self.recursive = recursive
            self.search = search
            self.isPublic = isPublic
            self.limit = limit
            self.offset = offset
            self.mode = mode
            self.language = language
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Search.Request.ListQuery.Namespace {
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

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Search.Request.ListQuery.Path {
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

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Search.Request.ListQuery.Recursive {
    public var description: String { rawValue }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Search.Request.ListQuery.IsPublic {
    public var description: String { rawValue }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Search.Request.ListQuery.Mode {
    public var description: String { rawValue }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Search.Request.ListQuery.Language {
    public var description: String { rawValue }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Search.Request.ListQuery {
    public indirect enum Namespace: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Search.Request.ListQuery {
    public indirect enum Path: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Search.Request.ListQuery {
    public enum Recursive: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Search.Request.ListQuery {
    public enum IsPublic: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Search.Request.ListQuery {
    public enum Mode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case exact
        case hybrid
        case vector
        case keyword
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Search.Request.ListQuery {
    public enum Language: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case yara
        case js
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stats: Stats.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.CloudforceOneStatsResponse
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Stats: HTTP.Interface {}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Stats.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/rules/stats"
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Approvals: Approvals.Interface, Sendable {
        public protocol Interface {
            func replace(
                accountId: String,
                id: String,
                _ query: CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Approvals.Request.ReplaceQuery,
                _ request: CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Approvals.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.CloudforceOneEditApprovalResponse
            func resubmit(
                accountId: String,
                id: String,
                _ query: CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Approvals.Request.ResubmitQuery,
                _ request: CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Approvals.Request.Resubmit
            ) async throws(Cloudflare.Failure) -> Cloudflare.CloudforceOneResubmitApprovalResponse
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Approvals: HTTP.Interface {}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Approvals.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/rules/structured/approvals"
        \.id
        HTTP.Query.form(CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Approvals.Request.ReplaceQuery.self)
        HTTP.Body.json(CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Approvals.Request.Replace.self)
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Approvals.Resubmit: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/rules/structured/approvals"
        \.id
        "resubmit"
        HTTP.Query.form(CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Approvals.Request.ResubmitQuery.self)
        HTTP.Body.json(CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Approvals.Request.Resubmit.self)
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Approvals {
    public enum Request {}
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Approvals.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        @Absent(CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Approvals.Request.ReplaceQuery.Module.eml)
        public let module: CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Approvals.Request.ReplaceQuery.Module

        public init() {
            self.module = .eml
        }

        private init(module: CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Approvals.Request.ReplaceQuery.Module) {
            self.module = module
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Approvals.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var condition: Cloudflare.CloudforceOneEmailRuleConditionGroup
        public var name: String
        public var description: String?
        public var enabled: Bool?
        public var meta: [Cloudflare.CloudforceOneMetaInputEntry]?
        public var status: CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Approvals.Request.Replace.Status?
        public var strings: [Cloudflare.Strings]?

        public init(
            condition: Cloudflare.CloudforceOneEmailRuleConditionGroup,
            name: String,
            description: String? = nil,
            enabled: Bool? = nil,
            meta: [Cloudflare.CloudforceOneMetaInputEntry]? = nil,
            status: CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Approvals.Request.Replace.Status? = nil,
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

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Approvals.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ResubmitQuery: Hashable, Sendable, Form.Coded {
        @Absent(CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Approvals.Request.ResubmitQuery.Module.eml)
        public let module: CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Approvals.Request.ResubmitQuery.Module

        public init() {
            self.module = .eml
        }

        private init(module: CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Approvals.Request.ResubmitQuery.Module) {
            self.module = module
        }
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Approvals.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Resubmit: Hashable, Sendable, JSON.Coded {
        public var condition: Cloudflare.CloudforceOneEmailRuleConditionGroup
        public var name: String
        public var description: String?
        public var enabled: Bool?
        public var meta: [Cloudflare.CloudforceOneMetaInputEntry]?
        public var status: CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Approvals.Request.Resubmit.Status?
        public var strings: [Cloudflare.Strings]?

        public init(
            condition: Cloudflare.CloudforceOneEmailRuleConditionGroup,
            name: String,
            description: String? = nil,
            enabled: Bool? = nil,
            meta: [Cloudflare.CloudforceOneMetaInputEntry]? = nil,
            status: CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Approvals.Request.Resubmit.Status? = nil,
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

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Approvals.Request.ReplaceQuery.Module {
    public var description: String { rawValue }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Approvals.Request.ReplaceQuery {
    public enum Module: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case eml
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Approvals.Request.Replace.Status {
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

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Approvals.Request.Replace {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case silent
        case blocking
        case other(String)
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Approvals.Request.ResubmitQuery.Module {
    public var description: String { rawValue }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Approvals.Request.ResubmitQuery {
    public enum Module: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case eml
    }
}

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Approvals.Request.Resubmit.Status {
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

extension CloudflareContracts47.Accounts.CloudforceOne.Rules.Structured.Approvals.Request.Resubmit {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case silent
        case blocking
        case other(String)
    }
}
