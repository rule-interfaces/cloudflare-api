public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_6
public import Cloudflare_Types_7
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts11.Accounts.Addressing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct LoaDocuments: LoaDocuments.Interface, Sendable {
        public protocol Interface {
            var download: CloudflareContracts11.Accounts.Addressing.LoaDocuments.Download { get }
            func list(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.AddressingLoaDocumentCollection
            func create(accountId: String, _ request: CloudflareContracts11.Accounts.Addressing.LoaDocuments.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.AddressingLoaUploadResponse
        }
    }
}

extension CloudflareContracts11.Accounts.Addressing.LoaDocuments: HTTP.Interface {}

extension CloudflareContracts11.Accounts.Addressing.LoaDocuments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "addressing/loa_documents"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AddressingLoaDocumentCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AddressingLoaDocumentCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.Addressing.LoaDocuments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "addressing/loa_documents"
        HTTP.Body.multipart(CloudflareContracts11.Accounts.Addressing.LoaDocuments.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AddressingLoaUploadResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AddressingLoaUploadResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.Addressing.LoaDocuments {
    public enum Request {}
}

extension CloudflareContracts11.Accounts.Addressing.LoaDocuments.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var loaDocument: HTTP.Body.Multipart.File

        public init(loaDocument: HTTP.Body.Multipart.File) {
            self.loaDocument = loaDocument
        }
    }
}

extension CloudflareContracts11.Accounts.Addressing.LoaDocuments.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        guard let loaDocument = files["loa_document"]?.first else { return nil }
        self.init(loaDocument: loaDocument)
    }

    public var values: Values { .init() }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["loa_document"] = [loaDocument]
        return parts
    }
}

extension CloudflareContracts11.Accounts.Addressing.LoaDocuments.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {

        public init() {
        }
    }
}

extension CloudflareContracts11.Accounts.Addressing.Prefixes.Bgp {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Prefixes: Prefixes.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, prefixId: String) async throws(Cloudflare.Failure) -> Cloudflare.AddressingResponseCollectionBgp
            func create(
                accountId: String,
                prefixId: String,
                _ request: CloudflareContracts11.Accounts.Addressing.Prefixes.Bgp.Prefixes.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.AddressingSingleResponseBgp
            func get(accountId: String, prefixId: String, bgpPrefixId: String) async throws(Cloudflare.Failure) -> Cloudflare.AddressingSingleResponseBgp
            func update(
                accountId: String,
                prefixId: String,
                bgpPrefixId: String,
                _ request: CloudflareContracts11.Accounts.Addressing.Prefixes.Bgp.Prefixes.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.AddressingSingleResponseBgp
            func delete(accountId: String, prefixId: String, bgpPrefixId: String) async throws(Cloudflare.Failure) -> Cloudflare.AddressingApiResponseCommon
        }
    }
}

extension CloudflareContracts11.Accounts.Addressing.Prefixes.Bgp.Prefixes: HTTP.Interface {}

extension CloudflareContracts11.Accounts.Addressing.Prefixes.Bgp.Prefixes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "addressing/prefixes"
        \.prefixId
        "bgp/prefixes"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AddressingResponseCollectionBgp.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AddressingResponseCollectionBgp.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.Addressing.Prefixes.Bgp.Prefixes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "addressing/prefixes"
        \.prefixId
        "bgp/prefixes"
        HTTP.Body.json(CloudflareContracts11.Accounts.Addressing.Prefixes.Bgp.Prefixes.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AddressingSingleResponseBgp.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AddressingSingleResponseBgp.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.Addressing.Prefixes.Bgp.Prefixes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "addressing/prefixes"
        \.prefixId
        "bgp/prefixes"
        \.bgpPrefixId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AddressingSingleResponseBgp.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AddressingSingleResponseBgp.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.Addressing.Prefixes.Bgp.Prefixes.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "addressing/prefixes"
        \.prefixId
        "bgp/prefixes"
        \.bgpPrefixId
        HTTP.Body.json(CloudflareContracts11.Accounts.Addressing.Prefixes.Bgp.Prefixes.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AddressingSingleResponseBgp.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AddressingSingleResponseBgp.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.Addressing.Prefixes.Bgp.Prefixes.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "addressing/prefixes"
        \.prefixId
        "bgp/prefixes"
        \.bgpPrefixId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AddressingApiResponseCommon.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AddressingApiResponseCommon.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.Addressing.Prefixes.Bgp.Prefixes {
    public enum Request {}
}

extension CloudflareContracts11.Accounts.Addressing.Prefixes.Bgp.Prefixes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var cidr: String

        public init(cidr: String) {
            self.cidr = cidr
        }
    }
}

extension CloudflareContracts11.Accounts.Addressing.Prefixes.Bgp.Prefixes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var asnPrependCount: Int64?
        public var autoAdvertiseWithdraw: Bool?
        public var onDemand: CloudflareContracts11.Accounts.Addressing.Prefixes.Bgp.Prefixes.Request.Update.OnDemand?

        public init(asnPrependCount: Int64? = nil, autoAdvertiseWithdraw: Bool? = nil, onDemand: CloudflareContracts11.Accounts.Addressing.Prefixes.Bgp.Prefixes.Request.Update.OnDemand? = nil) {
            self.asnPrependCount = asnPrependCount
            self.autoAdvertiseWithdraw = autoAdvertiseWithdraw
            self.onDemand = onDemand
        }
    }
}

extension CloudflareContracts11.Accounts.Addressing.Prefixes.Bgp.Prefixes.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnDemand: Hashable, Sendable, JSON.Coded {
        public var advertised: Bool?

        public init(advertised: Bool? = nil) {
            self.advertised = advertised
        }
    }
}

extension CloudflareContracts11.Accounts.Addressing.Prefixes.Bgp {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Status: Status.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, prefixId: String) async throws(Cloudflare.Failure) -> Cloudflare.AddressingAdvertisedResponse
            func update(
                accountId: String,
                prefixId: String,
                _ request: CloudflareContracts11.Accounts.Addressing.Prefixes.Bgp.Status.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.AddressingAdvertisedResponse
        }
    }
}

extension CloudflareContracts11.Accounts.Addressing.Prefixes.Bgp.Status: HTTP.Interface {}

extension CloudflareContracts11.Accounts.Addressing.Prefixes.Bgp.Status.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "addressing/prefixes"
        \.prefixId
        "bgp/status"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AddressingAdvertisedResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AddressingAdvertisedResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.Addressing.Prefixes.Bgp.Status.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "addressing/prefixes"
        \.prefixId
        "bgp/status"
        HTTP.Body.json(CloudflareContracts11.Accounts.Addressing.Prefixes.Bgp.Status.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AddressingAdvertisedResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AddressingAdvertisedResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.Addressing.Prefixes.Bgp.Status {
    public enum Request {}
}

extension CloudflareContracts11.Accounts.Addressing.Prefixes.Bgp.Status.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var advertised: Bool

        public init(advertised: Bool) {
            self.advertised = advertised
        }
    }
}

extension CloudflareContracts11.Accounts.Addressing.Prefixes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bgp: Bgp.Interface, Sendable {
        public protocol Interface {
            var prefixes: CloudflareContracts11.Accounts.Addressing.Prefixes.Bgp.Prefixes { get }
            var status: CloudflareContracts11.Accounts.Addressing.Prefixes.Bgp.Status { get }
        }
    }
}

extension CloudflareContracts11.Accounts.Addressing.Prefixes.Bgp: HTTP.Interface {}

extension CloudflareContracts11.Accounts.Addressing.Prefixes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bindings: Bindings.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, prefixId: String) async throws(Cloudflare.Failure) -> CloudflareContracts11.Accounts.Addressing.Prefixes.Bindings.Reply.List
            func create(
                accountId: String,
                prefixId: String,
                _ request: CloudflareContracts11.Accounts.Addressing.Prefixes.Bindings.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts11.Accounts.Addressing.Prefixes.Bindings.Reply.Create
            func get(accountId: String, prefixId: String, bindingId: String) async throws(Cloudflare.Failure) -> CloudflareContracts11.Accounts.Addressing.Prefixes.Bindings.Reply.Get
            func delete(accountId: String, prefixId: String, bindingId: String) async throws(Cloudflare.Failure) -> Cloudflare.AddressingApiResponseCommon
        }
    }
}

extension CloudflareContracts11.Accounts.Addressing.Prefixes.Bindings: HTTP.Interface {}

extension CloudflareContracts11.Accounts.Addressing.Prefixes.Bindings.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "addressing/prefixes"
        \.prefixId
        "bindings"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts11.Accounts.Addressing.Prefixes.Bindings.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts11.Accounts.Addressing.Prefixes.Bindings.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.Addressing.Prefixes.Bindings.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "addressing/prefixes"
        \.prefixId
        "bindings"
        HTTP.Body.json(CloudflareContracts11.Accounts.Addressing.Prefixes.Bindings.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts11.Accounts.Addressing.Prefixes.Bindings.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts11.Accounts.Addressing.Prefixes.Bindings.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.Addressing.Prefixes.Bindings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "addressing/prefixes"
        \.prefixId
        "bindings"
        \.bindingId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts11.Accounts.Addressing.Prefixes.Bindings.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts11.Accounts.Addressing.Prefixes.Bindings.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.Addressing.Prefixes.Bindings.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "addressing/prefixes"
        \.prefixId
        "bindings"
        \.bindingId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AddressingApiResponseCommon.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AddressingApiResponseCommon.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.Addressing.Prefixes.Bindings {
    public enum Request {}
}

extension CloudflareContracts11.Accounts.Addressing.Prefixes.Bindings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var cidr: String
        public var serviceId: String

        public init(cidr: String, serviceId: String) {
            self.cidr = cidr
            self.serviceId = serviceId
        }
    }
}

extension CloudflareContracts11.Accounts.Addressing.Prefixes.Bindings {
    public enum Reply {}
}

extension CloudflareContracts11.Accounts.Addressing.Prefixes.Bindings.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts11.Accounts.Addressing.Prefixes.Bindings.Reply.List.Success
        public var result: [Cloudflare.AddressingServiceBinding]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.AddressingServiceBinding]? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts11.Accounts.Addressing.Prefixes.Bindings.Reply.List.Success,
            result: [Cloudflare.AddressingServiceBinding]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts11.Accounts.Addressing.Prefixes.Bindings.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts11.Accounts.Addressing.Prefixes.Bindings.Reply.Create.Success
        public var result: Cloudflare.AddressingServiceBinding?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.AddressingServiceBinding? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts11.Accounts.Addressing.Prefixes.Bindings.Reply.Create.Success,
            result: Cloudflare.AddressingServiceBinding?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts11.Accounts.Addressing.Prefixes.Bindings.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts11.Accounts.Addressing.Prefixes.Bindings.Reply.Get.Success
        public var result: Cloudflare.AddressingServiceBinding?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.AddressingServiceBinding? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts11.Accounts.Addressing.Prefixes.Bindings.Reply.Get.Success,
            result: Cloudflare.AddressingServiceBinding?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts11.Accounts.Addressing.Prefixes.Bindings.Reply.List.Success {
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

extension CloudflareContracts11.Accounts.Addressing.Prefixes.Bindings.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts11.Accounts.Addressing.Prefixes.Bindings.Reply.Create.Success {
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

extension CloudflareContracts11.Accounts.Addressing.Prefixes.Bindings.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts11.Accounts.Addressing.Prefixes.Bindings.Reply.Get.Success {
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

extension CloudflareContracts11.Accounts.Addressing.Prefixes.Bindings.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
