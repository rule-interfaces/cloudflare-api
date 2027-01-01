public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_9
public import Coder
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

extension CloudflareContracts1.Accounts.Access.CustomPages {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Validate: Validate.Interface, Sendable {
        public protocol Interface {
            func create(accountId: String, _ request: CloudflareContracts1.Accounts.Access.CustomPages.Validate.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.AccessValidateResponse
        }
    }
}

extension CloudflareContracts1.Accounts.Access.CustomPages.Validate: HTTP.Interface {}

extension CloudflareContracts1.Accounts.Access.CustomPages.Validate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "access/custom_pages/validate"
        HTTP.Body.json(CloudflareContracts1.Accounts.Access.CustomPages.Validate.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessValidateResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessValidateResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.CustomPages.Validate {
    public enum Request {}
}

extension CloudflareContracts1.Accounts.Access.CustomPages.Validate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var template: String
        public var type: CloudflareContracts1.Accounts.Access.CustomPages.Validate.Request.Create.TypeValue
        public var version: Int64?

        public init(template: String, type: CloudflareContracts1.Accounts.Access.CustomPages.Validate.Request.Create.TypeValue, version: Int64? = nil) {
            self.template = template
            self.type = type
            self.version = version
        }
    }
}

extension CloudflareContracts1.Accounts.Access.CustomPages.Validate.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "identity_denied": .identityDenied
            case "forbidden": .forbidden
            case "login": .login
            case "interstitial": .interstitial
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .identityDenied: "identity_denied"
        case .forbidden: "forbidden"
        case .login: "login"
        case .interstitial: "interstitial"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts1.Accounts.Access.CustomPages.Validate.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case identityDenied
        case forbidden
        case login
        case interstitial
        case other(String)
    }
}

extension CloudflareContracts1.Accounts.Access {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CustomPages: CustomPages.Interface, Sendable {
        public protocol Interface {
            var validate: CloudflareContracts1.Accounts.Access.CustomPages.Validate { get }
            func list(accountId: String, _ query: CloudflareContracts1.Accounts.Access.CustomPages.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.AccessResponseCollection10
            func create(accountId: String, _ request: CloudflareContracts1.Accounts.Access.CustomPages.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponseWithoutHtml
            func get(accountId: String, customPageId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse12
            func replace(
                accountId: String,
                customPageId: String,
                _ request: CloudflareContracts1.Accounts.Access.CustomPages.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponseWithoutHtml
            func delete(accountId: String, customPageId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessIdResponse3
        }
    }
}

extension CloudflareContracts1.Accounts.Access.CustomPages: HTTP.Interface {}

extension CloudflareContracts1.Accounts.Access.CustomPages.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "access/custom_pages"
        HTTP.Query.form(CloudflareContracts1.Accounts.Access.CustomPages.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessResponseCollection10.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessResponseCollection10.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.CustomPages.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "access/custom_pages"
        HTTP.Body.json(CloudflareContracts1.Accounts.Access.CustomPages.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleResponseWithoutHtml.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleResponseWithoutHtml.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.CustomPages.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "access/custom_pages"
        \.customPageId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleResponse12.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleResponse12.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.CustomPages.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "access/custom_pages"
        \.customPageId
        HTTP.Body.json(CloudflareContracts1.Accounts.Access.CustomPages.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleResponseWithoutHtml.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleResponseWithoutHtml.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.CustomPages.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "access/custom_pages"
        \.customPageId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessIdResponse3.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessIdResponse3.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.CustomPages {
    public enum Request {}
}

extension CloudflareContracts1.Accounts.Access.CustomPages.Request {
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

extension CloudflareContracts1.Accounts.Access.CustomPages.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var customHtml: String
        public var name: String
        public var type: CloudflareContracts1.Accounts.Access.CustomPages.Request.Create.TypeValue
        public var appCount: Int64?
        public var contractVersion: Int64?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var uid: String?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            customHtml: String,
            name: String,
            type: CloudflareContracts1.Accounts.Access.CustomPages.Request.Create.TypeValue,
            appCount: Int64? = nil,
            contractVersion: Int64? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            uid: String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.customHtml = customHtml
            self.name = name
            self.type = type
            self.appCount = appCount
            self.contractVersion = contractVersion
            self.createdAt = createdAt
            self.uid = uid
            self.updatedAt = updatedAt
        }
    }
}

extension CloudflareContracts1.Accounts.Access.CustomPages.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var customHtml: String
        public var name: String
        public var type: CloudflareContracts1.Accounts.Access.CustomPages.Request.Replace.TypeValue
        public var appCount: Int64?
        public var contractVersion: Int64?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var uid: String?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            customHtml: String,
            name: String,
            type: CloudflareContracts1.Accounts.Access.CustomPages.Request.Replace.TypeValue,
            appCount: Int64? = nil,
            contractVersion: Int64? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            uid: String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.customHtml = customHtml
            self.name = name
            self.type = type
            self.appCount = appCount
            self.contractVersion = contractVersion
            self.createdAt = createdAt
            self.uid = uid
            self.updatedAt = updatedAt
        }
    }
}

extension CloudflareContracts1.Accounts.Access.CustomPages.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "identity_denied": .identityDenied
            case "forbidden": .forbidden
            case "login": .login
            case "interstitial": .interstitial
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .identityDenied: "identity_denied"
        case .forbidden: "forbidden"
        case .login: "login"
        case .interstitial: "interstitial"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts1.Accounts.Access.CustomPages.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case identityDenied
        case forbidden
        case login
        case interstitial
        case other(String)
    }
}

extension CloudflareContracts1.Accounts.Access.CustomPages.Request.Replace.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "identity_denied": .identityDenied
            case "forbidden": .forbidden
            case "login": .login
            case "interstitial": .interstitial
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .identityDenied: "identity_denied"
        case .forbidden: "forbidden"
        case .login: "login"
        case .interstitial: "interstitial"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts1.Accounts.Access.CustomPages.Request.Replace {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case identityDenied
        case forbidden
        case login
        case interstitial
        case other(String)
    }
}
