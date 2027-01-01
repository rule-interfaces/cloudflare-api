public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_3
public import Cloudflare_Types_6
public import Cloudflare_Types_8
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension CloudflareContracts43.Organizations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Accounts: Accounts.Interface, Sendable {
        public protocol Interface {
            func list(
                organizationId: String,
                _ query: CloudflareContracts43.Organizations.Accounts.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts43.Organizations.Accounts.Reply.List
        }
    }
}

extension CloudflareContracts43.Organizations.Accounts: HTTP.Interface {}

extension CloudflareContracts43.Organizations.Accounts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/organizations"
        \.organizationId
        "accounts"
        HTTP.Query.form(CloudflareContracts43.Organizations.Accounts.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts43.Organizations.Accounts.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts43.Organizations.Accounts.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts43.Organizations.Accounts {
    public enum Request {}
}

extension CloudflareContracts43.Organizations.Accounts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var accountPubname: String?
        @Named("account_pubname.startsWith")
        public var accountPubnameStartsWith: String?
        @Named("account_pubname.endsWith")
        public var accountPubnameEndsWith: String?
        @Named("account_pubname.contains")
        public var accountPubnameContains: String?
        public var name: String?
        @Named("name.startsWith")
        public var nameStartsWith: String?
        @Named("name.endsWith")
        public var nameEndsWith: String?
        @Named("name.contains")
        public var nameContains: String?
        public var status: CloudflareContracts43.Organizations.Accounts.Request.ListQuery.Status?
        public var orderBy: String?
        public var direction: CloudflareContracts43.Organizations.Accounts.Request.ListQuery.Direction?
        public var includeTags: Bool?
        public var includeTotal: Bool?
        public var includeDescendants: Bool?
        public var pageToken: String?
        public var pageSize: Int64?

        public init(
            accountPubname: String? = nil,
            accountPubnameStartsWith: String? = nil,
            accountPubnameEndsWith: String? = nil,
            accountPubnameContains: String? = nil,
            name: String? = nil,
            nameStartsWith: String? = nil,
            nameEndsWith: String? = nil,
            nameContains: String? = nil,
            status: CloudflareContracts43.Organizations.Accounts.Request.ListQuery.Status? = nil,
            orderBy: String? = nil,
            direction: CloudflareContracts43.Organizations.Accounts.Request.ListQuery.Direction? = nil,
            includeTags: Bool? = nil,
            includeTotal: Bool? = nil,
            includeDescendants: Bool? = nil,
            pageToken: String? = nil,
            pageSize: Int64? = nil
        ) {
            self.accountPubname = accountPubname
            self.accountPubnameStartsWith = accountPubnameStartsWith
            self.accountPubnameEndsWith = accountPubnameEndsWith
            self.accountPubnameContains = accountPubnameContains
            self.name = name
            self.nameStartsWith = nameStartsWith
            self.nameEndsWith = nameEndsWith
            self.nameContains = nameContains
            self.status = status
            self.orderBy = orderBy
            self.direction = direction
            self.includeTags = includeTags
            self.includeTotal = includeTotal
            self.includeDescendants = includeDescendants
            self.pageToken = pageToken
            self.pageSize = pageSize
        }
    }
}

extension CloudflareContracts43.Organizations.Accounts {
    public enum Reply {}
}

extension CloudflareContracts43.Organizations.Accounts.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [JSON]
        public var messages: [Cloudflare.OrganizationsV4Message]
        public let success: CloudflareContracts43.Organizations.Accounts.Reply.List.Success
        public var result: [CloudflareContracts43.Organizations.Accounts.Reply.List.Result]
        public var resultInfo: Cloudflare.OrganizationsAccountListResultInfo

        public init(
            errors: [JSON],
            messages: [Cloudflare.OrganizationsV4Message],
            result: [CloudflareContracts43.Organizations.Accounts.Reply.List.Result],
            resultInfo: Cloudflare.OrganizationsAccountListResultInfo
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [JSON],
            messages: [Cloudflare.OrganizationsV4Message],
            success: CloudflareContracts43.Organizations.Accounts.Reply.List.Success,
            result: [CloudflareContracts43.Organizations.Accounts.Reply.List.Result],
            resultInfo: Cloudflare.OrganizationsAccountListResultInfo
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts43.Organizations.Accounts.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension CloudflareContracts43.Organizations.Accounts.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts43.Organizations.Accounts.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case deleted
    }
}

extension CloudflareContracts43.Organizations.Accounts.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts43.Organizations.Accounts.Reply.List.Success {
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

extension CloudflareContracts43.Organizations.Accounts.Reply.List.Result {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["id", "type", "settings", "created_on"]) { return .organizationsAccount(try Cloudflare.OrganizationsAccount.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["account_tag", "account_type", "created_on", "settings"]) {
                    return .organizationsLegacyAccount(try Cloudflare.OrganizationsLegacyAccount.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .organizationsAccount(let value): try Cloudflare.OrganizationsAccount.coder.json(value)
                case .organizationsLegacyAccount(let value): try Cloudflare.OrganizationsLegacyAccount.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts43.Organizations.Accounts.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts43.Organizations.Accounts.Reply.List {
    public enum Result: Hashable, Sendable, JSON.Coded {
        indirect case organizationsAccount(Cloudflare.OrganizationsAccount)
        indirect case organizationsLegacyAccount(Cloudflare.OrganizationsLegacyAccount)
        case other(JSON)
    }
}

extension CloudflareContracts43.Organizations.Billable {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Usage: Usage.Interface, Sendable {
        public protocol Interface {
            func list(
                organizationId: String,
                _ query: CloudflareContracts43.Organizations.Billable.Usage.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.BillableUsageApiV2UsageResponse
        }
    }
}

extension CloudflareContracts43.Organizations.Billable.Usage: HTTP.Interface {}

extension CloudflareContracts43.Organizations.Billable.Usage.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/organizations"
        \.organizationId
        "billable/usage"
        HTTP.Query.form(CloudflareContracts43.Organizations.Billable.Usage.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.BillableUsageApiV2UsageResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.BillableUsageApiV2UsageResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts43.Organizations.Billable.Usage {
    public enum Request {}
}

extension CloudflareContracts43.Organizations.Billable.Usage.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var from: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var to: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?

        public init(from: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil, to: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil) {
            self.from = from
            self.to = to
        }
    }
}

extension CloudflareContracts43.Organizations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Billable: Billable.Interface, Sendable {
        public protocol Interface {
            var usage: CloudflareContracts43.Organizations.Billable.Usage { get }
        }
    }
}

extension CloudflareContracts43.Organizations.Billable: HTTP.Interface {}

extension CloudflareContracts43.Organizations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Invites: Invites.Interface, Sendable {
        public protocol Interface {
            func replace(
                organizationId: String,
                memberCode: String,
                _ request: CloudflareContracts43.Organizations.Invites.Request.Replace
            ) async throws(Cloudflare.Failure) -> CloudflareContracts43.Organizations.Invites.Reply.Replace
        }
    }
}

extension CloudflareContracts43.Organizations.Invites: HTTP.Interface {}

extension CloudflareContracts43.Organizations.Invites.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/organizations"
        \.organizationId
        "invites"
        \.memberCode
        HTTP.Body.json(CloudflareContracts43.Organizations.Invites.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts43.Organizations.Invites.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts43.Organizations.Invites.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts43.Organizations.Invites {
    public enum Request {}
}

extension CloudflareContracts43.Organizations.Invites.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var status: CloudflareContracts43.Organizations.Invites.Request.Replace.Status

        public init(status: CloudflareContracts43.Organizations.Invites.Request.Replace.Status) {
            self.status = status
        }
    }
}

extension CloudflareContracts43.Organizations.Invites {
    public enum Reply {}
}

extension CloudflareContracts43.Organizations.Invites.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [JSON]
        public var messages: [Cloudflare.OrganizationsV4Message]
        public let success: CloudflareContracts43.Organizations.Invites.Reply.Replace.Success
        public var result: Cloudflare.OrganizationsOrganizationInviteMember

        public init(errors: [JSON], messages: [Cloudflare.OrganizationsV4Message], result: Cloudflare.OrganizationsOrganizationInviteMember) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [JSON],
            messages: [Cloudflare.OrganizationsV4Message],
            success: CloudflareContracts43.Organizations.Invites.Reply.Replace.Success,
            result: Cloudflare.OrganizationsOrganizationInviteMember
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts43.Organizations.Invites.Request.Replace.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "accept": .accept
            case "reject": .reject
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accept: "accept"
        case .reject: "reject"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts43.Organizations.Invites.Request.Replace {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accept
        case reject
        case other(String)
    }
}

extension CloudflareContracts43.Organizations.Invites.Reply.Replace.Success {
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

extension CloudflareContracts43.Organizations.Invites.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
