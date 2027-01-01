public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_3
public import Coder
import Coder_Macros
public import Domain
public import Form
import Form_Domain
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_Domain
public import JSON_Macros

extension CloudflareContracts43.Tenants {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Accounts: Accounts.Interface, Sendable {
        public protocol Interface {
            func list(tenantId: String, _ query: CloudflareContracts43.Tenants.Accounts.Request.ListQuery) async throws(Cloudflare.Failure) -> CloudflareContracts43.Tenants.Accounts.Reply.List
        }
    }
}

extension CloudflareContracts43.Tenants.Accounts: HTTP.Interface {}

extension CloudflareContracts43.Tenants.Accounts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/tenants"
        \.tenantId
        "accounts"
        HTTP.Query.form(CloudflareContracts43.Tenants.Accounts.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts43.Tenants.Accounts.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts43.Tenants.Accounts.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts43.Tenants.Accounts {
    public enum Request {}
}

extension CloudflareContracts43.Tenants.Accounts.Request {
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
        public var status: CloudflareContracts43.Tenants.Accounts.Request.ListQuery.Status?
        public var orderBy: String?
        public var direction: CloudflareContracts43.Tenants.Accounts.Request.ListQuery.Direction?
        public var includeTotal: Bool?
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
            status: CloudflareContracts43.Tenants.Accounts.Request.ListQuery.Status? = nil,
            orderBy: String? = nil,
            direction: CloudflareContracts43.Tenants.Accounts.Request.ListQuery.Direction? = nil,
            includeTotal: Bool? = nil,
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
            self.includeTotal = includeTotal
            self.pageToken = pageToken
            self.pageSize = pageSize
        }
    }
}

extension CloudflareContracts43.Tenants.Accounts {
    public enum Reply {}
}

extension CloudflareContracts43.Tenants.Accounts.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [JSON]
        public var messages: [Cloudflare.OrganizationsV4Message]
        public let success: CloudflareContracts43.Tenants.Accounts.Reply.List.Success
        public var result: [Cloudflare.OrganizationsLegacyAccount]
        public var resultInfo: Cloudflare.OrganizationsAccountListResultInfo

        public init(errors: [JSON], messages: [Cloudflare.OrganizationsV4Message], result: [Cloudflare.OrganizationsLegacyAccount], resultInfo: Cloudflare.OrganizationsAccountListResultInfo) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [JSON],
            messages: [Cloudflare.OrganizationsV4Message],
            success: CloudflareContracts43.Tenants.Accounts.Reply.List.Success,
            result: [Cloudflare.OrganizationsLegacyAccount],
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

extension CloudflareContracts43.Tenants.Accounts.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension CloudflareContracts43.Tenants.Accounts.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts43.Tenants.Accounts.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case deleted
    }
}

extension CloudflareContracts43.Tenants.Accounts.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts43.Tenants.Accounts.Reply.List.Success {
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

extension CloudflareContracts43.Tenants.Accounts.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts43.Tenants {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CustomNs: CustomNs.Interface, Sendable {
        public protocol Interface {
            func list(tenantId: String) async throws(Cloudflare.Failure) -> Cloudflare.DnsCustomNameserversTcnsResponseCollection
            func create(tenantId: String, _ request: CloudflareContracts43.Tenants.CustomNs.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.DnsCustomNameserversTcnsResponseSingle
            func delete(tenantId: String, customNsId: Coder::Coder.Text<Domain::Domain>) async throws(Cloudflare.Failure) -> Cloudflare.DnsCustomNameserversEmptyResponse3
        }
    }
}

extension CloudflareContracts43.Tenants.CustomNs: HTTP.Interface {}

extension CloudflareContracts43.Tenants.CustomNs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/tenants"
        \.tenantId
        "custom_ns"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DnsCustomNameserversTcnsResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DnsCustomNameserversTcnsResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts43.Tenants.CustomNs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/tenants"
        \.tenantId
        "custom_ns"
        HTTP.Body.json(CloudflareContracts43.Tenants.CustomNs.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DnsCustomNameserversTcnsResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DnsCustomNameserversTcnsResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts43.Tenants.CustomNs.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/tenants"
        \.tenantId
        "custom_ns"
        HTTP.Segment.form(Coder::Coder.Text<Domain::Domain>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DnsCustomNameserversEmptyResponse3.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DnsCustomNameserversEmptyResponse3.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts43.Tenants.CustomNs {
    public enum Request {}
}

extension CloudflareContracts43.Tenants.CustomNs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var nsName: Coder::Coder.Text<Domain::Domain>
        public var nsSet: Int64?

        public init(nsName: Coder::Coder.Text<Domain::Domain>, nsSet: Int64? = nil) {
            self.nsName = nsName
            self.nsSet = nsSet
        }
    }
}

extension CloudflareContracts43 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tenants: Tenants.Interface, Sendable {
        public protocol Interface {
            var accounts: CloudflareContracts43.Tenants.Accounts { get }
            var customNs: CloudflareContracts43.Tenants.CustomNs { get }
        }
    }
}

extension CloudflareContracts43.Tenants: HTTP.Interface {}
