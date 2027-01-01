public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_3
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

extension CloudflareContracts43 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Organizations: Organizations.Interface, Sendable {
        public protocol Interface {
            var accounts: CloudflareContracts43.Organizations.Accounts { get }
            var billable: CloudflareContracts43.Organizations.Billable { get }
            var invites: CloudflareContracts43.Organizations.Invites { get }
            var logs: CloudflareContracts43.Organizations.Logs { get }
            var members: CloudflareContracts43.Organizations.Members { get }
            var policies: CloudflareContracts43.Organizations.Policies { get }
            var profile: CloudflareContracts43.Organizations.Profile { get }
            var shares: CloudflareContracts43.Organizations.Shares { get }
            func list(_ query: CloudflareContracts43.Organizations.Request.ListQuery) async throws(Cloudflare.Failure) -> CloudflareContracts43.Organizations.Reply.List
            func create(_ request: CloudflareContracts43.Organizations.Request.Create) async throws(Cloudflare.Failure) -> CloudflareContracts43.Organizations.Reply.Create
            func get(organizationId: String) async throws(Cloudflare.Failure) -> CloudflareContracts43.Organizations.Reply.Get
            func replace(organizationId: String, _ request: CloudflareContracts43.Organizations.Request.Replace) async throws(Cloudflare.Failure) -> CloudflareContracts43.Organizations.Reply.Replace
            func delete(organizationId: String) async throws(Cloudflare.Failure) -> CloudflareContracts43.Organizations.Reply.Delete
            func membersBatchCreate(
                organizationId: String,
                _ request: CloudflareContracts43.Organizations.Request.MembersBatchCreate
            ) async throws(Cloudflare.Failure) -> CloudflareContracts43.Organizations.Reply.MembersBatchCreate
        }
    }
}

extension CloudflareContracts43.Organizations: HTTP.Interface {}

extension CloudflareContracts43.Organizations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/organizations"
        HTTP.Query.form(CloudflareContracts43.Organizations.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts43.Organizations.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts43.Organizations.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts43.Organizations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/organizations"
        HTTP.Body.json(CloudflareContracts43.Organizations.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts43.Organizations.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts43.Organizations.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts43.Organizations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/organizations"
        \.organizationId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts43.Organizations.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts43.Organizations.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts43.Organizations.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/organizations"
        \.organizationId
        HTTP.Body.json(CloudflareContracts43.Organizations.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts43.Organizations.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts43.Organizations.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts43.Organizations.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/organizations"
        \.organizationId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts43.Organizations.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts43.Organizations.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts43.Organizations.MembersBatchCreate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/organizations"
        \.organizationId
        "members:batchCreate"
        HTTP.Body.json(CloudflareContracts43.Organizations.Request.MembersBatchCreate.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts43.Organizations.Reply.MembersBatchCreate.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts43.Organizations.Reply.MembersBatchCreate.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts43.Organizations {
    public enum Request {}
}

extension CloudflareContracts43.Organizations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var id: [String]?
        public var name: String?
        @Named("name.startsWith")
        public var nameStartsWith: String?
        @Named("name.endsWith")
        public var nameEndsWith: String?
        @Named("name.contains")
        public var nameContains: String?
        @Named("containing.account")
        public var containingAccount: String?
        @Named("containing.user")
        public var containingUser: String?
        @Named("containing.organization")
        public var containingOrganization: String?
        @Named("parent.id")
        public var parentId: String?
        @Named("member.email")
        public var memberEmail: String?
        public var orderBy: String?
        public var direction: CloudflareContracts43.Organizations.Request.ListQuery.Direction?
        public var pageToken: String?
        public var pageSize: Int64?

        public init(
            id: [String]? = nil,
            name: String? = nil,
            nameStartsWith: String? = nil,
            nameEndsWith: String? = nil,
            nameContains: String? = nil,
            containingAccount: String? = nil,
            containingUser: String? = nil,
            containingOrganization: String? = nil,
            parentId: String? = nil,
            memberEmail: String? = nil,
            orderBy: String? = nil,
            direction: CloudflareContracts43.Organizations.Request.ListQuery.Direction? = nil,
            pageToken: String? = nil,
            pageSize: Int64? = nil
        ) {
            self.id = id
            self.name = name
            self.nameStartsWith = nameStartsWith
            self.nameEndsWith = nameEndsWith
            self.nameContains = nameContains
            self.containingAccount = containingAccount
            self.containingUser = containingUser
            self.containingOrganization = containingOrganization
            self.parentId = parentId
            self.memberEmail = memberEmail
            self.orderBy = orderBy
            self.direction = direction
            self.pageToken = pageToken
            self.pageSize = pageSize
        }
    }
}

extension CloudflareContracts43.Organizations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var parent: CloudflareContracts43.Organizations.Request.Create.Parent?
        public var profile: Cloudflare.OrganizationsCreateOrganizationProfileRequest?

        public init(name: String, parent: CloudflareContracts43.Organizations.Request.Create.Parent? = nil, profile: Cloudflare.OrganizationsCreateOrganizationProfileRequest? = nil) {
            self.name = name
            self.parent = parent
            self.profile = profile
        }
    }
}

extension CloudflareContracts43.Organizations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var parentId: String?

        public init(name: String? = nil, parentId: String? = nil) {
            self.name = name
            self.parentId = parentId
        }
    }
}

extension CloudflareContracts43.Organizations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MembersBatchCreate: Hashable, Sendable, JSON.Coded {
        public var members: [Cloudflare.OrganizationsCreateSingleMember]?

        public init(members: [Cloudflare.OrganizationsCreateSingleMember]? = nil) {
            self.members = members
        }
    }
}

extension CloudflareContracts43.Organizations {
    public enum Reply {}
}

extension CloudflareContracts43.Organizations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [JSON]
        public var messages: [Cloudflare.OrganizationsV4Message]
        public let success: CloudflareContracts43.Organizations.Reply.List.Success
        public var result: [Cloudflare.OrganizationsOrganization]
        public var resultInfo: Cloudflare.OrganizationsPageTokenResultInfo

        public init(errors: [JSON], messages: [Cloudflare.OrganizationsV4Message], result: [Cloudflare.OrganizationsOrganization], resultInfo: Cloudflare.OrganizationsPageTokenResultInfo) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [JSON],
            messages: [Cloudflare.OrganizationsV4Message],
            success: CloudflareContracts43.Organizations.Reply.List.Success,
            result: [Cloudflare.OrganizationsOrganization],
            resultInfo: Cloudflare.OrganizationsPageTokenResultInfo
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts43.Organizations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [JSON]
        public var messages: [Cloudflare.OrganizationsV4Message]
        public let success: CloudflareContracts43.Organizations.Reply.Create.Success
        public var result: Cloudflare.OrganizationsOrganization

        public init(errors: [JSON], messages: [Cloudflare.OrganizationsV4Message], result: Cloudflare.OrganizationsOrganization) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [JSON], messages: [Cloudflare.OrganizationsV4Message], success: CloudflareContracts43.Organizations.Reply.Create.Success, result: Cloudflare.OrganizationsOrganization) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts43.Organizations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [JSON]
        public var messages: [Cloudflare.OrganizationsV4Message]
        public let success: CloudflareContracts43.Organizations.Reply.Get.Success
        public var result: Cloudflare.OrganizationsOrganization

        public init(errors: [JSON], messages: [Cloudflare.OrganizationsV4Message], result: Cloudflare.OrganizationsOrganization) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [JSON], messages: [Cloudflare.OrganizationsV4Message], success: CloudflareContracts43.Organizations.Reply.Get.Success, result: Cloudflare.OrganizationsOrganization) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts43.Organizations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [JSON]
        public var messages: [Cloudflare.OrganizationsV4Message]
        public let success: CloudflareContracts43.Organizations.Reply.Replace.Success
        public var result: Cloudflare.OrganizationsOrganization

        public init(errors: [JSON], messages: [Cloudflare.OrganizationsV4Message], result: Cloudflare.OrganizationsOrganization) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [JSON], messages: [Cloudflare.OrganizationsV4Message], success: CloudflareContracts43.Organizations.Reply.Replace.Success, result: Cloudflare.OrganizationsOrganization) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts43.Organizations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errors: [JSON]
        public var messages: [Cloudflare.OrganizationsV4Message]
        public let success: CloudflareContracts43.Organizations.Reply.Delete.Success
        public var result: Cloudflare.OrganizationsDeleteOrganizationResult

        public init(errors: [JSON], messages: [Cloudflare.OrganizationsV4Message], result: Cloudflare.OrganizationsDeleteOrganizationResult) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [JSON],
            messages: [Cloudflare.OrganizationsV4Message],
            success: CloudflareContracts43.Organizations.Reply.Delete.Success,
            result: Cloudflare.OrganizationsDeleteOrganizationResult
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts43.Organizations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MembersBatchCreate: Hashable, Sendable, JSON.Coded {
        public var errors: [JSON]
        public var messages: [Cloudflare.OrganizationsV4Message]
        public let success: CloudflareContracts43.Organizations.Reply.MembersBatchCreate.Success
        public var result: [Cloudflare.OrganizationsMember]

        public init(errors: [JSON], messages: [Cloudflare.OrganizationsV4Message], result: [Cloudflare.OrganizationsMember]) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [JSON],
            messages: [Cloudflare.OrganizationsV4Message],
            success: CloudflareContracts43.Organizations.Reply.MembersBatchCreate.Success,
            result: [Cloudflare.OrganizationsMember]
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts43.Organizations.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts43.Organizations.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts43.Organizations.Reply.List.Success {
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

extension CloudflareContracts43.Organizations.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts43.Organizations.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parent: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension CloudflareContracts43.Organizations.Reply.Create.Success {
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

extension CloudflareContracts43.Organizations.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts43.Organizations.Reply.Get.Success {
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

extension CloudflareContracts43.Organizations.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts43.Organizations.Reply.Replace.Success {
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

extension CloudflareContracts43.Organizations.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts43.Organizations.Reply.Delete.Success {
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

extension CloudflareContracts43.Organizations.Reply.Delete {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts43.Organizations.Reply.MembersBatchCreate.Success {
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

extension CloudflareContracts43.Organizations.Reply.MembersBatchCreate {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
