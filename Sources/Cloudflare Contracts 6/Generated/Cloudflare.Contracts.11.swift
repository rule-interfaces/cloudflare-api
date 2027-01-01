public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Cloudflare_Types_4
public import Cloudflare_Types_7
public import Coder
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CloudflareContracts6.Accounts.EmailSecurity.Settings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Domains: Domains.Interface, Sendable {
        public protocol Interface {
            var batch: CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Batch { get }
            var verification: CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Verification { get }
            func list(
                accountId: String,
                _ query: CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Reply.List
            func create(
                accountId: String,
                _ request: CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Reply.Create
            func delete(
                accountId: String,
                _ request: [Cloudflare.EmailSecurityDeleteDomainsRequest]
            ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Reply.DeleteAccountIdRequest
            func get(accountId: String, domainId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Reply.Get
            func replace(
                accountId: String,
                domainId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.Replace
            ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Reply.Replace
            func update(
                accountId: String,
                domainId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.Update
            ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Reply.Update
            func delete(
                accountId: String,
                domainId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Reply.DeleteAccountIdDomainId
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains: HTTP.Interface {}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "email-security/settings/domains"
        HTTP.Query.form(CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "email-security/settings/domains"
        HTTP.Body.json(CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.DeleteAccountIdRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "email-security/settings/domains"
        HTTP.Body.json([Cloudflare.EmailSecurityDeleteDomainsRequest].self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Reply.DeleteAccountIdRequest.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Reply.DeleteAccountIdRequest.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "email-security/settings/domains"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "email-security/settings/domains"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "email-security/settings/domains"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Reply.Update.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Reply.Update.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.DeleteAccountIdDomainId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "email-security/settings/domains"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Reply.DeleteAccountIdDomainId.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Reply.DeleteAccountIdDomainId.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains {
    public enum Request {}
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var search: String?
        public var order: CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.ListQuery.Order?
        public var direction: CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.ListQuery.Direction?
        public var allowedDeliveryMode: CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.ListQuery.AllowedDeliveryMode?
        public var domain: [String]?
        public var activeDeliveryMode: CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.ListQuery.ActiveDeliveryMode?
        public var integrationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var status: CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.ListQuery.Status?

        public init(
            page: Int64? = nil,
            perPage: Int64? = nil,
            search: String? = nil,
            order: CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.ListQuery.Order? = nil,
            direction: CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.ListQuery.Direction? = nil,
            allowedDeliveryMode: CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.ListQuery.AllowedDeliveryMode? = nil,
            domain: [String]? = nil,
            activeDeliveryMode: CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.ListQuery.ActiveDeliveryMode? = nil,
            integrationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            status: CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.ListQuery.Status? = nil
        ) {
            self.page = page
            self.perPage = perPage
            self.search = search
            self.order = order
            self.direction = direction
            self.allowedDeliveryMode = allowedDeliveryMode
            self.domain = domain
            self.activeDeliveryMode = activeDeliveryMode
            self.integrationId = integrationId
            self.status = status
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var allowedDeliveryModes: [CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.Create.AllowedDeliveryModes]
        public var domain: String
        public var dropDispositions: [CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.Create.DropDispositions]
        public var ipRestrictions: [String]
        public var regions: [CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.Create.Regions]
        public var folder: CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.Create.Folder?
        public var integrationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var lookbackHops: Int64?
        public var requireTlsInbound: Bool?
        public var requireTlsOutbound: Bool?
        public var transport: String?

        public init(
            allowedDeliveryModes: [CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.Create.AllowedDeliveryModes],
            domain: String,
            dropDispositions: [CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.Create.DropDispositions],
            ipRestrictions: [String],
            regions: [CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.Create.Regions],
            folder: CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.Create.Folder? = nil,
            integrationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            lookbackHops: Int64? = nil,
            requireTlsInbound: Bool? = nil,
            requireTlsOutbound: Bool? = nil,
            transport: String? = nil
        ) {
            self.allowedDeliveryModes = allowedDeliveryModes
            self.domain = domain
            self.dropDispositions = dropDispositions
            self.ipRestrictions = ipRestrictions
            self.regions = regions
            self.folder = folder
            self.integrationId = integrationId
            self.lookbackHops = lookbackHops
            self.requireTlsInbound = requireTlsInbound
            self.requireTlsOutbound = requireTlsOutbound
            self.transport = transport
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var allowedDeliveryModes: [CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.Replace.AllowedDeliveryModes]
        public var dropDispositions: [CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.Replace.DropDispositions]
        public var ipRestrictions: [String]
        public var regions: [CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.Replace.Regions]
        public var folder: CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.Replace.Folder?
        public var integrationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var lookbackHops: Int64?
        public var requireTlsInbound: Bool?
        public var requireTlsOutbound: Bool?
        public var transport: String?

        public init(
            allowedDeliveryModes: [CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.Replace.AllowedDeliveryModes],
            dropDispositions: [CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.Replace.DropDispositions],
            ipRestrictions: [String],
            regions: [CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.Replace.Regions],
            folder: CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.Replace.Folder? = nil,
            integrationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            lookbackHops: Int64? = nil,
            requireTlsInbound: Bool? = nil,
            requireTlsOutbound: Bool? = nil,
            transport: String? = nil
        ) {
            self.allowedDeliveryModes = allowedDeliveryModes
            self.dropDispositions = dropDispositions
            self.ipRestrictions = ipRestrictions
            self.regions = regions
            self.folder = folder
            self.integrationId = integrationId
            self.lookbackHops = lookbackHops
            self.requireTlsInbound = requireTlsInbound
            self.requireTlsOutbound = requireTlsOutbound
            self.transport = transport
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var allowedDeliveryModes: [CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.Update.AllowedDeliveryModes]?
        public var dropDispositions: [CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.Update.DropDispositions]?
        public var folder: CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.Update.Folder?
        public var integrationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var ipRestrictions: [String]?
        public var lookbackHops: Int64?
        public var regions: [CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.Update.Regions]?
        public var requireTlsInbound: Bool?
        public var requireTlsOutbound: Bool?
        public var transport: String?

        public init(
            allowedDeliveryModes: [CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.Update.AllowedDeliveryModes]? = nil,
            dropDispositions: [CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.Update.DropDispositions]? = nil,
            folder: CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.Update.Folder? = nil,
            integrationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            ipRestrictions: [String]? = nil,
            lookbackHops: Int64? = nil,
            regions: [CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.Update.Regions]? = nil,
            requireTlsInbound: Bool? = nil,
            requireTlsOutbound: Bool? = nil,
            transport: String? = nil
        ) {
            self.allowedDeliveryModes = allowedDeliveryModes
            self.dropDispositions = dropDispositions
            self.folder = folder
            self.integrationId = integrationId
            self.ipRestrictions = ipRestrictions
            self.lookbackHops = lookbackHops
            self.regions = regions
            self.requireTlsInbound = requireTlsInbound
            self.requireTlsOutbound = requireTlsOutbound
            self.transport = transport
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains {
    public enum Reply {}
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Reply.List.Success
        public var resultInfo: Cloudflare.ResultInfo3?
        public var result: [Cloudflare.EmailSecurityDomain]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.ResultInfo3? = nil, result: [Cloudflare.EmailSecurityDomain]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Reply.List.Success,
            resultInfo: Cloudflare.ResultInfo3?,
            result: [Cloudflare.EmailSecurityDomain]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Reply.Create.Success
        public var result: Cloudflare.EmailSecurityDomain?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.EmailSecurityDomain? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Reply.Create.Success,
            result: Cloudflare.EmailSecurityDomain?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteAccountIdRequest: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Reply.DeleteAccountIdRequest.Success
        public var result: [Cloudflare.EmailSecurityDeletedDomain]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.EmailSecurityDeletedDomain]? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Reply.DeleteAccountIdRequest.Success,
            result: [Cloudflare.EmailSecurityDeletedDomain]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Reply.Get.Success
        public var result: Cloudflare.EmailSecurityDomain?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.EmailSecurityDomain? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Reply.Get.Success,
            result: Cloudflare.EmailSecurityDomain?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Reply.Replace.Success
        public var result: Cloudflare.EmailSecurityDomain?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.EmailSecurityDomain? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Reply.Replace.Success,
            result: Cloudflare.EmailSecurityDomain?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Reply.Update.Success
        public var result: Cloudflare.EmailSecurityDomain?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.EmailSecurityDomain? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Reply.Update.Success,
            result: Cloudflare.EmailSecurityDomain?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteAccountIdDomainId: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Reply.DeleteAccountIdDomainId.Success
        public var result: Cloudflare.EmailSecurityDeletedDomain?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.EmailSecurityDeletedDomain? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Reply.DeleteAccountIdDomainId.Success,
            result: Cloudflare.EmailSecurityDeletedDomain?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.ListQuery.AllowedDeliveryMode {
    public var description: String { rawValue }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.ListQuery.ActiveDeliveryMode {
    public var description: String { rawValue }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case domain
        case createdAt = "created_at"
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.ListQuery {
    public enum AllowedDeliveryMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case direct = "DIRECT"
        case bcc = "BCC"
        case journal = "JOURNAL"
        case api = "API"
        case retroScan = "RETRO_SCAN"
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.ListQuery {
    public enum ActiveDeliveryMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case direct = "DIRECT"
        case bcc = "BCC"
        case journal = "JOURNAL"
        case api = "API"
        case retroScan = "RETRO_SCAN"
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pending = "PENDING"
        case active = "ACTIVE"
        case failed = "FAILED"
        case timeout = "TIMEOUT"
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Reply.List.Success {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.Create.AllowedDeliveryModes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DIRECT": .direct
            case "BCC": .bcc
            case "JOURNAL": .journal
            case "API": .api
            case "RETRO_SCAN": .retroScan
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .direct: "DIRECT"
        case .bcc: "BCC"
        case .journal: "JOURNAL"
        case .api: "API"
        case .retroScan: "RETRO_SCAN"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.Create.DropDispositions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MALICIOUS": .malicious
            case "MALICIOUS-BEC": .maliciousBec
            case "SUSPICIOUS": .suspicious
            case "SPOOF": .spoof
            case "SPAM": .spam
            case "BULK": .bulk
            case "ENCRYPTED": .encrypted
            case "EXTERNAL": .external
            case "UNKNOWN": .unknown
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .malicious: "MALICIOUS"
        case .maliciousBec: "MALICIOUS-BEC"
        case .suspicious: "SUSPICIOUS"
        case .spoof: "SPOOF"
        case .spam: "SPAM"
        case .bulk: "BULK"
        case .encrypted: "ENCRYPTED"
        case .external: "EXTERNAL"
        case .unknown: "UNKNOWN"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.Create.Folder {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AllItems": .allItems
            case "Inbox": .inbox
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allItems: "AllItems"
        case .inbox: "Inbox"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.Create.Regions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GLOBAL": .global
            case "AU": .au
            case "DE": .de
            case "IN": .`in`
            case "US": .us
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .global: "GLOBAL"
        case .au: "AU"
        case .de: "DE"
        case .`in`: "IN"
        case .us: "US"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.Create {
    public enum AllowedDeliveryModes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case direct
        case bcc
        case journal
        case api
        case retroScan
        case other(String)
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.Create {
    public enum DropDispositions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case malicious
        case maliciousBec
        case suspicious
        case spoof
        case spam
        case bulk
        case encrypted
        case external
        case unknown
        case none
        case other(String)
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.Create {
    public enum Folder: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allItems
        case inbox
        case other(String)
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.Create {
    public enum Regions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case global
        case au
        case de
        case `in`
        case us
        case other(String)
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Reply.Create.Success {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Reply.DeleteAccountIdRequest.Success {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Reply.DeleteAccountIdRequest {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Reply.Get.Success {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.Replace.AllowedDeliveryModes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DIRECT": .direct
            case "BCC": .bcc
            case "JOURNAL": .journal
            case "API": .api
            case "RETRO_SCAN": .retroScan
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .direct: "DIRECT"
        case .bcc: "BCC"
        case .journal: "JOURNAL"
        case .api: "API"
        case .retroScan: "RETRO_SCAN"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.Replace.DropDispositions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MALICIOUS": .malicious
            case "MALICIOUS-BEC": .maliciousBec
            case "SUSPICIOUS": .suspicious
            case "SPOOF": .spoof
            case "SPAM": .spam
            case "BULK": .bulk
            case "ENCRYPTED": .encrypted
            case "EXTERNAL": .external
            case "UNKNOWN": .unknown
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .malicious: "MALICIOUS"
        case .maliciousBec: "MALICIOUS-BEC"
        case .suspicious: "SUSPICIOUS"
        case .spoof: "SPOOF"
        case .spam: "SPAM"
        case .bulk: "BULK"
        case .encrypted: "ENCRYPTED"
        case .external: "EXTERNAL"
        case .unknown: "UNKNOWN"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.Replace.Folder {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AllItems": .allItems
            case "Inbox": .inbox
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allItems: "AllItems"
        case .inbox: "Inbox"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.Replace.Regions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GLOBAL": .global
            case "AU": .au
            case "DE": .de
            case "IN": .`in`
            case "US": .us
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .global: "GLOBAL"
        case .au: "AU"
        case .de: "DE"
        case .`in`: "IN"
        case .us: "US"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.Replace {
    public enum AllowedDeliveryModes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case direct
        case bcc
        case journal
        case api
        case retroScan
        case other(String)
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.Replace {
    public enum DropDispositions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case malicious
        case maliciousBec
        case suspicious
        case spoof
        case spam
        case bulk
        case encrypted
        case external
        case unknown
        case none
        case other(String)
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.Replace {
    public enum Folder: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allItems
        case inbox
        case other(String)
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.Replace {
    public enum Regions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case global
        case au
        case de
        case `in`
        case us
        case other(String)
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Reply.Replace.Success {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.Update.AllowedDeliveryModes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DIRECT": .direct
            case "BCC": .bcc
            case "JOURNAL": .journal
            case "API": .api
            case "RETRO_SCAN": .retroScan
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .direct: "DIRECT"
        case .bcc: "BCC"
        case .journal: "JOURNAL"
        case .api: "API"
        case .retroScan: "RETRO_SCAN"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.Update.DropDispositions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MALICIOUS": .malicious
            case "MALICIOUS-BEC": .maliciousBec
            case "SUSPICIOUS": .suspicious
            case "SPOOF": .spoof
            case "SPAM": .spam
            case "BULK": .bulk
            case "ENCRYPTED": .encrypted
            case "EXTERNAL": .external
            case "UNKNOWN": .unknown
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .malicious: "MALICIOUS"
        case .maliciousBec: "MALICIOUS-BEC"
        case .suspicious: "SUSPICIOUS"
        case .spoof: "SPOOF"
        case .spam: "SPAM"
        case .bulk: "BULK"
        case .encrypted: "ENCRYPTED"
        case .external: "EXTERNAL"
        case .unknown: "UNKNOWN"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.Update.Folder {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AllItems": .allItems
            case "Inbox": .inbox
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allItems: "AllItems"
        case .inbox: "Inbox"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.Update.Regions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GLOBAL": .global
            case "AU": .au
            case "DE": .de
            case "IN": .`in`
            case "US": .us
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .global: "GLOBAL"
        case .au: "AU"
        case .de: "DE"
        case .`in`: "IN"
        case .us: "US"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.Update {
    public enum AllowedDeliveryModes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case direct
        case bcc
        case journal
        case api
        case retroScan
        case other(String)
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.Update {
    public enum DropDispositions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case malicious
        case maliciousBec
        case suspicious
        case spoof
        case spam
        case bulk
        case encrypted
        case external
        case unknown
        case none
        case other(String)
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.Update {
    public enum Folder: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allItems
        case inbox
        case other(String)
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.Update {
    public enum Regions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case global
        case au
        case de
        case `in`
        case us
        case other(String)
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Reply.Update.Success {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Reply.Update {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Reply.DeleteAccountIdDomainId.Success {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Reply.DeleteAccountIdDomainId {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
