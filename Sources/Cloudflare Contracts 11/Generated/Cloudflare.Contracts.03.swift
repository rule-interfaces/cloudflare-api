public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_4
public import Cloudflare_Types_7
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts11.Accounts.Addressing.Prefixes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Delegations: Delegations.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, prefixId: String) async throws(Cloudflare.Failure) -> Cloudflare.AddressingResponseCollection2
            func create(
                accountId: String,
                prefixId: String,
                _ request: CloudflareContracts11.Accounts.Addressing.Prefixes.Delegations.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.AddressingSingleResponse2
            func delete(accountId: String, prefixId: String, delegationId: String) async throws(Cloudflare.Failure) -> Cloudflare.AddressingIdResponse
        }
    }
}

extension CloudflareContracts11.Accounts.Addressing.Prefixes.Delegations: HTTP.Interface {}

extension CloudflareContracts11.Accounts.Addressing.Prefixes.Delegations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "addressing/prefixes"
        \.prefixId
        "delegations"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AddressingResponseCollection2.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AddressingResponseCollection2.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.Addressing.Prefixes.Delegations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "addressing/prefixes"
        \.prefixId
        "delegations"
        HTTP.Body.json(CloudflareContracts11.Accounts.Addressing.Prefixes.Delegations.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AddressingSingleResponse2.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AddressingSingleResponse2.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.Addressing.Prefixes.Delegations.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "addressing/prefixes"
        \.prefixId
        "delegations"
        \.delegationId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AddressingIdResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AddressingIdResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.Addressing.Prefixes.Delegations {
    public enum Request {}
}

extension CloudflareContracts11.Accounts.Addressing.Prefixes.Delegations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var cidr: String
        public var delegatedAccountId: String

        public init(cidr: String, delegatedAccountId: String) {
            self.cidr = cidr
            self.delegatedAccountId = delegatedAccountId
        }
    }
}

extension CloudflareContracts11.Accounts.Addressing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Prefixes: Prefixes.Interface, Sendable {
        public protocol Interface {
            var bgp: CloudflareContracts11.Accounts.Addressing.Prefixes.Bgp { get }
            var bindings: CloudflareContracts11.Accounts.Addressing.Prefixes.Bindings { get }
            var delegations: CloudflareContracts11.Accounts.Addressing.Prefixes.Delegations { get }
            func list(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.AddressingResponseCollection
            func create(accountId: String, _ request: CloudflareContracts11.Accounts.Addressing.Prefixes.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.AddressingSingleResponse
            func get(accountId: String, prefixId: String) async throws(Cloudflare.Failure) -> Cloudflare.AddressingSingleResponse
            func update(
                accountId: String,
                prefixId: String,
                _ request: CloudflareContracts11.Accounts.Addressing.Prefixes.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.AddressingSingleResponse
            func delete(accountId: String, prefixId: String) async throws(Cloudflare.Failure) -> Cloudflare.AddressingApiResponseSingle
            func validate(accountId: String, prefixId: String) async throws(Cloudflare.Failure) -> Cloudflare.AddressingSingleResponse
        }
    }
}

extension CloudflareContracts11.Accounts.Addressing.Prefixes: HTTP.Interface {}

extension CloudflareContracts11.Accounts.Addressing.Prefixes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "addressing/prefixes"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AddressingResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AddressingResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.Addressing.Prefixes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "addressing/prefixes"
        HTTP.Body.json(CloudflareContracts11.Accounts.Addressing.Prefixes.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AddressingSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AddressingSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.Addressing.Prefixes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "addressing/prefixes"
        \.prefixId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AddressingSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AddressingSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.Addressing.Prefixes.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "addressing/prefixes"
        \.prefixId
        HTTP.Body.json(CloudflareContracts11.Accounts.Addressing.Prefixes.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AddressingSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AddressingSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.Addressing.Prefixes.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "addressing/prefixes"
        \.prefixId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AddressingApiResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AddressingApiResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.Addressing.Prefixes.Validate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "addressing/prefixes"
        \.prefixId
        "validate"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AddressingSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AddressingSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.Addressing.Prefixes {
    public enum Request {}
}

extension CloudflareContracts11.Accounts.Addressing.Prefixes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var asn: Int64
        public var cidr: String
        public var delegateLoaCreation: Bool?
        public var description: String?
        public var loaDocumentId: String?

        public init(asn: Int64, cidr: String, delegateLoaCreation: Bool? = nil, description: String? = nil, loaDocumentId: String? = nil) {
            self.asn = asn
            self.cidr = cidr
            self.delegateLoaCreation = delegateLoaCreation
            self.description = description
            self.loaDocumentId = loaDocumentId
        }
    }
}

extension CloudflareContracts11.Accounts.Addressing.Prefixes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var description: String

        public init(description: String) {
            self.description = description
        }
    }
}

extension CloudflareContracts11.Accounts.Addressing.RegionalHostnames {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Regions: Regions.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String) async throws(Cloudflare.Failure) -> CloudflareContracts11.Accounts.Addressing.RegionalHostnames.Regions.Reply.List
        }
    }
}

extension CloudflareContracts11.Accounts.Addressing.RegionalHostnames.Regions: HTTP.Interface {}

extension CloudflareContracts11.Accounts.Addressing.RegionalHostnames.Regions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "addressing/regional_hostnames/regions"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts11.Accounts.Addressing.RegionalHostnames.Regions.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts11.Accounts.Addressing.RegionalHostnames.Regions.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.Addressing.RegionalHostnames.Regions {
    public enum Reply {}
}

extension CloudflareContracts11.Accounts.Addressing.RegionalHostnames.Regions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts11.Accounts.Addressing.RegionalHostnames.Regions.Reply.List.Success
        public var resultInfo: Cloudflare.ResultInfo?
        public var result: [CloudflareContracts11.Accounts.Addressing.RegionalHostnames.Regions.Reply.List.Result]?

        public init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            resultInfo: Cloudflare.ResultInfo? = nil,
            result: [CloudflareContracts11.Accounts.Addressing.RegionalHostnames.Regions.Reply.List.Result]? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts11.Accounts.Addressing.RegionalHostnames.Regions.Reply.List.Success,
            resultInfo: Cloudflare.ResultInfo?,
            result: [CloudflareContracts11.Accounts.Addressing.RegionalHostnames.Regions.Reply.List.Result]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension CloudflareContracts11.Accounts.Addressing.RegionalHostnames.Regions.Reply.List.Success {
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

extension CloudflareContracts11.Accounts.Addressing.RegionalHostnames.Regions.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts11.Accounts.Addressing.RegionalHostnames.Regions.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var key: String?
        public var label: String?

        public init(key: String? = nil, label: String? = nil) {
            self.key = key
            self.label = label
        }
    }
}

extension CloudflareContracts11.Accounts.Addressing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RegionalHostnames: RegionalHostnames.Interface, Sendable {
        public protocol Interface {
            var regions: CloudflareContracts11.Accounts.Addressing.RegionalHostnames.Regions { get }
        }
    }
}

extension CloudflareContracts11.Accounts.Addressing.RegionalHostnames: HTTP.Interface {}

extension CloudflareContracts11.Accounts.Addressing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Services: Services.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String) async throws(Cloudflare.Failure) -> CloudflareContracts11.Accounts.Addressing.Services.Reply.List
        }
    }
}

extension CloudflareContracts11.Accounts.Addressing.Services: HTTP.Interface {}

extension CloudflareContracts11.Accounts.Addressing.Services.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "addressing/services"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts11.Accounts.Addressing.Services.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts11.Accounts.Addressing.Services.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.Addressing.Services {
    public enum Reply {}
}

extension CloudflareContracts11.Accounts.Addressing.Services.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts11.Accounts.Addressing.Services.Reply.List.Success
        public var result: [CloudflareContracts11.Accounts.Addressing.Services.Reply.List.Result]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [CloudflareContracts11.Accounts.Addressing.Services.Reply.List.Result]? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts11.Accounts.Addressing.Services.Reply.List.Success,
            result: [CloudflareContracts11.Accounts.Addressing.Services.Reply.List.Result]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts11.Accounts.Addressing.Services.Reply.List.Success {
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

extension CloudflareContracts11.Accounts.Addressing.Services.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts11.Accounts.Addressing.Services.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?

        public init(id: String? = nil, name: String? = nil) {
            self.id = id
            self.name = name
        }
    }
}

extension CloudflareContracts11.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Addressing: Addressing.Interface, Sendable {
        public protocol Interface {
            var addressMaps: CloudflareContracts11.Accounts.Addressing.AddressMaps { get }
            var leases: CloudflareContracts11.Accounts.Addressing.Leases { get }
            var loaDocuments: CloudflareContracts11.Accounts.Addressing.LoaDocuments { get }
            var prefixes: CloudflareContracts11.Accounts.Addressing.Prefixes { get }
            var regionalHostnames: CloudflareContracts11.Accounts.Addressing.RegionalHostnames { get }
            var services: CloudflareContracts11.Accounts.Addressing.Services { get }
        }
    }
}

extension CloudflareContracts11.Accounts.Addressing: HTTP.Interface {}
