public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_13
public import Cloudflare_Types_2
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

extension CloudflareContracts17.Accounts.Cws {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DomainAcls: DomainAcls.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, _ query: CloudflareContracts17.Accounts.Cws.DomainAcls.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.CwsPageResponseDomainACL
            func create(accountId: String, _ request: CloudflareContracts17.Accounts.Cws.DomainAcls.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseDomainACL
            func get(accountId: String, domainAclId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseDomainACL
            func replace(
                accountId: String,
                domainAclId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts17.Accounts.Cws.DomainAcls.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseDomainACL
            func delete(accountId: String, domainAclId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseDeletedResult
        }
    }
}

extension CloudflareContracts17.Accounts.Cws.DomainAcls: HTTP.Interface {}

extension CloudflareContracts17.Accounts.Cws.DomainAcls.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cws/domain-acls"
        HTTP.Query.form(CloudflareContracts17.Accounts.Cws.DomainAcls.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CwsPageResponseDomainACL.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CwsPageResponseDomainACL.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.Cws.DomainAcls.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cws/domain-acls"
        HTTP.Body.json(CloudflareContracts17.Accounts.Cws.DomainAcls.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CwsResponseDomainACL.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CwsResponseDomainACL.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.Cws.DomainAcls.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cws/domain-acls"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CwsResponseDomainACL.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CwsResponseDomainACL.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.Cws.DomainAcls.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "cws/domain-acls"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(CloudflareContracts17.Accounts.Cws.DomainAcls.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CwsResponseDomainACL.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CwsResponseDomainACL.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.Cws.DomainAcls.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "cws/domain-acls"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CwsResponseDeletedResult.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CwsResponseDeletedResult.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.Cws.DomainAcls {
    public enum Request {}
}

extension CloudflareContracts17.Accounts.Cws.DomainAcls.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?
        public var perPage: Int64?
        public var order: CloudflareContracts17.Accounts.Cws.DomainAcls.Request.ListQuery.Order?
        public var direction: CloudflareContracts17.Accounts.Cws.DomainAcls.Request.ListQuery.Direction?
        public var name: String?
        public var deploymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            cursor: String? = nil,
            perPage: Int64? = nil,
            order: CloudflareContracts17.Accounts.Cws.DomainAcls.Request.ListQuery.Order? = nil,
            direction: CloudflareContracts17.Accounts.Cws.DomainAcls.Request.ListQuery.Direction? = nil,
            name: String? = nil,
            deploymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.cursor = cursor
            self.perPage = perPage
            self.order = order
            self.direction = direction
            self.name = name
            self.deploymentId = deploymentId
        }
    }
}

extension CloudflareContracts17.Accounts.Cws.DomainAcls.Request {
    @Coded(keys: .snake)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var defaultAction: CloudflareContracts17.Accounts.Cws.DomainAcls.Request.Create.DefaultAction
        public var name: String
        public var entries: [Cloudflare.CwsDomainACLEntry]?

        public init(defaultAction: CloudflareContracts17.Accounts.Cws.DomainAcls.Request.Create.DefaultAction, name: String, entries: [Cloudflare.CwsDomainACLEntry]? = nil) {
            self.defaultAction = defaultAction
            self.name = name
            self.entries = entries
        }
    }
}

extension CloudflareContracts17.Accounts.Cws.DomainAcls.Request {
    @Coded(keys: .snake)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var defaultAction: CloudflareContracts17.Accounts.Cws.DomainAcls.Request.Replace.DefaultAction
        public var name: String
        public var entries: [Cloudflare.CwsDomainACLEntry]?

        public init(defaultAction: CloudflareContracts17.Accounts.Cws.DomainAcls.Request.Replace.DefaultAction, name: String, entries: [Cloudflare.CwsDomainACLEntry]? = nil) {
            self.defaultAction = defaultAction
            self.name = name
            self.entries = entries
        }
    }
}

extension CloudflareContracts17.Accounts.Cws.DomainAcls.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension CloudflareContracts17.Accounts.Cws.DomainAcls.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts17.Accounts.Cws.DomainAcls.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case name
        case createdAt = "created_at"
        case updatedAt = "updated_at"
    }
}

extension CloudflareContracts17.Accounts.Cws.DomainAcls.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts17.Accounts.Cws.DomainAcls.Request.Create.DefaultAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALLOW": .allow
            case "BLOCK": .block
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "ALLOW"
        case .block: "BLOCK"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts17.Accounts.Cws.DomainAcls.Request.Create {
    public enum DefaultAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case block
        case other(String)
    }
}

extension CloudflareContracts17.Accounts.Cws.DomainAcls.Request.Replace.DefaultAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALLOW": .allow
            case "BLOCK": .block
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "ALLOW"
        case .block: "BLOCK"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts17.Accounts.Cws.DomainAcls.Request.Replace {
    public enum DefaultAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case block
        case other(String)
    }
}

extension CloudflareContracts17.Accounts.Cws {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Policies: Policies.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, _ query: CloudflareContracts17.Accounts.Cws.Policies.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.CwsPageResponsePolicy
            func create(accountId: String, _ request: CloudflareContracts17.Accounts.Cws.Policies.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.CwsResponsePolicy
            func get(accountId: String, policyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.CwsResponsePolicy
            func replace(
                accountId: String,
                policyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts17.Accounts.Cws.Policies.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.CwsResponsePolicy
            func delete(accountId: String, policyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseDeletedResult
        }
    }
}

extension CloudflareContracts17.Accounts.Cws.Policies: HTTP.Interface {}

extension CloudflareContracts17.Accounts.Cws.Policies.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cws/policies"
        HTTP.Query.form(CloudflareContracts17.Accounts.Cws.Policies.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CwsPageResponsePolicy.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CwsPageResponsePolicy.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.Cws.Policies.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cws/policies"
        HTTP.Body.json(CloudflareContracts17.Accounts.Cws.Policies.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CwsResponsePolicy.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CwsResponsePolicy.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.Cws.Policies.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cws/policies"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CwsResponsePolicy.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CwsResponsePolicy.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.Cws.Policies.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "cws/policies"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(CloudflareContracts17.Accounts.Cws.Policies.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CwsResponsePolicy.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CwsResponsePolicy.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.Cws.Policies.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "cws/policies"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CwsResponseDeletedResult.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CwsResponseDeletedResult.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.Cws.Policies {
    public enum Request {}
}

extension CloudflareContracts17.Accounts.Cws.Policies.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?
        public var perPage: Int64?
        public var order: CloudflareContracts17.Accounts.Cws.Policies.Request.ListQuery.Order?
        public var direction: CloudflareContracts17.Accounts.Cws.Policies.Request.ListQuery.Direction?
        public var name: String?
        public var policySetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var packagePath: String?

        public init(
            cursor: String? = nil,
            perPage: Int64? = nil,
            order: CloudflareContracts17.Accounts.Cws.Policies.Request.ListQuery.Order? = nil,
            direction: CloudflareContracts17.Accounts.Cws.Policies.Request.ListQuery.Direction? = nil,
            name: String? = nil,
            policySetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            packagePath: String? = nil
        ) {
            self.cursor = cursor
            self.perPage = perPage
            self.order = order
            self.direction = direction
            self.name = name
            self.policySetId = policySetId
            self.packagePath = packagePath
        }
    }
}

extension CloudflareContracts17.Accounts.Cws.Policies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var entrypoint: String
        public var filter: String
        public var name: String
        public var regoSource: String
        public var description: String?
        public var tags: [String: String]?

        public init(entrypoint: String, filter: String, name: String, regoSource: String, description: String? = nil, tags: [String: String]? = nil) {
            self.entrypoint = entrypoint
            self.filter = filter
            self.name = name
            self.regoSource = regoSource
            self.description = description
            self.tags = tags
        }
    }
}

extension CloudflareContracts17.Accounts.Cws.Policies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var entrypoint: String
        public var filter: String
        public var name: String
        public var regoSource: String
        public var description: String?
        public var tags: [String: String]?

        public init(entrypoint: String, filter: String, name: String, regoSource: String, description: String? = nil, tags: [String: String]? = nil) {
            self.entrypoint = entrypoint
            self.filter = filter
            self.name = name
            self.regoSource = regoSource
            self.description = description
            self.tags = tags
        }
    }
}

extension CloudflareContracts17.Accounts.Cws.Policies.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension CloudflareContracts17.Accounts.Cws.Policies.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts17.Accounts.Cws.Policies.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case name
        case createdAt = "created_at"
        case updatedAt = "updated_at"
    }
}

extension CloudflareContracts17.Accounts.Cws.Policies.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}
