public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_7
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

extension CloudflareContracts24.Accounts.Pages.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Domains: Domains.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                projectName: String,
                _ query: CloudflareContracts24.Accounts.Pages.Projects.Domains.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts24.Accounts.Pages.Projects.Domains.Reply.List
            func create(
                accountId: String,
                projectName: String,
                _ request: CloudflareContracts24.Accounts.Pages.Projects.Domains.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts24.Accounts.Pages.Projects.Domains.Reply.Create
            func get(accountId: String, projectName: String, domainName: String) async throws(Cloudflare.Failure) -> CloudflareContracts24.Accounts.Pages.Projects.Domains.Reply.Get
            func update(accountId: String, projectName: String, domainName: String) async throws(Cloudflare.Failure) -> CloudflareContracts24.Accounts.Pages.Projects.Domains.Reply.Update
            func delete(accountId: String, projectName: String, domainName: String) async throws(Cloudflare.Failure) -> CloudflareContracts24.Accounts.Pages.Projects.Domains.Reply.Delete
        }
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Domains: HTTP.Interface {}

extension CloudflareContracts24.Accounts.Pages.Projects.Domains.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "pages/projects"
        \.projectName
        "domains"
        HTTP.Query.form(CloudflareContracts24.Accounts.Pages.Projects.Domains.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts24.Accounts.Pages.Projects.Domains.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts24.Accounts.Pages.Projects.Domains.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Domains.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "pages/projects"
        \.projectName
        "domains"
        HTTP.Body.json(CloudflareContracts24.Accounts.Pages.Projects.Domains.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts24.Accounts.Pages.Projects.Domains.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts24.Accounts.Pages.Projects.Domains.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Domains.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "pages/projects"
        \.projectName
        "domains"
        \.domainName
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts24.Accounts.Pages.Projects.Domains.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts24.Accounts.Pages.Projects.Domains.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Domains.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "pages/projects"
        \.projectName
        "domains"
        \.domainName
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts24.Accounts.Pages.Projects.Domains.Reply.Update.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts24.Accounts.Pages.Projects.Domains.Reply.Update.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Domains.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "pages/projects"
        \.projectName
        "domains"
        \.domainName
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts24.Accounts.Pages.Projects.Domains.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts24.Accounts.Pages.Projects.Domains.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Domains {
    public enum Request {}
}

extension CloudflareContracts24.Accounts.Pages.Projects.Domains.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?

        public init(page: Int64? = nil, perPage: Int64? = nil) {
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Domains.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Domains {
    public enum Reply {}
}

extension CloudflareContracts24.Accounts.Pages.Projects.Domains.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts24.Accounts.Pages.Projects.Domains.Reply.List.Success
        public var result: [Cloudflare.PagesDomain]
        public var resultInfo: Cloudflare.ResultInfo?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.PagesDomain], resultInfo: Cloudflare.ResultInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts24.Accounts.Pages.Projects.Domains.Reply.List.Success,
            result: [Cloudflare.PagesDomain],
            resultInfo: Cloudflare.ResultInfo?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Domains.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts24.Accounts.Pages.Projects.Domains.Reply.Create.Success
        public var result: Cloudflare.PagesDomain

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.PagesDomain) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts24.Accounts.Pages.Projects.Domains.Reply.Create.Success,
            result: Cloudflare.PagesDomain
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Domains.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts24.Accounts.Pages.Projects.Domains.Reply.Get.Success
        public var result: Cloudflare.PagesDomain

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.PagesDomain) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: CloudflareContracts24.Accounts.Pages.Projects.Domains.Reply.Get.Success, result: Cloudflare.PagesDomain) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Domains.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts24.Accounts.Pages.Projects.Domains.Reply.Update.Success
        public var result: Cloudflare.PagesDomain

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.PagesDomain) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts24.Accounts.Pages.Projects.Domains.Reply.Update.Success,
            result: Cloudflare.PagesDomain
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Domains.Reply {
    @Coded(keys: .snake)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts24.Accounts.Pages.Projects.Domains.Reply.Delete.Success
        public var result: JSON?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: JSON? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: CloudflareContracts24.Accounts.Pages.Projects.Domains.Reply.Delete.Success, result: JSON?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Domains.Reply.List.Success {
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

extension CloudflareContracts24.Accounts.Pages.Projects.Domains.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Domains.Reply.Create.Success {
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

extension CloudflareContracts24.Accounts.Pages.Projects.Domains.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Domains.Reply.Get.Success {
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

extension CloudflareContracts24.Accounts.Pages.Projects.Domains.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Domains.Reply.Update.Success {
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

extension CloudflareContracts24.Accounts.Pages.Projects.Domains.Reply.Update {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Domains.Reply.Delete.Success {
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

extension CloudflareContracts24.Accounts.Pages.Projects.Domains.Reply.Delete {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
