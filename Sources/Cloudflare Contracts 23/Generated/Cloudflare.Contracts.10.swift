public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_13
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_8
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

extension CloudflareContracts23.Accounts.Moq {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Relays: Relays.Interface, Sendable {
        public protocol Interface {
            var tokens: CloudflareContracts23.Accounts.Moq.Relays.Tokens { get }
            func list(accountId: String, _ query: CloudflareContracts23.Accounts.Moq.Relays.Request.ListQuery) async throws(Cloudflare.Failure) -> CloudflareContracts23.Accounts.Moq.Relays.Reply.List
            func create(
                accountId: String,
                _ request: CloudflareContracts23.Accounts.Moq.Relays.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts23.Accounts.Moq.Relays.Reply.Create
            func get(accountId: String, relayId: String) async throws(Cloudflare.Failure) -> CloudflareContracts23.Accounts.Moq.Relays.Reply.Get
            func replace(
                accountId: String,
                relayId: String,
                _ request: CloudflareContracts23.Accounts.Moq.Relays.Request.Replace
            ) async throws(Cloudflare.Failure) -> CloudflareContracts23.Accounts.Moq.Relays.Reply.Replace
            func delete(accountId: String, relayId: String) async throws(Cloudflare.Failure) -> CloudflareContracts23.Accounts.Moq.Relays.Reply.Delete
        }
    }
}

extension CloudflareContracts23.Accounts.Moq.Relays: HTTP.Interface {}

extension CloudflareContracts23.Accounts.Moq.Relays.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "moq/relays"
        HTTP.Query.form(CloudflareContracts23.Accounts.Moq.Relays.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts23.Accounts.Moq.Relays.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts23.Accounts.Moq.Relays.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts23.Accounts.Moq.Relays.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "moq/relays"
        HTTP.Body.json(CloudflareContracts23.Accounts.Moq.Relays.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts23.Accounts.Moq.Relays.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts23.Accounts.Moq.Relays.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts23.Accounts.Moq.Relays.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "moq/relays"
        \.relayId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts23.Accounts.Moq.Relays.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts23.Accounts.Moq.Relays.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts23.Accounts.Moq.Relays.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "moq/relays"
        \.relayId
        HTTP.Body.json(CloudflareContracts23.Accounts.Moq.Relays.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts23.Accounts.Moq.Relays.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts23.Accounts.Moq.Relays.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts23.Accounts.Moq.Relays.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "moq/relays"
        \.relayId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts23.Accounts.Moq.Relays.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts23.Accounts.Moq.Relays.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts23.Accounts.Moq.Relays {
    public enum Request {}
}

extension CloudflareContracts23.Accounts.Moq.Relays.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var perPage: Int64?
        public var asc: Bool?

        public init(createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, perPage: Int64? = nil, asc: Bool? = nil) {
            self.createdBefore = createdBefore
            self.createdAfter = createdAfter
            self.perPage = perPage
            self.asc = asc
        }
    }
}

extension CloudflareContracts23.Accounts.Moq.Relays.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension CloudflareContracts23.Accounts.Moq.Relays.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var config: CloudflareContracts23.Accounts.Moq.Relays.Request.Replace.Config?
        public var name: String?

        public init(config: CloudflareContracts23.Accounts.Moq.Relays.Request.Replace.Config? = nil, name: String? = nil) {
            self.config = config
            self.name = name
        }
    }
}

extension CloudflareContracts23.Accounts.Moq.Relays {
    public enum Reply {}
}

extension CloudflareContracts23.Accounts.Moq.Relays.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors4]
        public var messages: [Cloudflare.Errors4]
        public var success: Bool
        public var result: [Cloudflare.MoqRelayListItem]?
        public var resultInfo: Cloudflare.MoqResultInfo?

        public init(errors: [Cloudflare.Errors4], messages: [Cloudflare.Errors4], success: Bool, result: [Cloudflare.MoqRelayListItem]? = nil, resultInfo: Cloudflare.MoqResultInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts23.Accounts.Moq.Relays.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors4]
        public var messages: [Cloudflare.Errors4]
        public var success: Bool
        public var result: Cloudflare.MoqRelayCreateResponse?

        public init(errors: [Cloudflare.Errors4], messages: [Cloudflare.Errors4], success: Bool, result: Cloudflare.MoqRelayCreateResponse? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts23.Accounts.Moq.Relays.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors4]
        public var messages: [Cloudflare.Errors4]
        public var success: Bool
        public var result: Cloudflare.MoqRelay?

        public init(errors: [Cloudflare.Errors4], messages: [Cloudflare.Errors4], success: Bool, result: Cloudflare.MoqRelay? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts23.Accounts.Moq.Relays.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors4]
        public var messages: [Cloudflare.Errors4]
        public var success: Bool
        public var result: Cloudflare.MoqRelay?

        public init(errors: [Cloudflare.Errors4], messages: [Cloudflare.Errors4], success: Bool, result: Cloudflare.MoqRelay? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts23.Accounts.Moq.Relays.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors4]
        public var messages: [Cloudflare.Errors4]
        public var success: Bool
        public var result: JSON?

        public init(errors: [Cloudflare.Errors4], messages: [Cloudflare.Errors4], success: Bool, result: JSON? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts23.Accounts.Moq.Relays.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        public var upstreams: Cloudflare.MoqUpstreams?

        public init(upstreams: Cloudflare.MoqUpstreams? = nil) {
            self.upstreams = upstreams
        }
    }
}

extension CloudflareContracts23.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Moq: Moq.Interface, Sendable {
        public protocol Interface {
            var relays: CloudflareContracts23.Accounts.Moq.Relays { get }
        }
    }
}

extension CloudflareContracts23.Accounts.Moq: HTTP.Interface {}

extension CloudflareContracts23.Accounts.MtlsCertificates {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Associations: Associations.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, mtlsCertificateId: String) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesAssociationResponseCollection
        }
    }
}

extension CloudflareContracts23.Accounts.MtlsCertificates.Associations: HTTP.Interface {}

extension CloudflareContracts23.Accounts.MtlsCertificates.Associations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "mtls_certificates"
        \.mtlsCertificateId
        "associations"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesAssociationResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesAssociationResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}
