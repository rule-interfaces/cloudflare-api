public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_4648
public import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension CloudflareContracts26.Accounts.RegistrarSandbox {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Registrations: Registrations.Interface, Sendable {
        public protocol Interface {
            var contacts: CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Contacts { get }
            var registrationStatus: CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.RegistrationStatus { get }
            var updateStatus: CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.UpdateStatus { get }
            func list(
                accountId: String,
                _ query: CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.RegistrarSandboxRegistrationResponseCollection
            func create(
                accountId: String,
                _ headers: CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Request.CreateHeaders,
                _ request: CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Request.Create
            ) async throws(Cloudflare.Failure)
                -> HTTP.Reply.Message<CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Reply.CreateHeaders, Cloudflare.RegistrarSandboxWorkflowStatusResponseSingle>
            func get(accountId: String, domainName: String) async throws(Cloudflare.Failure) -> Cloudflare.RegistrarSandboxRegistrationResponseSingle
            func update(
                accountId: String,
                domainName: String,
                _ headers: CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Request.UpdateHeaders,
                _ request: CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Request.Update
            ) async throws(Cloudflare.Failure)
                -> HTTP.Reply.Message<CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Reply.UpdateHeaders, Cloudflare.RegistrarSandboxWorkflowStatusResponseSingle>
        }
    }
}

extension CloudflareContracts26.Accounts.RegistrarSandbox.Registrations: HTTP.Interface {}

extension CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "registrar-sandbox/registrations"
        HTTP.Query.form(CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RegistrarSandboxRegistrationResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RegistrarSandboxRegistrationResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "registrar-sandbox/registrations"
        HTTP.Header.record(CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Request.CreateHeaders.self)
        HTTP.Body.json(CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Reply.CreateHeaders>,
                HTTP.Reply.JSON<Cloudflare.RegistrarSandboxWorkflowStatusResponseSingle.Codec>
            >,
            Cloudflare.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Reply.CreateHeaders.self),
                HTTP.Reply.JSON(Cloudflare.RegistrarSandboxWorkflowStatusResponseSingle.coder)
            ),
            or: Cloudflare.Failure.Refusal(withinSuccess: true)
        )
    }
}

extension CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "registrar-sandbox/registrations"
        \.domainName
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RegistrarSandboxRegistrationResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RegistrarSandboxRegistrationResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "registrar-sandbox/registrations"
        \.domainName
        HTTP.Header.record(CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Request.UpdateHeaders.self)
        HTTP.Body.json(CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Request.Update.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Reply.UpdateHeaders>,
                HTTP.Reply.JSON<Cloudflare.RegistrarSandboxWorkflowStatusResponseSingle.Codec>
            >,
            Cloudflare.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Reply.UpdateHeaders.self),
                HTTP.Reply.JSON(Cloudflare.RegistrarSandboxWorkflowStatusResponseSingle.coder)
            ),
            or: Cloudflare.Failure.Refusal(withinSuccess: true)
        )
    }
}

extension CloudflareContracts26.Accounts.RegistrarSandbox.Registrations {
    public enum Request {}
}

extension CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?
        public var perPage: Int64?
        public var direction: CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Request.ListQuery.Direction?
        public var sortBy: CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Request.ListQuery.SortBy?

        public init(
            cursor: String? = nil,
            perPage: Int64? = nil,
            direction: CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Request.ListQuery.Direction? = nil,
            sortBy: CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Request.ListQuery.SortBy? = nil
        ) {
            self.cursor = cursor
            self.perPage = perPage
            self.direction = direction
            self.sortBy = sortBy
        }
    }
}

extension CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Request {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var prefer: String?

        public init(prefer: String? = nil) {
            self.prefer = prefer
        }
    }
}

extension CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var domainName: String
        public var acknowledgements: JSON?
        public var autoRenew: Bool?
        public var contactExtensions: JSON?
        public var contacts: CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Request.Create.Contacts?
        public var privacyMode: CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Request.Create.PrivacyMode?
        public var years: Int64?

        @inline(never)
        public init(
            domainName: String,
            acknowledgements: JSON? = nil,
            autoRenew: Bool? = nil,
            contactExtensions: JSON? = nil,
            contacts: CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Request.Create.Contacts? = nil,
            privacyMode: CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Request.Create.PrivacyMode? = nil,
            years: Int64? = nil
        ) {
            self.domainName = domainName
            self.acknowledgements = acknowledgements
            self.autoRenew = autoRenew
            self.contactExtensions = contactExtensions
            self.contacts = contacts
            self.privacyMode = privacyMode
            self.years = years
        }
    }
}

extension CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Request {
    public struct UpdateHeaders: Hashable, HTTP.Header.Record {
        public var prefer: String?

        public init(prefer: String? = nil) {
            self.prefer = prefer
        }
    }
}

extension CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var autoRenew: Bool?

        public init(autoRenew: Bool? = nil) {
            self.autoRenew = autoRenew
        }
    }
}

extension CloudflareContracts26.Accounts.RegistrarSandbox.Registrations {
    public enum Reply {}
}

extension CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Reply {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var preferenceApplied: String?
        public var location: String?

        public init(preferenceApplied: String? = nil, location: String? = nil) {
            self.preferenceApplied = preferenceApplied
            self.location = location
        }
    }
}

extension CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Reply {
    public struct UpdateHeaders: Hashable, HTTP.Header.Record {
        public var preferenceApplied: String?
        public var location: String?

        public init(preferenceApplied: String? = nil, location: String? = nil) {
            self.preferenceApplied = preferenceApplied
            self.location = location
        }
    }
}

extension CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Request.ListQuery.SortBy {
    public var description: String { rawValue }
}

extension CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Request.ListQuery {
    public enum SortBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case registryCreatedAt = "registry_created_at"
        case registryExpiresAt = "registry_expires_at"
        case name
    }
}

extension CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Request.CreateHeaders {
    public static var names: [String] { ["Prefer"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(prefer: values.prefer)
    }

    public var values: Values { .init(prefer: prefer) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Prefer")
        public var prefer: String?

        public init(prefer: String? = nil) {
            self.prefer = prefer
        }
    }
}

extension CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Request.Create.PrivacyMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "off": .off
            case "redaction": .redaction
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .off: "off"
        case .redaction: "redaction"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Contacts: Hashable, Sendable, JSON.Coded {
        public var administrator: Cloudflare.RegistrarSandboxRegistrationContact?
        public var billing: Cloudflare.RegistrarSandboxRegistrationContact?
        public var registrant: Cloudflare.RegistrarSandboxRegistrationContact?
        public var technical: Cloudflare.RegistrarSandboxRegistrationContact?

        @inline(never)
        public init(
            administrator: Cloudflare.RegistrarSandboxRegistrationContact? = nil,
            billing: Cloudflare.RegistrarSandboxRegistrationContact? = nil,
            registrant: Cloudflare.RegistrarSandboxRegistrationContact? = nil,
            technical: Cloudflare.RegistrarSandboxRegistrationContact? = nil
        ) {
            self.administrator = administrator
            self.billing = billing
            self.registrant = registrant
            self.technical = technical
        }
    }
}

extension CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Request.Create {
    public enum PrivacyMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case redaction
        case other(String)
    }
}

extension CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Reply.CreateHeaders {
    public static var names: [String] { ["Preference-Applied", "Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(preferenceApplied: values.preferenceApplied, location: values.location)
    }

    public var values: Values { .init(preferenceApplied: preferenceApplied, location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Reply.CreateHeaders {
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

extension CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Request.UpdateHeaders {
    public static var names: [String] { ["Prefer"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(prefer: values.prefer)
    }

    public var values: Values { .init(prefer: prefer) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Prefer")
        public var prefer: String?

        public init(prefer: String? = nil) {
            self.prefer = prefer
        }
    }
}

extension CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Reply.UpdateHeaders {
    public static var names: [String] { ["Preference-Applied", "Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(preferenceApplied: values.preferenceApplied, location: values.location)
    }

    public var values: Values { .init(preferenceApplied: preferenceApplied, location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts26.Accounts.RegistrarSandbox.Registrations.Reply.UpdateHeaders {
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

extension CloudflareContracts26.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RegistrarSandbox: RegistrarSandbox.Interface, Sendable {
        public protocol Interface {
            var domainCheck: CloudflareContracts26.Accounts.RegistrarSandbox.DomainCheck { get }
            var domainSearch: CloudflareContracts26.Accounts.RegistrarSandbox.DomainSearch { get }
            var extensions: CloudflareContracts26.Accounts.RegistrarSandbox.Extensions { get }
            var registrations: CloudflareContracts26.Accounts.RegistrarSandbox.Registrations { get }
        }
    }
}

extension CloudflareContracts26.Accounts.RegistrarSandbox: HTTP.Interface {}

extension CloudflareContracts26.Accounts.Registrar {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DomainCheck: DomainCheck.Interface, Sendable {
        public protocol Interface {
            func create(accountId: String, _ request: CloudflareContracts26.Accounts.Registrar.DomainCheck.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.RegistrarDomainCheckResponse
        }
    }
}

extension CloudflareContracts26.Accounts.Registrar.DomainCheck: HTTP.Interface {}

extension CloudflareContracts26.Accounts.Registrar.DomainCheck.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "registrar/domain-check"
        HTTP.Body.json(CloudflareContracts26.Accounts.Registrar.DomainCheck.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RegistrarDomainCheckResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RegistrarDomainCheckResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts26.Accounts.Registrar.DomainCheck {
    public enum Request {}
}

extension CloudflareContracts26.Accounts.Registrar.DomainCheck.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var domains: [String]

        public init(domains: [String]) {
            self.domains = domains
        }
    }
}

extension CloudflareContracts26.Accounts.Registrar {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DomainSearch: DomainSearch.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, _ query: CloudflareContracts26.Accounts.Registrar.DomainSearch.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.RegistrarDomainSearchResponse
        }
    }
}

extension CloudflareContracts26.Accounts.Registrar.DomainSearch: HTTP.Interface {}

extension CloudflareContracts26.Accounts.Registrar.DomainSearch.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "registrar/domain-search"
        HTTP.Query.form(CloudflareContracts26.Accounts.Registrar.DomainSearch.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RegistrarDomainSearchResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RegistrarDomainSearchResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts26.Accounts.Registrar.DomainSearch {
    public enum Request {}
}

extension CloudflareContracts26.Accounts.Registrar.DomainSearch.Request {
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

extension CloudflareContracts26.Accounts.Registrar {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DomainTransferCheck: DomainTransferCheck.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: CloudflareContracts26.Accounts.Registrar.DomainTransferCheck.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.RegistrarDomainTransferCheckResponse
        }
    }
}

extension CloudflareContracts26.Accounts.Registrar.DomainTransferCheck: HTTP.Interface {}

extension CloudflareContracts26.Accounts.Registrar.DomainTransferCheck.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "registrar/domain-transfer-check"
        HTTP.Body.json(CloudflareContracts26.Accounts.Registrar.DomainTransferCheck.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RegistrarDomainTransferCheckResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RegistrarDomainTransferCheckResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts26.Accounts.Registrar.DomainTransferCheck {
    public enum Request {}
}

extension CloudflareContracts26.Accounts.Registrar.DomainTransferCheck.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var domains: [CloudflareContracts26.Accounts.Registrar.DomainTransferCheck.Request.Create.Domains]

        public init(domains: [CloudflareContracts26.Accounts.Registrar.DomainTransferCheck.Request.Create.Domains]) {
            self.domains = domains
        }
    }
}

extension CloudflareContracts26.Accounts.Registrar.DomainTransferCheck.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Domains: Hashable, Sendable, JSON.Coded {
        public var domainName: String
        public var authCode: IETF.RFC.`4648`.Base64.Bytes?

        public init(domainName: String, authCode: IETF.RFC.`4648`.Base64.Bytes? = nil) {
            self.domainName = domainName
            self.authCode = authCode
        }
    }
}

extension CloudflareContracts26.Accounts.Registrar {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Extensions: Extensions.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts26.Accounts.Registrar.Extensions.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts26.Accounts.Registrar.Extensions.Reply.ListHeaders, Cloudflare.RegistrarExtensionResponseCollection>
            func get(
                accountId: String,
                `extension`: String
            ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts26.Accounts.Registrar.Extensions.Reply.GetHeaders, Cloudflare.RegistrarExtensionResponseSingle>
        }
    }
}

extension CloudflareContracts26.Accounts.Registrar.Extensions: HTTP.Interface {}

extension CloudflareContracts26.Accounts.Registrar.Extensions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "registrar/extensions"
        HTTP.Query.form(CloudflareContracts26.Accounts.Registrar.Extensions.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, CloudflareContracts26.Accounts.Registrar.Extensions.Reply.ListHeaders>,
                HTTP.Reply.JSON<Cloudflare.RegistrarExtensionResponseCollection.Codec>
            >,
            Cloudflare.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(CloudflareContracts26.Accounts.Registrar.Extensions.Reply.ListHeaders.self), HTTP.Reply.JSON(Cloudflare.RegistrarExtensionResponseCollection.coder)),
            or: Cloudflare.Failure.Refusal(withinSuccess: true)
        )
    }
}

extension CloudflareContracts26.Accounts.Registrar.Extensions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "registrar/extensions"
        \.`extension`
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, CloudflareContracts26.Accounts.Registrar.Extensions.Reply.GetHeaders>,
                HTTP.Reply.JSON<Cloudflare.RegistrarExtensionResponseSingle.Codec>
            >,
            Cloudflare.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(CloudflareContracts26.Accounts.Registrar.Extensions.Reply.GetHeaders.self), HTTP.Reply.JSON(Cloudflare.RegistrarExtensionResponseSingle.coder)),
            or: Cloudflare.Failure.Refusal(withinSuccess: true)
        )
    }
}

extension CloudflareContracts26.Accounts.Registrar.Extensions {
    public enum Request {}
}

extension CloudflareContracts26.Accounts.Registrar.Extensions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var name: String?
        public var cursor: String?
        public var perPage: Int64?
        public var direction: CloudflareContracts26.Accounts.Registrar.Extensions.Request.ListQuery.Direction?
        public var sortBy: CloudflareContracts26.Accounts.Registrar.Extensions.Request.ListQuery.SortBy?

        public init(
            name: String? = nil,
            cursor: String? = nil,
            perPage: Int64? = nil,
            direction: CloudflareContracts26.Accounts.Registrar.Extensions.Request.ListQuery.Direction? = nil,
            sortBy: CloudflareContracts26.Accounts.Registrar.Extensions.Request.ListQuery.SortBy? = nil
        ) {
            self.name = name
            self.cursor = cursor
            self.perPage = perPage
            self.direction = direction
            self.sortBy = sortBy
        }
    }
}

extension CloudflareContracts26.Accounts.Registrar.Extensions {
    public enum Reply {}
}

extension CloudflareContracts26.Accounts.Registrar.Extensions.Reply {
    public struct ListHeaders: Hashable, HTTP.Header.Record {
        public var eTag: String?

        public init(eTag: String? = nil) {
            self.eTag = eTag
        }
    }
}

extension CloudflareContracts26.Accounts.Registrar.Extensions.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var eTag: String?

        public init(eTag: String? = nil) {
            self.eTag = eTag
        }
    }
}

extension CloudflareContracts26.Accounts.Registrar.Extensions.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts26.Accounts.Registrar.Extensions.Request.ListQuery.SortBy {
    public var description: String { rawValue }
}

extension CloudflareContracts26.Accounts.Registrar.Extensions.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts26.Accounts.Registrar.Extensions.Request.ListQuery {
    public enum SortBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case name
        case createdAt = "created_at"
        case updatedAt = "updated_at"
    }
}

extension CloudflareContracts26.Accounts.Registrar.Extensions.Reply.ListHeaders {
    public static var names: [String] { ["ETag"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(eTag: values.eTag)
    }

    public var values: Values { .init(eTag: eTag) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts26.Accounts.Registrar.Extensions.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("ETag")
        public var eTag: String?

        public init(eTag: String? = nil) {
            self.eTag = eTag
        }
    }
}

extension CloudflareContracts26.Accounts.Registrar.Extensions.Reply.GetHeaders {
    public static var names: [String] { ["ETag"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(eTag: values.eTag)
    }

    public var values: Values { .init(eTag: eTag) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts26.Accounts.Registrar.Extensions.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("ETag")
        public var eTag: String?

        public init(eTag: String? = nil) {
            self.eTag = eTag
        }
    }
}
