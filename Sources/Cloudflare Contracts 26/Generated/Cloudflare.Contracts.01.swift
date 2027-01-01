public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_14
public import Cloudflare_Types_8
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts26.Accounts.RegistrarSandbox {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DomainCheck: DomainCheck.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: CloudflareContracts26.Accounts.RegistrarSandbox.DomainCheck.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.RegistrarSandboxDomainCheckResponse
        }
    }
}

extension CloudflareContracts26.Accounts.RegistrarSandbox.DomainCheck: HTTP.Interface {}

extension CloudflareContracts26.Accounts.RegistrarSandbox.DomainCheck.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "registrar-sandbox/domain-check"
        HTTP.Body.json(CloudflareContracts26.Accounts.RegistrarSandbox.DomainCheck.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RegistrarSandboxDomainCheckResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RegistrarSandboxDomainCheckResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts26.Accounts.RegistrarSandbox.DomainCheck {
    public enum Request {}
}

extension CloudflareContracts26.Accounts.RegistrarSandbox.DomainCheck.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var domains: [String]

        public init(domains: [String]) {
            self.domains = domains
        }
    }
}

extension CloudflareContracts26.Accounts.RegistrarSandbox {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DomainSearch: DomainSearch.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                _ query: CloudflareContracts26.Accounts.RegistrarSandbox.DomainSearch.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.RegistrarSandboxDomainSearchResponse
        }
    }
}

extension CloudflareContracts26.Accounts.RegistrarSandbox.DomainSearch: HTTP.Interface {}

extension CloudflareContracts26.Accounts.RegistrarSandbox.DomainSearch.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "registrar-sandbox/domain-search"
        HTTP.Query.form(CloudflareContracts26.Accounts.RegistrarSandbox.DomainSearch.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RegistrarSandboxDomainSearchResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RegistrarSandboxDomainSearchResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts26.Accounts.RegistrarSandbox.DomainSearch {
    public enum Request {}
}

extension CloudflareContracts26.Accounts.RegistrarSandbox.DomainSearch.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var q: String
        public var extensions: Cloudflare.Joined<String>?
        public var limit: Int64?

        public init(q: String, extensions: Cloudflare.Joined<String>? = nil, limit: Int64? = nil) {
            self.q = q
            self.extensions = extensions
            self.limit = limit
        }
    }
}

extension CloudflareContracts26.Accounts.RegistrarSandbox {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Extensions: Extensions.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts26.Accounts.RegistrarSandbox.Extensions.Request.ListQuery
            ) async throws(Cloudflare.Failure)
                -> HTTP.Reply.Message<CloudflareContracts26.Accounts.RegistrarSandbox.Extensions.Reply.ListHeaders, Cloudflare.RegistrarSandboxExtensionResponseCollection>
            func get(
                accountId: String,
                `extension`: String
            ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts26.Accounts.RegistrarSandbox.Extensions.Reply.GetHeaders, Cloudflare.RegistrarSandboxExtensionResponseSingle>
        }
    }
}

extension CloudflareContracts26.Accounts.RegistrarSandbox.Extensions: HTTP.Interface {}

extension CloudflareContracts26.Accounts.RegistrarSandbox.Extensions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "registrar-sandbox/extensions"
        HTTP.Query.form(CloudflareContracts26.Accounts.RegistrarSandbox.Extensions.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, CloudflareContracts26.Accounts.RegistrarSandbox.Extensions.Reply.ListHeaders>,
                HTTP.Reply.JSON<Cloudflare.RegistrarSandboxExtensionResponseCollection.Codec>
            >,
            Cloudflare.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(CloudflareContracts26.Accounts.RegistrarSandbox.Extensions.Reply.ListHeaders.self),
                HTTP.Reply.JSON(Cloudflare.RegistrarSandboxExtensionResponseCollection.coder)
            ),
            or: Cloudflare.Failure.Refusal(withinSuccess: true)
        )
    }
}

extension CloudflareContracts26.Accounts.RegistrarSandbox.Extensions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "registrar-sandbox/extensions"
        \.`extension`
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, CloudflareContracts26.Accounts.RegistrarSandbox.Extensions.Reply.GetHeaders>,
                HTTP.Reply.JSON<Cloudflare.RegistrarSandboxExtensionResponseSingle.Codec>
            >,
            Cloudflare.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(CloudflareContracts26.Accounts.RegistrarSandbox.Extensions.Reply.GetHeaders.self),
                HTTP.Reply.JSON(Cloudflare.RegistrarSandboxExtensionResponseSingle.coder)
            ),
            or: Cloudflare.Failure.Refusal(withinSuccess: true)
        )
    }
}

extension CloudflareContracts26.Accounts.RegistrarSandbox.Extensions {
    public enum Request {}
}

extension CloudflareContracts26.Accounts.RegistrarSandbox.Extensions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var name: String?
        public var cursor: String?
        public var perPage: Int64?
        public var direction: CloudflareContracts26.Accounts.RegistrarSandbox.Extensions.Request.ListQuery.Direction?
        public var sortBy: CloudflareContracts26.Accounts.RegistrarSandbox.Extensions.Request.ListQuery.SortBy?

        public init(
            name: String? = nil,
            cursor: String? = nil,
            perPage: Int64? = nil,
            direction: CloudflareContracts26.Accounts.RegistrarSandbox.Extensions.Request.ListQuery.Direction? = nil,
            sortBy: CloudflareContracts26.Accounts.RegistrarSandbox.Extensions.Request.ListQuery.SortBy? = nil
        ) {
            self.name = name
            self.cursor = cursor
            self.perPage = perPage
            self.direction = direction
            self.sortBy = sortBy
        }
    }
}

extension CloudflareContracts26.Accounts.RegistrarSandbox.Extensions {
    public enum Reply {}
}

extension CloudflareContracts26.Accounts.RegistrarSandbox.Extensions.Reply {
    public struct ListHeaders: Hashable, HTTP.Header.Record {
        public var eTag: String?

        public init(eTag: String? = nil) {
            self.eTag = eTag
        }
    }
}

extension CloudflareContracts26.Accounts.RegistrarSandbox.Extensions.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var eTag: String?

        public init(eTag: String? = nil) {
            self.eTag = eTag
        }
    }
}

extension CloudflareContracts26.Accounts.RegistrarSandbox.Extensions.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts26.Accounts.RegistrarSandbox.Extensions.Request.ListQuery.SortBy {
    public var description: String { rawValue }
}

extension CloudflareContracts26.Accounts.RegistrarSandbox.Extensions.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts26.Accounts.RegistrarSandbox.Extensions.Request.ListQuery {
    public enum SortBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case name
        case createdAt = "created_at"
        case updatedAt = "updated_at"
    }
}

extension CloudflareContracts26.Accounts.RegistrarSandbox.Extensions.Reply.ListHeaders {
    public static var names: [String] { ["ETag"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(eTag: values.eTag)
    }

    public var values: Values { .init(eTag: eTag) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts26.Accounts.RegistrarSandbox.Extensions.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("ETag")
        public var eTag: String?

        public init(eTag: String? = nil) {
            self.eTag = eTag
        }
    }
}

extension CloudflareContracts26.Accounts.RegistrarSandbox.Extensions.Reply.GetHeaders {
    public static var names: [String] { ["ETag"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(eTag: values.eTag)
    }

    public var values: Values { .init(eTag: eTag) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts26.Accounts.RegistrarSandbox.Extensions.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("ETag")
        public var eTag: String?

        public init(eTag: String? = nil) {
            self.eTag = eTag
        }
    }
}

extension CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Contacts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UpdateCancel: UpdateCancel.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                domainName: String
            ) async throws(Cloudflare.Failure)
                -> HTTP.Reply.Message<
                    CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Contacts.UpdateCancel.Reply.CreateHeaders,
                    Cloudflare.RegistrarSandboxRegistrationContactsUpdateStatusResponseSingle
                >
        }
    }
}

extension CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Contacts.UpdateCancel: HTTP.Interface {}

extension CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Contacts.UpdateCancel.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "registrar-sandbox/registrations"
        \.domainName
        "contacts/update-cancel"
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Contacts.UpdateCancel.Reply.CreateHeaders>,
                HTTP.Reply.JSON<Cloudflare.RegistrarSandboxRegistrationContactsUpdateStatusResponseSingle.Codec>
            >,
            Cloudflare.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Contacts.UpdateCancel.Reply.CreateHeaders.self),
                HTTP.Reply.JSON(Cloudflare.RegistrarSandboxRegistrationContactsUpdateStatusResponseSingle.coder)
            ),
            or: Cloudflare.Failure.Refusal(withinSuccess: true)
        )
    }
}

extension CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Contacts.UpdateCancel {
    public enum Reply {}
}

extension CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Contacts.UpdateCancel.Reply {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}

extension CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Contacts.UpdateCancel.Reply.CreateHeaders {
    public static var names: [String] { ["Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Contacts.UpdateCancel.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}

extension CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Contacts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UpdateStatus: UpdateStatus.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, domainName: String) async throws(Cloudflare.Failure) -> Cloudflare.RegistrarSandboxRegistrationContactsUpdateStatusResponseSingle
        }
    }
}

extension CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Contacts.UpdateStatus: HTTP.Interface {}

extension CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Contacts.UpdateStatus.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "registrar-sandbox/registrations"
        \.domainName
        "contacts/update-status"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RegistrarSandboxRegistrationContactsUpdateStatusResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RegistrarSandboxRegistrationContactsUpdateStatusResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts26.Accounts.RegistrarSandbox.Registrations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Contacts: Contacts.Interface, Sendable {
        public protocol Interface {
            var updateCancel: CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Contacts.UpdateCancel { get }
            var updateStatus: CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Contacts.UpdateStatus { get }
            func get(accountId: String, domainName: String) async throws(Cloudflare.Failure) -> Cloudflare.RegistrarSandboxRegistrationContactsResponseSingle
            func update(
                accountId: String,
                domainName: String,
                _ headers: CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Contacts.Request.UpdateHeaders,
                _ request: CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Contacts.Request.Update
            ) async throws(Cloudflare.Failure)
                -> HTTP.Reply.Message<
                    CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Contacts.Reply.UpdateHeaders,
                    Cloudflare.RegistrarSandboxRegistrationContactsUpdateStatusResponseSingle
                >
        }
    }
}

extension CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Contacts: HTTP.Interface {}

extension CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Contacts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "registrar-sandbox/registrations"
        \.domainName
        "contacts"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RegistrarSandboxRegistrationContactsResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RegistrarSandboxRegistrationContactsResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Contacts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "registrar-sandbox/registrations"
        \.domainName
        "contacts"
        HTTP.Header.record(CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Contacts.Request.UpdateHeaders.self)
        HTTP.Body.json(CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Contacts.Request.Update.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Contacts.Reply.UpdateHeaders>,
                HTTP.Reply.JSON<Cloudflare.RegistrarSandboxRegistrationContactsUpdateStatusResponseSingle.Codec>
            >,
            Cloudflare.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Contacts.Reply.UpdateHeaders.self),
                HTTP.Reply.JSON(Cloudflare.RegistrarSandboxRegistrationContactsUpdateStatusResponseSingle.coder)
            ),
            or: Cloudflare.Failure.Refusal(withinSuccess: true)
        )
    }
}

extension CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Contacts {
    public enum Request {}
}

extension CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Contacts.Request {
    public struct UpdateHeaders: Hashable, HTTP.Header.Record {
        public var prefer: String?

        public init(prefer: String? = nil) {
            self.prefer = prefer
        }
    }
}

extension CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Contacts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var contacts: CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Contacts.Request.Update.Contacts

        public init(contacts: CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Contacts.Request.Update.Contacts) {
            self.contacts = contacts
        }
    }
}

extension CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Contacts {
    public enum Reply {}
}

extension CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Contacts.Reply {
    public struct UpdateHeaders: Hashable, HTTP.Header.Record {
        public var preferenceApplied: String?
        public var location: String?

        public init(preferenceApplied: String? = nil, location: String? = nil) {
            self.preferenceApplied = preferenceApplied
            self.location = location
        }
    }
}

extension CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Contacts.Request.UpdateHeaders {
    public static var names: [String] { ["Prefer"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(prefer: values.prefer)
    }

    public var values: Values { .init(prefer: prefer) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Contacts.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Prefer")
        public var prefer: String?

        public init(prefer: String? = nil) {
            self.prefer = prefer
        }
    }
}

extension CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Contacts.Request.Update.Contacts {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .registrarSandboxRegistrationContactPatch(try Cloudflare.RegistrarSandboxRegistrationContactPatch.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .registrarSandboxRegistrationContactsByRolePatch(try Cloudflare.RegistrarSandboxRegistrationContactsByRolePatch.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .registrarSandboxRegistrationContactPatch(let value): try Cloudflare.RegistrarSandboxRegistrationContactPatch.coder.json(value)
                case .registrarSandboxRegistrationContactsByRolePatch(let value): try Cloudflare.RegistrarSandboxRegistrationContactsByRolePatch.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Contacts.Request.Update {
    public enum Contacts: Hashable, Sendable, JSON.Coded {
        indirect case registrarSandboxRegistrationContactPatch(Cloudflare.RegistrarSandboxRegistrationContactPatch)
        indirect case registrarSandboxRegistrationContactsByRolePatch(Cloudflare.RegistrarSandboxRegistrationContactsByRolePatch)
        case other(JSON)
    }
}

extension CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Contacts.Reply.UpdateHeaders {
    public static var names: [String] { ["Preference-Applied", "Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(preferenceApplied: values.preferenceApplied, location: values.location)
    }

    public var values: Values { .init(preferenceApplied: preferenceApplied, location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Contacts.Reply.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Preference-Applied")
        public var preferenceApplied: String?
        @Named("Location")
        public var location: String?

        public init(preferenceApplied: String? = nil, location: String? = nil) {
            self.preferenceApplied = preferenceApplied
            self.location = location
        }
    }
}

extension CloudflareContracts26.Accounts.RegistrarSandbox.Registrations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RegistrationStatus: RegistrationStatus.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, domainName: String) async throws(Cloudflare.Failure) -> Cloudflare.RegistrarSandboxWorkflowStatusResponseSingle
        }
    }
}

extension CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.RegistrationStatus: HTTP.Interface {}

extension CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.RegistrationStatus.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "registrar-sandbox/registrations"
        \.domainName
        "registration-status"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RegistrarSandboxWorkflowStatusResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RegistrarSandboxWorkflowStatusResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts26.Accounts.RegistrarSandbox.Registrations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UpdateStatus: UpdateStatus.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, domainName: String) async throws(Cloudflare.Failure) -> Cloudflare.RegistrarSandboxWorkflowStatusResponseSingle
        }
    }
}

extension CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.UpdateStatus: HTTP.Interface {}

extension CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.UpdateStatus.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "registrar-sandbox/registrations"
        \.domainName
        "update-status"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RegistrarSandboxWorkflowStatusResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RegistrarSandboxWorkflowStatusResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}
