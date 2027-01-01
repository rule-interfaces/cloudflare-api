public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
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

extension CloudflareContracts37.Zones.Email.Sending.Subdomains {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Preview: Preview.Interface, Sendable {
        public protocol Interface {
            func create(
                zoneId: String,
                _ request: CloudflareContracts37.Zones.Email.Sending.Subdomains.Preview.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.EmailSendingSubdomainPreviewResponse
        }
    }
}

extension CloudflareContracts37.Zones.Email.Sending.Subdomains.Preview: HTTP.Interface {}

extension CloudflareContracts37.Zones.Email.Sending.Subdomains.Preview.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "email/sending/subdomains/preview"
        HTTP.Body.json(CloudflareContracts37.Zones.Email.Sending.Subdomains.Preview.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.EmailSendingSubdomainPreviewResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.EmailSendingSubdomainPreviewResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.Email.Sending.Subdomains.Preview {
    public enum Request {}
}

extension CloudflareContracts37.Zones.Email.Sending.Subdomains.Preview.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension CloudflareContracts37.Zones.Email.Sending.Subdomains.Dns {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Status: Status.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String, subdomainId: String) async throws(Cloudflare.Failure) -> Cloudflare.EmailSendingSubdomainDnsStatusResponse
        }
    }
}

extension CloudflareContracts37.Zones.Email.Sending.Subdomains.Dns.Status: HTTP.Interface {}

extension CloudflareContracts37.Zones.Email.Sending.Subdomains.Dns.Status.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "email/sending/subdomains"
        \.subdomainId
        "dns/status"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.EmailSendingSubdomainDnsStatusResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.EmailSendingSubdomainDnsStatusResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.Email.Sending.Subdomains {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Dns: Dns.Interface, Sendable {
        public protocol Interface {
            var status: CloudflareContracts37.Zones.Email.Sending.Subdomains.Dns.Status { get }
            func list(zoneId: String, subdomainId: String) async throws(Cloudflare.Failure) -> Cloudflare.EmailDnsSettingsResponseCollection
            func create(zoneId: String, subdomainId: String) async throws(Cloudflare.Failure) -> Cloudflare.EmailSendingSubdomainDnsStatusResponse
        }
    }
}

extension CloudflareContracts37.Zones.Email.Sending.Subdomains.Dns: HTTP.Interface {}

extension CloudflareContracts37.Zones.Email.Sending.Subdomains.Dns.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "email/sending/subdomains"
        \.subdomainId
        "dns"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.EmailDnsSettingsResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.EmailDnsSettingsResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.Email.Sending.Subdomains.Dns.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "email/sending/subdomains"
        \.subdomainId
        "dns"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.EmailSendingSubdomainDnsStatusResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.EmailSendingSubdomainDnsStatusResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.Email.Sending.Subdomains.Reputation {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Complaints: Complaints.Interface, Sendable {
        public protocol Interface {
            func get(
                zoneId: String,
                subdomainId: String,
                _ query: CloudflareContracts37.Zones.Email.Sending.Subdomains.Reputation.Complaints.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.EmailSendingSubdomainReputationComplaintsResponse
        }
    }
}

extension CloudflareContracts37.Zones.Email.Sending.Subdomains.Reputation.Complaints: HTTP.Interface {}

extension CloudflareContracts37.Zones.Email.Sending.Subdomains.Reputation.Complaints.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "email/sending/subdomains"
        \.subdomainId
        "reputation/complaints"
        HTTP.Query.form(CloudflareContracts37.Zones.Email.Sending.Subdomains.Reputation.Complaints.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.EmailSendingSubdomainReputationComplaintsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.EmailSendingSubdomainReputationComplaintsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.Email.Sending.Subdomains.Reputation.Complaints {
    public enum Request {}
}

extension CloudflareContracts37.Zones.Email.Sending.Subdomains.Reputation.Complaints.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var startAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var endAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(startAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, endAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.startAt = startAt
            self.endAt = endAt
        }
    }
}

extension CloudflareContracts37.Zones.Email.Sending.Subdomains {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Reputation: Reputation.Interface, Sendable {
        public protocol Interface {
            var complaints: CloudflareContracts37.Zones.Email.Sending.Subdomains.Reputation.Complaints { get }
        }
    }
}

extension CloudflareContracts37.Zones.Email.Sending.Subdomains.Reputation: HTTP.Interface {}

extension CloudflareContracts37.Zones.Email.Sending {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Subdomains: Subdomains.Interface, Sendable {
        public protocol Interface {
            var preview: CloudflareContracts37.Zones.Email.Sending.Subdomains.Preview { get }
            var dns: CloudflareContracts37.Zones.Email.Sending.Subdomains.Dns { get }
            var reputation: CloudflareContracts37.Zones.Email.Sending.Subdomains.Reputation { get }
            func list(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.EmailSendingSubdomainsResponseCollection
            func create(
                zoneId: String,
                _ request: CloudflareContracts37.Zones.Email.Sending.Subdomains.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.EmailSendingSubdomainResponseSingle
            func get(zoneId: String, subdomainId: String) async throws(Cloudflare.Failure) -> Cloudflare.EmailSendingSubdomainResponseSingle
            func update(
                zoneId: String,
                subdomainId: String,
                _ request: CloudflareContracts37.Zones.Email.Sending.Subdomains.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.EmailSendingSubdomainResponseSingle
            func delete(zoneId: String, subdomainId: String) async throws(Cloudflare.Failure) -> Cloudflare.EmailApiResponseSingle
        }
    }
}

extension CloudflareContracts37.Zones.Email.Sending.Subdomains: HTTP.Interface {}

extension CloudflareContracts37.Zones.Email.Sending.Subdomains.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "email/sending/subdomains"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.EmailSendingSubdomainsResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.EmailSendingSubdomainsResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.Email.Sending.Subdomains.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "email/sending/subdomains"
        HTTP.Body.json(CloudflareContracts37.Zones.Email.Sending.Subdomains.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.EmailSendingSubdomainResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.EmailSendingSubdomainResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.Email.Sending.Subdomains.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "email/sending/subdomains"
        \.subdomainId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.EmailSendingSubdomainResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.EmailSendingSubdomainResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.Email.Sending.Subdomains.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/zones"
        \.zoneId
        "email/sending/subdomains"
        \.subdomainId
        HTTP.Body.json(CloudflareContracts37.Zones.Email.Sending.Subdomains.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.EmailSendingSubdomainResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.EmailSendingSubdomainResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.Email.Sending.Subdomains.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "email/sending/subdomains"
        \.subdomainId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.EmailApiResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.EmailApiResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.Email.Sending.Subdomains {
    public enum Request {}
}

extension CloudflareContracts37.Zones.Email.Sending.Subdomains.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension CloudflareContracts37.Zones.Email.Sending.Subdomains.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var dropSuppressedRecipients: Bool?
        public var previewEnabled: Bool?

        public init(dropSuppressedRecipients: Bool? = nil, previewEnabled: Bool? = nil) {
            self.dropSuppressedRecipients = dropSuppressedRecipients
            self.previewEnabled = previewEnabled
        }
    }
}

extension CloudflareContracts37.Zones.Email {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sending: Sending.Interface, Sendable {
        public protocol Interface {
            var subdomains: CloudflareContracts37.Zones.Email.Sending.Subdomains { get }
        }
    }
}

extension CloudflareContracts37.Zones.Email.Sending: HTTP.Interface {}

extension CloudflareContracts37.Zones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Email: Email.Interface, Sendable {
        public protocol Interface {
            var auth: CloudflareContracts37.Zones.Email.Auth { get }
            var routing: CloudflareContracts37.Zones.Email.Routing { get }
            var sending: CloudflareContracts37.Zones.Email.Sending { get }
        }
    }
}

extension CloudflareContracts37.Zones.Email: HTTP.Interface {}

extension CloudflareContracts37.Zones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Entitlements: Entitlements.Interface, Sendable {
        public protocol Interface {
            func list(zoneId: String) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Cloudflare.EntitlementsEntitlementsResponse?>
        }
    }
}

extension CloudflareContracts37.Zones.Entitlements: HTTP.Interface {}

extension CloudflareContracts37.Zones.Entitlements.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "entitlements"
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Optional<HTTP.Reply.JSON<Cloudflare.EntitlementsEntitlementsResponse.Codec>>>, Cloudflare.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Optional(HTTP.Reply.JSON(Cloudflare.EntitlementsEntitlementsResponse.coder))), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}
