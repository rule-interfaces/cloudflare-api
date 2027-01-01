public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_9
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts1.Accounts.Access {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bookmarks: Bookmarks.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessResponseCollection14
            func get(accountId: String, bookmarkId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse14
            func update(accountId: String, bookmarkId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse14
            func replace(accountId: String, bookmarkId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse14
            func delete(accountId: String, bookmarkId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessIdResponse
        }
    }
}

extension CloudflareContracts1.Accounts.Access.Bookmarks: HTTP.Interface {}

extension CloudflareContracts1.Accounts.Access.Bookmarks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "access/bookmarks"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessResponseCollection14.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessResponseCollection14.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.Bookmarks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "access/bookmarks"
        \.bookmarkId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleResponse14.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleResponse14.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.Bookmarks.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "access/bookmarks"
        \.bookmarkId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleResponse14.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleResponse14.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.Bookmarks.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "access/bookmarks"
        \.bookmarkId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleResponse14.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleResponse14.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.Bookmarks.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "access/bookmarks"
        \.bookmarkId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessIdResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessIdResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.Certificates {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessResponseCollectionHostnames
            func replace(
                accountId: String,
                _ request: CloudflareContracts1.Accounts.Access.Certificates.Settings.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.AccessResponseCollectionHostnames
        }
    }
}

extension CloudflareContracts1.Accounts.Access.Certificates.Settings: HTTP.Interface {}

extension CloudflareContracts1.Accounts.Access.Certificates.Settings.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "access/certificates/settings"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessResponseCollectionHostnames.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessResponseCollectionHostnames.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.Certificates.Settings.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "access/certificates/settings"
        HTTP.Body.json(CloudflareContracts1.Accounts.Access.Certificates.Settings.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessResponseCollectionHostnames.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessResponseCollectionHostnames.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.Certificates.Settings {
    public enum Request {}
}

extension CloudflareContracts1.Accounts.Access.Certificates.Settings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var settings: [Cloudflare.AccessSettings]

        public init(settings: [Cloudflare.AccessSettings]) {
            self.settings = settings
        }
    }
}

extension CloudflareContracts1.Accounts.Access {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Certificates: Certificates.Interface, Sendable {
        public protocol Interface {
            var settings: CloudflareContracts1.Accounts.Access.Certificates.Settings { get }
            func list(accountId: String, _ query: CloudflareContracts1.Accounts.Access.Certificates.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.AccessResponseCollection6
            func create(accountId: String, _ request: CloudflareContracts1.Accounts.Access.Certificates.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse7
            func get(accountId: String, certificateId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse7
            func replace(
                accountId: String,
                certificateId: String,
                _ request: CloudflareContracts1.Accounts.Access.Certificates.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse7
            func delete(accountId: String, certificateId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessIdResponse3
        }
    }
}

extension CloudflareContracts1.Accounts.Access.Certificates: HTTP.Interface {}

extension CloudflareContracts1.Accounts.Access.Certificates.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "access/certificates"
        HTTP.Query.form(CloudflareContracts1.Accounts.Access.Certificates.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessResponseCollection6.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessResponseCollection6.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.Certificates.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "access/certificates"
        HTTP.Body.json(CloudflareContracts1.Accounts.Access.Certificates.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleResponse7.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleResponse7.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.Certificates.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/access/certificates/settings")
        "client/v4/accounts"
        \.accountId
        "access/certificates"
        \.certificateId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleResponse7.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleResponse7.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.Certificates.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("client/v4/accounts/{}/access/certificates/settings")
        "client/v4/accounts"
        \.accountId
        "access/certificates"
        \.certificateId
        HTTP.Body.json(CloudflareContracts1.Accounts.Access.Certificates.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleResponse7.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleResponse7.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.Certificates.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "access/certificates"
        \.certificateId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessIdResponse3.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessIdResponse3.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.Certificates {
    public enum Request {}
}

extension CloudflareContracts1.Accounts.Access.Certificates.Request {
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

extension CloudflareContracts1.Accounts.Access.Certificates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var certificate: String
        public var name: String
        public var associatedHostnames: [String]?

        public init(certificate: String, name: String, associatedHostnames: [String]? = nil) {
            self.certificate = certificate
            self.name = name
            self.associatedHostnames = associatedHostnames
        }
    }
}

extension CloudflareContracts1.Accounts.Access.Certificates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var associatedHostnames: [String]
        public var name: String?

        public init(associatedHostnames: [String], name: String? = nil) {
            self.associatedHostnames = associatedHostnames
            self.name = name
        }
    }
}
