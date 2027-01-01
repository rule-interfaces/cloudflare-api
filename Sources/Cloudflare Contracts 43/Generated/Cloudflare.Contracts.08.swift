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

extension CloudflareContracts43.Organizations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Logs: Logs.Interface, Sendable {
        public protocol Interface {
            var audit: CloudflareContracts43.Organizations.Logs.Audit { get }
        }
    }
}

extension CloudflareContracts43.Organizations.Logs: HTTP.Interface {}

extension CloudflareContracts43.Organizations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Members: Members.Interface, Sendable {
        public protocol Interface {
            func list(
                organizationId: String,
                _ query: CloudflareContracts43.Organizations.Members.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts43.Organizations.Members.Reply.List
            func create(
                organizationId: String,
                _ request: CloudflareContracts43.Organizations.Members.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts43.Organizations.Members.Reply.Create
            func get(organizationId: String, memberId: String) async throws(Cloudflare.Failure) -> CloudflareContracts43.Organizations.Members.Reply.Get
            func replace(
                organizationId: String,
                memberId: String,
                _ request: CloudflareContracts43.Organizations.Members.Request.Replace
            ) async throws(Cloudflare.Failure) -> CloudflareContracts43.Organizations.Members.Reply.Replace
            func delete(organizationId: String, memberId: String) async throws(Cloudflare.Failure) -> CloudflareContracts43.Organizations.Members.Reply.Delete
        }
    }
}

extension CloudflareContracts43.Organizations.Members: HTTP.Interface {}

extension CloudflareContracts43.Organizations.Members.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/organizations"
        \.organizationId
        "members"
        HTTP.Query.form(CloudflareContracts43.Organizations.Members.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts43.Organizations.Members.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts43.Organizations.Members.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts43.Organizations.Members.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/organizations"
        \.organizationId
        "members"
        HTTP.Body.json(CloudflareContracts43.Organizations.Members.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts43.Organizations.Members.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts43.Organizations.Members.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts43.Organizations.Members.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/organizations"
        \.organizationId
        "members"
        \.memberId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts43.Organizations.Members.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts43.Organizations.Members.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts43.Organizations.Members.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/organizations"
        \.organizationId
        "members"
        \.memberId
        HTTP.Body.json(CloudflareContracts43.Organizations.Members.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts43.Organizations.Members.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts43.Organizations.Members.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts43.Organizations.Members.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/organizations"
        \.organizationId
        "members"
        \.memberId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts43.Organizations.Members.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts43.Organizations.Members.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts43.Organizations.Members {
    public enum Request {}
}

extension CloudflareContracts43.Organizations.Members.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var status: [CloudflareContracts43.Organizations.Members.Request.ListQuery.Status]?
        @Named("user.email")
        public var userEmail: String?
        @Named("user.email.contains")
        public var userEmailContains: String?
        @Named("user.email.startsWith")
        public var userEmailStartsWith: String?
        @Named("user.email.endsWith")
        public var userEmailEndsWith: String?
        public var pageToken: String?
        public var pageSize: Int64?

        public init(
            status: [CloudflareContracts43.Organizations.Members.Request.ListQuery.Status]? = nil,
            userEmail: String? = nil,
            userEmailContains: String? = nil,
            userEmailStartsWith: String? = nil,
            userEmailEndsWith: String? = nil,
            pageToken: String? = nil,
            pageSize: Int64? = nil
        ) {
            self.status = status
            self.userEmail = userEmail
            self.userEmailContains = userEmailContains
            self.userEmailStartsWith = userEmailStartsWith
            self.userEmailEndsWith = userEmailEndsWith
            self.pageToken = pageToken
            self.pageSize = pageSize
        }
    }
}

extension CloudflareContracts43.Organizations.Members.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var member: Cloudflare.OrganizationsCreateSingleMember

        public init(member: Cloudflare.OrganizationsCreateSingleMember) {
            self.member = member
        }
    }
}

extension CloudflareContracts43.Organizations.Members.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var policies: [Cloudflare.OrganizationsMemberPolicy]

        public init(policies: [Cloudflare.OrganizationsMemberPolicy]) {
            self.policies = policies
        }
    }
}

extension CloudflareContracts43.Organizations.Members {
    public enum Reply {}
}

extension CloudflareContracts43.Organizations.Members.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [JSON]
        public var messages: [Cloudflare.OrganizationsV4Message]
        public let success: CloudflareContracts43.Organizations.Members.Reply.List.Success
        public var result: [Cloudflare.OrganizationsMember]
        public var resultInfo: Cloudflare.OrganizationsPageTokenResultInfo

        public init(errors: [JSON], messages: [Cloudflare.OrganizationsV4Message], result: [Cloudflare.OrganizationsMember], resultInfo: Cloudflare.OrganizationsPageTokenResultInfo) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [JSON],
            messages: [Cloudflare.OrganizationsV4Message],
            success: CloudflareContracts43.Organizations.Members.Reply.List.Success,
            result: [Cloudflare.OrganizationsMember],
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

extension CloudflareContracts43.Organizations.Members.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [JSON]
        public var messages: [Cloudflare.OrganizationsV4Message]
        public let success: CloudflareContracts43.Organizations.Members.Reply.Create.Success
        public var result: Cloudflare.OrganizationsMember

        public init(errors: [JSON], messages: [Cloudflare.OrganizationsV4Message], result: Cloudflare.OrganizationsMember) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [JSON], messages: [Cloudflare.OrganizationsV4Message], success: CloudflareContracts43.Organizations.Members.Reply.Create.Success, result: Cloudflare.OrganizationsMember) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts43.Organizations.Members.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [JSON]
        public var messages: [Cloudflare.OrganizationsV4Message]
        public let success: CloudflareContracts43.Organizations.Members.Reply.Get.Success
        public var result: Cloudflare.OrganizationsMember

        public init(errors: [JSON], messages: [Cloudflare.OrganizationsV4Message], result: Cloudflare.OrganizationsMember) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [JSON], messages: [Cloudflare.OrganizationsV4Message], success: CloudflareContracts43.Organizations.Members.Reply.Get.Success, result: Cloudflare.OrganizationsMember) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts43.Organizations.Members.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [JSON]
        public var messages: [Cloudflare.OrganizationsV4Message]
        public let success: CloudflareContracts43.Organizations.Members.Reply.Replace.Success
        public var result: Cloudflare.OrganizationsMember

        public init(errors: [JSON], messages: [Cloudflare.OrganizationsV4Message], result: Cloudflare.OrganizationsMember) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [JSON],
            messages: [Cloudflare.OrganizationsV4Message],
            success: CloudflareContracts43.Organizations.Members.Reply.Replace.Success,
            result: Cloudflare.OrganizationsMember
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts43.Organizations.Members.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errors: [JSON]
        public var messages: [Cloudflare.OrganizationsV4Message]
        public let success: CloudflareContracts43.Organizations.Members.Reply.Delete.Success
        public var result: Cloudflare.OrganizationsDeleteOrganizationMemberResult

        public init(errors: [JSON], messages: [Cloudflare.OrganizationsV4Message], result: Cloudflare.OrganizationsDeleteOrganizationMemberResult) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [JSON],
            messages: [Cloudflare.OrganizationsV4Message],
            success: CloudflareContracts43.Organizations.Members.Reply.Delete.Success,
            result: Cloudflare.OrganizationsDeleteOrganizationMemberResult
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts43.Organizations.Members.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension CloudflareContracts43.Organizations.Members.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case pending
        case rejected
        case canceled
    }
}

extension CloudflareContracts43.Organizations.Members.Reply.List.Success {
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

extension CloudflareContracts43.Organizations.Members.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts43.Organizations.Members.Reply.Create.Success {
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

extension CloudflareContracts43.Organizations.Members.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts43.Organizations.Members.Reply.Get.Success {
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

extension CloudflareContracts43.Organizations.Members.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts43.Organizations.Members.Reply.Replace.Success {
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

extension CloudflareContracts43.Organizations.Members.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts43.Organizations.Members.Reply.Delete.Success {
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

extension CloudflareContracts43.Organizations.Members.Reply.Delete {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
