public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_14
public import Cloudflare_Types_8
import Coder_Macros
public import Form
import Form_IETF_RFC_4648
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

extension CloudflareContracts26.Accounts.Registrar.Registrations.Contacts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UpdateCancel: UpdateCancel.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                domainName: String
            ) async throws(Cloudflare.Failure)
                -> HTTP.Reply.Message<
                    CloudflareContracts26.Accounts.Registrar.Registrations.Contacts.UpdateCancel.Reply.CreateHeaders,
                    Cloudflare.RegistrarRegistrationContactsUpdateStatusResponseSingle
                >
        }
    }
}

extension CloudflareContracts26.Accounts.Registrar.Registrations.Contacts.UpdateCancel: HTTP.Interface {}

extension CloudflareContracts26.Accounts.Registrar.Registrations.Contacts.UpdateCancel.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "registrar/registrations"
        \.domainName
        "contacts/update-cancel"
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, CloudflareContracts26.Accounts.Registrar.Registrations.Contacts.UpdateCancel.Reply.CreateHeaders>,
                HTTP.Reply.JSON<Cloudflare.RegistrarRegistrationContactsUpdateStatusResponseSingle.Codec>
            >,
            Cloudflare.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(CloudflareContracts26.Accounts.Registrar.Registrations.Contacts.UpdateCancel.Reply.CreateHeaders.self),
                HTTP.Reply.JSON(Cloudflare.RegistrarRegistrationContactsUpdateStatusResponseSingle.coder)
            ),
            or: Cloudflare.Failure.Refusal(withinSuccess: true)
        )
    }
}

extension CloudflareContracts26.Accounts.Registrar.Registrations.Contacts.UpdateCancel {
    public enum Reply {}
}

extension CloudflareContracts26.Accounts.Registrar.Registrations.Contacts.UpdateCancel.Reply {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}

extension CloudflareContracts26.Accounts.Registrar.Registrations.Contacts.UpdateCancel.Reply.CreateHeaders {
    public static var names: [String] { ["Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts26.Accounts.Registrar.Registrations.Contacts.UpdateCancel.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}

extension CloudflareContracts26.Accounts.Registrar.Registrations.Contacts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UpdateStatus: UpdateStatus.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, domainName: String) async throws(Cloudflare.Failure) -> Cloudflare.RegistrarRegistrationContactsUpdateStatusResponseSingle
        }
    }
}

extension CloudflareContracts26.Accounts.Registrar.Registrations.Contacts.UpdateStatus: HTTP.Interface {}

extension CloudflareContracts26.Accounts.Registrar.Registrations.Contacts.UpdateStatus.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "registrar/registrations"
        \.domainName
        "contacts/update-status"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RegistrarRegistrationContactsUpdateStatusResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RegistrarRegistrationContactsUpdateStatusResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts26.Accounts.Registrar.Registrations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Contacts: Contacts.Interface, Sendable {
        public protocol Interface {
            var updateCancel: CloudflareContracts26.Accounts.Registrar.Registrations.Contacts.UpdateCancel { get }
            var updateStatus: CloudflareContracts26.Accounts.Registrar.Registrations.Contacts.UpdateStatus { get }
            func get(accountId: String, domainName: String) async throws(Cloudflare.Failure) -> Cloudflare.RegistrarRegistrationContactsResponseSingle
            func update(
                accountId: String,
                domainName: String,
                _ headers: CloudflareContracts26.Accounts.Registrar.Registrations.Contacts.Request.UpdateHeaders,
                _ request: CloudflareContracts26.Accounts.Registrar.Registrations.Contacts.Request.Update
            ) async throws(Cloudflare.Failure)
                -> HTTP.Reply.Message<CloudflareContracts26.Accounts.Registrar.Registrations.Contacts.Reply.UpdateHeaders, Cloudflare.RegistrarRegistrationContactsUpdateStatusResponseSingle>
        }
    }
}

extension CloudflareContracts26.Accounts.Registrar.Registrations.Contacts: HTTP.Interface {}

extension CloudflareContracts26.Accounts.Registrar.Registrations.Contacts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "registrar/registrations"
        \.domainName
        "contacts"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RegistrarRegistrationContactsResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RegistrarRegistrationContactsResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts26.Accounts.Registrar.Registrations.Contacts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "registrar/registrations"
        \.domainName
        "contacts"
        HTTP.Header.record(CloudflareContracts26.Accounts.Registrar.Registrations.Contacts.Request.UpdateHeaders.self)
        HTTP.Body.json(CloudflareContracts26.Accounts.Registrar.Registrations.Contacts.Request.Update.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, CloudflareContracts26.Accounts.Registrar.Registrations.Contacts.Reply.UpdateHeaders>,
                HTTP.Reply.JSON<Cloudflare.RegistrarRegistrationContactsUpdateStatusResponseSingle.Codec>
            >,
            Cloudflare.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(CloudflareContracts26.Accounts.Registrar.Registrations.Contacts.Reply.UpdateHeaders.self),
                HTTP.Reply.JSON(Cloudflare.RegistrarRegistrationContactsUpdateStatusResponseSingle.coder)
            ),
            or: Cloudflare.Failure.Refusal(withinSuccess: true)
        )
    }
}

extension CloudflareContracts26.Accounts.Registrar.Registrations.Contacts {
    public enum Request {}
}

extension CloudflareContracts26.Accounts.Registrar.Registrations.Contacts.Request {
    public struct UpdateHeaders: Hashable, HTTP.Header.Record {
        public var prefer: String?

        public init(prefer: String? = nil) {
            self.prefer = prefer
        }
    }
}

extension CloudflareContracts26.Accounts.Registrar.Registrations.Contacts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var contacts: CloudflareContracts26.Accounts.Registrar.Registrations.Contacts.Request.Update.Contacts

        public init(contacts: CloudflareContracts26.Accounts.Registrar.Registrations.Contacts.Request.Update.Contacts) {
            self.contacts = contacts
        }
    }
}

extension CloudflareContracts26.Accounts.Registrar.Registrations.Contacts {
    public enum Reply {}
}

extension CloudflareContracts26.Accounts.Registrar.Registrations.Contacts.Reply {
    public struct UpdateHeaders: Hashable, HTTP.Header.Record {
        public var preferenceApplied: String?
        public var location: String?

        public init(preferenceApplied: String? = nil, location: String? = nil) {
            self.preferenceApplied = preferenceApplied
            self.location = location
        }
    }
}

extension CloudflareContracts26.Accounts.Registrar.Registrations.Contacts.Request.UpdateHeaders {
    public static var names: [String] { ["Prefer"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(prefer: values.prefer)
    }

    public var values: Values { .init(prefer: prefer) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts26.Accounts.Registrar.Registrations.Contacts.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Prefer")
        public var prefer: String?

        public init(prefer: String? = nil) {
            self.prefer = prefer
        }
    }
}

extension CloudflareContracts26.Accounts.Registrar.Registrations.Contacts.Request.Update.Contacts {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .registrarRegistrationContactPatch(try Cloudflare.RegistrarRegistrationContactPatch.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .registrarRegistrationContactsByRolePatch(try Cloudflare.RegistrarRegistrationContactsByRolePatch.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .registrarRegistrationContactPatch(let value): try Cloudflare.RegistrarRegistrationContactPatch.coder.json(value)
                case .registrarRegistrationContactsByRolePatch(let value): try Cloudflare.RegistrarRegistrationContactsByRolePatch.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts26.Accounts.Registrar.Registrations.Contacts.Request.Update {
    public enum Contacts: Hashable, Sendable, JSON.Coded {
        indirect case registrarRegistrationContactPatch(Cloudflare.RegistrarRegistrationContactPatch)
        indirect case registrarRegistrationContactsByRolePatch(Cloudflare.RegistrarRegistrationContactsByRolePatch)
        case other(JSON)
    }
}

extension CloudflareContracts26.Accounts.Registrar.Registrations.Contacts.Reply.UpdateHeaders {
    public static var names: [String] { ["Preference-Applied", "Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(preferenceApplied: values.preferenceApplied, location: values.location)
    }

    public var values: Values { .init(preferenceApplied: preferenceApplied, location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts26.Accounts.Registrar.Registrations.Contacts.Reply.UpdateHeaders {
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

extension CloudflareContracts26.Accounts.Registrar.Registrations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RegistrationStatus: RegistrationStatus.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, domainName: String) async throws(Cloudflare.Failure) -> Cloudflare.RegistrarWorkflowStatusResponseSingle
        }
    }
}

extension CloudflareContracts26.Accounts.Registrar.Registrations.RegistrationStatus: HTTP.Interface {}

extension CloudflareContracts26.Accounts.Registrar.Registrations.RegistrationStatus.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "registrar/registrations"
        \.domainName
        "registration-status"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RegistrarWorkflowStatusResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RegistrarWorkflowStatusResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts26.Accounts.Registrar.Registrations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TransferInStatus: TransferInStatus.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, domainName: String) async throws(Cloudflare.Failure) -> Cloudflare.RegistrarWorkflowStatusResponseSingle
        }
    }
}

extension CloudflareContracts26.Accounts.Registrar.Registrations.TransferInStatus: HTTP.Interface {}

extension CloudflareContracts26.Accounts.Registrar.Registrations.TransferInStatus.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "registrar/registrations"
        \.domainName
        "transfer-in-status"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RegistrarWorkflowStatusResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RegistrarWorkflowStatusResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts26.Accounts.Registrar.Registrations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UpdateStatus: UpdateStatus.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, domainName: String) async throws(Cloudflare.Failure) -> Cloudflare.RegistrarWorkflowStatusResponseSingle
        }
    }
}

extension CloudflareContracts26.Accounts.Registrar.Registrations.UpdateStatus: HTTP.Interface {}

extension CloudflareContracts26.Accounts.Registrar.Registrations.UpdateStatus.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "registrar/registrations"
        \.domainName
        "update-status"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RegistrarWorkflowStatusResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RegistrarWorkflowStatusResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts26.Accounts.Registrar {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Registrations: Registrations.Interface, Sendable {
        public protocol Interface {
            var contacts: CloudflareContracts26.Accounts.Registrar.Registrations.Contacts { get }
            var registrationStatus: CloudflareContracts26.Accounts.Registrar.Registrations.RegistrationStatus { get }
            var transferInStatus: CloudflareContracts26.Accounts.Registrar.Registrations.TransferInStatus { get }
            var updateStatus: CloudflareContracts26.Accounts.Registrar.Registrations.UpdateStatus { get }
            func list(
                accountId: String,
                _ query: CloudflareContracts26.Accounts.Registrar.Registrations.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.RegistrarRegistrationResponseCollection
            func create(
                accountId: String,
                _ headers: CloudflareContracts26.Accounts.Registrar.Registrations.Request.CreateHeaders,
                _ request: CloudflareContracts26.Accounts.Registrar.Registrations.Request.Create
            ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts26.Accounts.Registrar.Registrations.Reply.CreateHeaders, Cloudflare.RegistrarWorkflowStatusResponseSingle>
            func get(accountId: String, domainName: String) async throws(Cloudflare.Failure) -> Cloudflare.RegistrarRegistrationResponseSingle
            func update(
                accountId: String,
                domainName: String,
                _ headers: CloudflareContracts26.Accounts.Registrar.Registrations.Request.UpdateHeaders,
                _ request: CloudflareContracts26.Accounts.Registrar.Registrations.Request.Update
            ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts26.Accounts.Registrar.Registrations.Reply.UpdateHeaders, Cloudflare.RegistrarWorkflowStatusResponseSingle>
            func transferIn(
                accountId: String,
                domainName: String,
                _ headers: CloudflareContracts26.Accounts.Registrar.Registrations.Request.TransferInHeaders,
                _ request: CloudflareContracts26.Accounts.Registrar.Registrations.Request.TransferIn
            ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts26.Accounts.Registrar.Registrations.Reply.TransferInHeaders, Cloudflare.RegistrarWorkflowStatusResponseSingle>
        }
    }
}

extension CloudflareContracts26.Accounts.Registrar.Registrations: HTTP.Interface {}

extension CloudflareContracts26.Accounts.Registrar.Registrations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "registrar/registrations"
        HTTP.Query.form(CloudflareContracts26.Accounts.Registrar.Registrations.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RegistrarRegistrationResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RegistrarRegistrationResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts26.Accounts.Registrar.Registrations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "registrar/registrations"
        HTTP.Header.record(CloudflareContracts26.Accounts.Registrar.Registrations.Request.CreateHeaders.self)
        HTTP.Body.json(CloudflareContracts26.Accounts.Registrar.Registrations.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, CloudflareContracts26.Accounts.Registrar.Registrations.Reply.CreateHeaders>,
                HTTP.Reply.JSON<Cloudflare.RegistrarWorkflowStatusResponseSingle.Codec>
            >,
            Cloudflare.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(CloudflareContracts26.Accounts.Registrar.Registrations.Reply.CreateHeaders.self),
                HTTP.Reply.JSON(Cloudflare.RegistrarWorkflowStatusResponseSingle.coder)
            ),
            or: Cloudflare.Failure.Refusal(withinSuccess: true)
        )
    }
}

extension CloudflareContracts26.Accounts.Registrar.Registrations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "registrar/registrations"
        \.domainName
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RegistrarRegistrationResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RegistrarRegistrationResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts26.Accounts.Registrar.Registrations.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "registrar/registrations"
        \.domainName
        HTTP.Header.record(CloudflareContracts26.Accounts.Registrar.Registrations.Request.UpdateHeaders.self)
        HTTP.Body.json(CloudflareContracts26.Accounts.Registrar.Registrations.Request.Update.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, CloudflareContracts26.Accounts.Registrar.Registrations.Reply.UpdateHeaders>,
                HTTP.Reply.JSON<Cloudflare.RegistrarWorkflowStatusResponseSingle.Codec>
            >,
            Cloudflare.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(CloudflareContracts26.Accounts.Registrar.Registrations.Reply.UpdateHeaders.self),
                HTTP.Reply.JSON(Cloudflare.RegistrarWorkflowStatusResponseSingle.coder)
            ),
            or: Cloudflare.Failure.Refusal(withinSuccess: true)
        )
    }
}

extension CloudflareContracts26.Accounts.Registrar.Registrations.TransferIn: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "registrar/registrations"
        \.domainName
        "transfer-in"
        HTTP.Header.record(CloudflareContracts26.Accounts.Registrar.Registrations.Request.TransferInHeaders.self)
        HTTP.Body.json(CloudflareContracts26.Accounts.Registrar.Registrations.Request.TransferIn.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, CloudflareContracts26.Accounts.Registrar.Registrations.Reply.TransferInHeaders>,
                HTTP.Reply.JSON<Cloudflare.RegistrarWorkflowStatusResponseSingle.Codec>
            >,
            Cloudflare.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(CloudflareContracts26.Accounts.Registrar.Registrations.Reply.TransferInHeaders.self),
                HTTP.Reply.JSON(Cloudflare.RegistrarWorkflowStatusResponseSingle.coder)
            ),
            or: Cloudflare.Failure.Refusal(withinSuccess: true)
        )
    }
}

extension CloudflareContracts26.Accounts.Registrar.Registrations {
    public enum Request {}
}

extension CloudflareContracts26.Accounts.Registrar.Registrations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?
        public var perPage: Int64?
        public var direction: CloudflareContracts26.Accounts.Registrar.Registrations.Request.ListQuery.Direction?
        public var sortBy: CloudflareContracts26.Accounts.Registrar.Registrations.Request.ListQuery.SortBy?

        public init(
            cursor: String? = nil,
            perPage: Int64? = nil,
            direction: CloudflareContracts26.Accounts.Registrar.Registrations.Request.ListQuery.Direction? = nil,
            sortBy: CloudflareContracts26.Accounts.Registrar.Registrations.Request.ListQuery.SortBy? = nil
        ) {
            self.cursor = cursor
            self.perPage = perPage
            self.direction = direction
            self.sortBy = sortBy
        }
    }
}

extension CloudflareContracts26.Accounts.Registrar.Registrations.Request {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var prefer: String?

        public init(prefer: String? = nil) {
            self.prefer = prefer
        }
    }
}

extension CloudflareContracts26.Accounts.Registrar.Registrations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var domainName: String
        public var acknowledgements: JSON?
        public var autoRenew: Bool?
        public var contactExtensions: JSON?
        public var contacts: CloudflareContracts26.Accounts.Registrar.Registrations.Request.Create.Contacts?
        public var privacyMode: CloudflareContracts26.Accounts.Registrar.Registrations.Request.Create.PrivacyMode?
        public var years: Int64?

        @inline(never)
        public init(
            domainName: String,
            acknowledgements: JSON? = nil,
            autoRenew: Bool? = nil,
            contactExtensions: JSON? = nil,
            contacts: CloudflareContracts26.Accounts.Registrar.Registrations.Request.Create.Contacts? = nil,
            privacyMode: CloudflareContracts26.Accounts.Registrar.Registrations.Request.Create.PrivacyMode? = nil,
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

extension CloudflareContracts26.Accounts.Registrar.Registrations.Request {
    public struct UpdateHeaders: Hashable, HTTP.Header.Record {
        public var prefer: String?

        public init(prefer: String? = nil) {
            self.prefer = prefer
        }
    }
}

extension CloudflareContracts26.Accounts.Registrar.Registrations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var autoRenew: Bool?

        public init(autoRenew: Bool? = nil) {
            self.autoRenew = autoRenew
        }
    }
}

extension CloudflareContracts26.Accounts.Registrar.Registrations.Request {
    public struct TransferInHeaders: Hashable, HTTP.Header.Record {
        public var prefer: String?

        public init(prefer: String? = nil) {
            self.prefer = prefer
        }
    }
}

extension CloudflareContracts26.Accounts.Registrar.Registrations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferIn: Hashable, Sendable, JSON.Coded {
        public var authCode: IETF.RFC.`4648`.Base64.Bytes?
        public var autoRenew: Bool?
        public var contactExtensions: JSON?
        public var contacts: CloudflareContracts26.Accounts.Registrar.Registrations.Request.TransferIn.Contacts?
        public var privacyMode: CloudflareContracts26.Accounts.Registrar.Registrations.Request.TransferIn.PrivacyMode?

        @inline(never)
        public init(
            authCode: IETF.RFC.`4648`.Base64.Bytes? = nil,
            autoRenew: Bool? = nil,
            contactExtensions: JSON? = nil,
            contacts: CloudflareContracts26.Accounts.Registrar.Registrations.Request.TransferIn.Contacts? = nil,
            privacyMode: CloudflareContracts26.Accounts.Registrar.Registrations.Request.TransferIn.PrivacyMode? = nil
        ) {
            self.authCode = authCode
            self.autoRenew = autoRenew
            self.contactExtensions = contactExtensions
            self.contacts = contacts
            self.privacyMode = privacyMode
        }
    }
}

extension CloudflareContracts26.Accounts.Registrar.Registrations {
    public enum Reply {}
}

extension CloudflareContracts26.Accounts.Registrar.Registrations.Reply {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var preferenceApplied: String?
        public var location: String?

        public init(preferenceApplied: String? = nil, location: String? = nil) {
            self.preferenceApplied = preferenceApplied
            self.location = location
        }
    }
}

extension CloudflareContracts26.Accounts.Registrar.Registrations.Reply {
    public struct UpdateHeaders: Hashable, HTTP.Header.Record {
        public var preferenceApplied: String?
        public var location: String?

        public init(preferenceApplied: String? = nil, location: String? = nil) {
            self.preferenceApplied = preferenceApplied
            self.location = location
        }
    }
}

extension CloudflareContracts26.Accounts.Registrar.Registrations.Reply {
    public struct TransferInHeaders: Hashable, HTTP.Header.Record {
        public var location: String?
        public var preferenceApplied: String?

        public init(location: String? = nil, preferenceApplied: String? = nil) {
            self.location = location
            self.preferenceApplied = preferenceApplied
        }
    }
}

extension CloudflareContracts26.Accounts.Registrar.Registrations.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts26.Accounts.Registrar.Registrations.Request.ListQuery.SortBy {
    public var description: String { rawValue }
}

extension CloudflareContracts26.Accounts.Registrar.Registrations.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts26.Accounts.Registrar.Registrations.Request.ListQuery {
    public enum SortBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case registryCreatedAt = "registry_created_at"
        case registryExpiresAt = "registry_expires_at"
        case name
    }
}

extension CloudflareContracts26.Accounts.Registrar.Registrations.Request.CreateHeaders {
    public static var names: [String] { ["Prefer"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(prefer: values.prefer)
    }

    public var values: Values { .init(prefer: prefer) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts26.Accounts.Registrar.Registrations.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Prefer")
        public var prefer: String?

        public init(prefer: String? = nil) {
            self.prefer = prefer
        }
    }
}

extension CloudflareContracts26.Accounts.Registrar.Registrations.Request.Create.PrivacyMode {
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

extension CloudflareContracts26.Accounts.Registrar.Registrations.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Contacts: Hashable, Sendable, JSON.Coded {
        public var administrator: Cloudflare.RegistrarRegistrationContact?
        public var billing: Cloudflare.RegistrarRegistrationContact?
        public var registrant: Cloudflare.RegistrarRegistrationContact?
        public var technical: Cloudflare.RegistrarRegistrationContact?

        @inline(never)
        public init(
            administrator: Cloudflare.RegistrarRegistrationContact? = nil,
            billing: Cloudflare.RegistrarRegistrationContact? = nil,
            registrant: Cloudflare.RegistrarRegistrationContact? = nil,
            technical: Cloudflare.RegistrarRegistrationContact? = nil
        ) {
            self.administrator = administrator
            self.billing = billing
            self.registrant = registrant
            self.technical = technical
        }
    }
}

extension CloudflareContracts26.Accounts.Registrar.Registrations.Request.Create {
    public enum PrivacyMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case redaction
        case other(String)
    }
}

extension CloudflareContracts26.Accounts.Registrar.Registrations.Reply.CreateHeaders {
    public static var names: [String] { ["Preference-Applied", "Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(preferenceApplied: values.preferenceApplied, location: values.location)
    }

    public var values: Values { .init(preferenceApplied: preferenceApplied, location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts26.Accounts.Registrar.Registrations.Reply.CreateHeaders {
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

extension CloudflareContracts26.Accounts.Registrar.Registrations.Request.UpdateHeaders {
    public static var names: [String] { ["Prefer"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(prefer: values.prefer)
    }

    public var values: Values { .init(prefer: prefer) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts26.Accounts.Registrar.Registrations.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Prefer")
        public var prefer: String?

        public init(prefer: String? = nil) {
            self.prefer = prefer
        }
    }
}

extension CloudflareContracts26.Accounts.Registrar.Registrations.Reply.UpdateHeaders {
    public static var names: [String] { ["Preference-Applied", "Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(preferenceApplied: values.preferenceApplied, location: values.location)
    }

    public var values: Values { .init(preferenceApplied: preferenceApplied, location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts26.Accounts.Registrar.Registrations.Reply.UpdateHeaders {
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

extension CloudflareContracts26.Accounts.Registrar.Registrations.Request.TransferInHeaders {
    public static var names: [String] { ["Prefer"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(prefer: values.prefer)
    }

    public var values: Values { .init(prefer: prefer) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts26.Accounts.Registrar.Registrations.Request.TransferInHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Prefer")
        public var prefer: String?

        public init(prefer: String? = nil) {
            self.prefer = prefer
        }
    }
}

extension CloudflareContracts26.Accounts.Registrar.Registrations.Request.TransferIn.PrivacyMode {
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

extension CloudflareContracts26.Accounts.Registrar.Registrations.Request.TransferIn {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Contacts: Hashable, Sendable, JSON.Coded {
        public var administrator: Cloudflare.RegistrarRegistrationContact?
        public var billing: Cloudflare.RegistrarRegistrationContact?
        public var registrant: Cloudflare.RegistrarRegistrationContact?
        public var technical: Cloudflare.RegistrarRegistrationContact?

        @inline(never)
        public init(
            administrator: Cloudflare.RegistrarRegistrationContact? = nil,
            billing: Cloudflare.RegistrarRegistrationContact? = nil,
            registrant: Cloudflare.RegistrarRegistrationContact? = nil,
            technical: Cloudflare.RegistrarRegistrationContact? = nil
        ) {
            self.administrator = administrator
            self.billing = billing
            self.registrant = registrant
            self.technical = technical
        }
    }
}

extension CloudflareContracts26.Accounts.Registrar.Registrations.Request.TransferIn {
    public enum PrivacyMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case redaction
        case other(String)
    }
}

extension CloudflareContracts26.Accounts.Registrar.Registrations.Reply.TransferInHeaders {
    public static var names: [String] { ["Location", "Preference-Applied"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location, preferenceApplied: values.preferenceApplied)
    }

    public var values: Values { .init(location: location, preferenceApplied: preferenceApplied) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts26.Accounts.Registrar.Registrations.Reply.TransferInHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: String?
        @Named("Preference-Applied")
        public var preferenceApplied: String?

        public init(location: String? = nil, preferenceApplied: String? = nil) {
            self.location = location
            self.preferenceApplied = preferenceApplied
        }
    }
}
