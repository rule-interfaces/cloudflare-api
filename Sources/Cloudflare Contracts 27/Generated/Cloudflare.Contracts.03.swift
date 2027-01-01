public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_3
public import Cloudflare_Types_7
public import Coder
import Coder_Macros
public import Email
import Email_Form
import Email_JSON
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

extension CloudflareContracts27.Accounts.Scim.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ResourceTypes: ResourceTypes.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.IamScimResourceTypeListResponse
            func get(accountId: String, resourceTypeId: String) async throws(Cloudflare.Failure) -> Cloudflare.IamScimResourceType
        }
    }
}

extension CloudflareContracts27.Accounts.Scim.V2.ResourceTypes: HTTP.Interface {}

extension CloudflareContracts27.Accounts.Scim.V2.ResourceTypes.GetAccountId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "scim/v2/ResourceTypes"
    }
}

extension CloudflareContracts27.Accounts.Scim.V2.ResourceTypes.GetAccountIdResourceTypeId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "scim/v2/ResourceTypes"
        \.resourceTypeId
    }
}

extension CloudflareContracts27.Accounts.Scim.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Schemas: Schemas.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.IamScimSchemaListResponse
            func get(accountId: String, schemaId: String) async throws(Cloudflare.Failure) -> Cloudflare.IamScimSchema
        }
    }
}

extension CloudflareContracts27.Accounts.Scim.V2.Schemas: HTTP.Interface {}

extension CloudflareContracts27.Accounts.Scim.V2.Schemas.GetAccountId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "scim/v2/Schemas"
    }
}

extension CloudflareContracts27.Accounts.Scim.V2.Schemas.GetAccountIdSchemaId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "scim/v2/Schemas"
        \.schemaId
    }
}

extension CloudflareContracts27.Accounts.Scim.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ServiceProviderConfig: ServiceProviderConfig.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.IamScimServiceProviderConfig
        }
    }
}

extension CloudflareContracts27.Accounts.Scim.V2.ServiceProviderConfig: HTTP.Interface {}

extension CloudflareContracts27.Accounts.Scim.V2.ServiceProviderConfig.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "scim/v2/ServiceProviderConfig"
    }
}

extension CloudflareContracts27.Accounts.Scim.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, _ query: CloudflareContracts27.Accounts.Scim.V2.Users.Request.GetAccountIdQuery) async throws(Cloudflare.Failure) -> Cloudflare.IamScimUserListResponse
            func create(accountId: String, _ request: CloudflareContracts27.Accounts.Scim.V2.Users.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.IamScimUser
            func get(accountId: String, userId: String) async throws(Cloudflare.Failure) -> Cloudflare.IamScimUser
            func replace(accountId: String, userId: String, _ request: CloudflareContracts27.Accounts.Scim.V2.Users.Request.Replace) async throws(Cloudflare.Failure) -> Cloudflare.IamScimUser
            func update(accountId: String, userId: String, _ request: CloudflareContracts27.Accounts.Scim.V2.Users.Request.Update) async throws(Cloudflare.Failure) -> Cloudflare.IamScimUser
            func delete(accountId: String, userId: String) async throws(Cloudflare.Failure)
        }
    }
}

extension CloudflareContracts27.Accounts.Scim.V2.Users: HTTP.Interface {}

extension CloudflareContracts27.Accounts.Scim.V2.Users.GetAccountIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "scim/v2/Users"
        HTTP.Query.form(CloudflareContracts27.Accounts.Scim.V2.Users.Request.GetAccountIdQuery.self)
    }
}

extension CloudflareContracts27.Accounts.Scim.V2.Users.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "scim/v2/Users"
        HTTP.Body.json(CloudflareContracts27.Accounts.Scim.V2.Users.Request.Create.self, type: "application", subtype: "scim+json")
    }
}

extension CloudflareContracts27.Accounts.Scim.V2.Users.GetAccountIdUserId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "scim/v2/Users"
        \.userId
    }
}

extension CloudflareContracts27.Accounts.Scim.V2.Users.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "scim/v2/Users"
        \.userId
        HTTP.Body.json(CloudflareContracts27.Accounts.Scim.V2.Users.Request.Replace.self, type: "application", subtype: "scim+json")
    }
}

extension CloudflareContracts27.Accounts.Scim.V2.Users.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "scim/v2/Users"
        \.userId
        HTTP.Body.json(CloudflareContracts27.Accounts.Scim.V2.Users.Request.Update.self, type: "application", subtype: "scim+json")
    }
}

extension CloudflareContracts27.Accounts.Scim.V2.Users.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "scim/v2/Users"
        \.userId
    }
}

extension CloudflareContracts27.Accounts.Scim.V2.Users {
    public enum Request {}
}

extension CloudflareContracts27.Accounts.Scim.V2.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAccountIdQuery: Hashable, Sendable, Form.Coded {
        @Named("startIndex")
        public var startIndex: Int64?
        public var count: Int64?
        public var filter: String?

        public init(startIndex: Int64? = nil, count: Int64? = nil, filter: String? = nil) {
            self.startIndex = startIndex
            self.count = count
            self.filter = filter
        }
    }
}

extension CloudflareContracts27.Accounts.Scim.V2.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var emails: [Cloudflare.IamScimUserEmailObject]
        public var schemas: [String]
        @Named("userName")
        public var userName: Coder::Coder.Text<Email::Email.Address>
        @Named("displayName")
        public var displayName: String?
        @Named("externalId")
        public var externalId: String?
        public var name: Cloudflare.IamScimUserNameObject?

        public init(
            active: Bool,
            emails: [Cloudflare.IamScimUserEmailObject],
            schemas: [String],
            userName: Coder::Coder.Text<Email::Email.Address>,
            displayName: String? = nil,
            externalId: String? = nil,
            name: Cloudflare.IamScimUserNameObject? = nil
        ) {
            self.active = active
            self.emails = emails
            self.schemas = schemas
            self.userName = userName
            self.displayName = displayName
            self.externalId = externalId
            self.name = name
        }
    }
}

extension CloudflareContracts27.Accounts.Scim.V2.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var schemas: [String]
        @Named("userName")
        public var userName: Coder::Coder.Text<Email::Email.Address>
        public var active: Bool?
        @Named("displayName")
        public var displayName: String?
        public var emails: [Cloudflare.IamScimUserEmailObject]?
        @Named("externalId")
        public var externalId: String?
        public var name: Cloudflare.IamScimUserNameObject?

        public init(
            schemas: [String],
            userName: Coder::Coder.Text<Email::Email.Address>,
            active: Bool? = nil,
            displayName: String? = nil,
            emails: [Cloudflare.IamScimUserEmailObject]? = nil,
            externalId: String? = nil,
            name: Cloudflare.IamScimUserNameObject? = nil
        ) {
            self.schemas = schemas
            self.userName = userName
            self.active = active
            self.displayName = displayName
            self.emails = emails
            self.externalId = externalId
            self.name = name
        }
    }
}

extension CloudflareContracts27.Accounts.Scim.V2.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("Operations")
        public var operations: [Cloudflare.IamScimPatchOperation]
        public var schemas: [String]

        public init(operations: [Cloudflare.IamScimPatchOperation], schemas: [String]) {
            self.operations = operations
            self.schemas = schemas
        }
    }
}

extension CloudflareContracts27.Accounts.Scim {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V2: V2.Interface, Sendable {
        public protocol Interface {
            var groups: CloudflareContracts27.Accounts.Scim.V2.Groups { get }
            var resourceTypes: CloudflareContracts27.Accounts.Scim.V2.ResourceTypes { get }
            var schemas: CloudflareContracts27.Accounts.Scim.V2.Schemas { get }
            var serviceProviderConfig: CloudflareContracts27.Accounts.Scim.V2.ServiceProviderConfig { get }
            var users: CloudflareContracts27.Accounts.Scim.V2.Users { get }
        }
    }
}

extension CloudflareContracts27.Accounts.Scim.V2: HTTP.Interface {}

extension CloudflareContracts27.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Scim: Scim.Interface, Sendable {
        public protocol Interface {
            var v2: CloudflareContracts27.Accounts.Scim.V2 { get }
        }
    }
}

extension CloudflareContracts27.Accounts.Scim: HTTP.Interface {}
