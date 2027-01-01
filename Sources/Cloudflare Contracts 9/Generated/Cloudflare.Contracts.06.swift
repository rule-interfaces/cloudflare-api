public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_4
public import Cloudflare_Types_5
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

extension CloudflareContracts9.Accounts.Workers.Dispatch {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Namespaces: Namespaces.Interface, Sendable {
        public protocol Interface {
            var scripts: CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Scripts { get }
            func list(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.WorkersNamespaceListResponse
            func create(
                accountId: String,
                _ request: CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.WorkersNamespaceSingleResponse
            func get(accountId: String, dispatchNamespace: String) async throws(Cloudflare.Failure) -> Cloudflare.WorkersNamespaceSingleResponse
            func replace(
                accountId: String,
                dispatchNamespace: String,
                _ request: CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.WorkersNamespaceSingleResponse
            func update(
                accountId: String,
                dispatchNamespace: String,
                _ request: CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.WorkersNamespaceSingleResponse
            func delete(accountId: String, dispatchNamespace: String) async throws(Cloudflare.Failure) -> Cloudflare.WorkersApiResponseNullResult
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces: HTTP.Interface {}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "workers/dispatch/namespaces"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WorkersNamespaceListResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WorkersNamespaceListResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "workers/dispatch/namespaces"
        HTTP.Body.json(CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WorkersNamespaceSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WorkersNamespaceSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "workers/dispatch/namespaces"
        \.dispatchNamespace
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WorkersNamespaceSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WorkersNamespaceSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "workers/dispatch/namespaces"
        \.dispatchNamespace
        HTTP.Body.json(CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WorkersNamespaceSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WorkersNamespaceSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "workers/dispatch/namespaces"
        \.dispatchNamespace
        HTTP.Body.json(CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WorkersNamespaceSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WorkersNamespaceSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "workers/dispatch/namespaces"
        \.dispatchNamespace
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WorkersApiResponseNullResult.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WorkersApiResponseNullResult.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces {
    public enum Request {}
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var trustedWorkers: Bool?

        public init(name: String? = nil, trustedWorkers: Bool? = nil) {
            self.name = name
            self.trustedWorkers = trustedWorkers
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var trustedWorkers: Bool?

        public init(name: String? = nil, trustedWorkers: Bool? = nil) {
            self.name = name
            self.trustedWorkers = trustedWorkers
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var trustedWorkers: Bool?

        public init(name: String? = nil, trustedWorkers: Bool? = nil) {
            self.name = name
            self.trustedWorkers = trustedWorkers
        }
    }
}

extension CloudflareContracts9.Accounts.Workers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Dispatch: Dispatch.Interface, Sendable {
        public protocol Interface {
            var namespaces: CloudflareContracts9.Accounts.Workers.Dispatch.Namespaces { get }
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Dispatch: HTTP.Interface {}

extension CloudflareContracts9.Accounts.Workers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Domains: Domains.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts9.Accounts.Workers.Domains.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.Domains.Reply.List
            func replace(
                accountId: String,
                _ request: CloudflareContracts9.Accounts.Workers.Domains.Request.Replace
            ) async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.Domains.Reply.Replace
            func get(accountId: String, domainId: String) async throws(Cloudflare.Failure) -> CloudflareContracts9.Accounts.Workers.Domains.Reply.Get
            func delete(accountId: String, domainId: String) async throws(Cloudflare.Failure) -> Cloudflare.WorkersApiResponseCommon
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Domains: HTTP.Interface {}

extension CloudflareContracts9.Accounts.Workers.Domains.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "workers/domains"
        HTTP.Query.form(CloudflareContracts9.Accounts.Workers.Domains.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts9.Accounts.Workers.Domains.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts9.Accounts.Workers.Domains.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Workers.Domains.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "workers/domains"
        HTTP.Body.json(CloudflareContracts9.Accounts.Workers.Domains.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts9.Accounts.Workers.Domains.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts9.Accounts.Workers.Domains.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Workers.Domains.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "workers/domains"
        \.domainId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts9.Accounts.Workers.Domains.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts9.Accounts.Workers.Domains.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Workers.Domains.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "workers/domains"
        \.domainId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WorkersApiResponseCommon.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WorkersApiResponseCommon.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts9.Accounts.Workers.Domains {
    public enum Request {}
}

extension CloudflareContracts9.Accounts.Workers.Domains.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var zoneId: String?
        public var zoneName: String?
        public var service: String?
        public var hostname: String?
        public var environment: String?
        public var previewsEnabled: Bool?
        public var enabled: Bool?

        public init(zoneId: String? = nil, zoneName: String? = nil, service: String? = nil, hostname: String? = nil, environment: String? = nil, previewsEnabled: Bool? = nil, enabled: Bool? = nil) {
            self.zoneId = zoneId
            self.zoneName = zoneName
            self.service = service
            self.hostname = hostname
            self.environment = environment
            self.previewsEnabled = previewsEnabled
            self.enabled = enabled
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Domains.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var certId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var enabled: Bool
        public var environment: String
        public var hostname: String
        public var id: String
        public var previewsEnabled: Bool
        public var service: String
        public var zoneId: String
        public var zoneName: String

        public init(
            certId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            enabled: Bool,
            environment: String,
            hostname: String,
            id: String,
            previewsEnabled: Bool,
            service: String,
            zoneId: String,
            zoneName: String
        ) {
            self.certId = certId
            self.enabled = enabled
            self.environment = environment
            self.hostname = hostname
            self.id = id
            self.previewsEnabled = previewsEnabled
            self.service = service
            self.zoneId = zoneId
            self.zoneName = zoneName
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Domains {
    public enum Reply {}
}

extension CloudflareContracts9.Accounts.Workers.Domains.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts9.Accounts.Workers.Domains.Reply.List.Success
        public var result: [Cloudflare.WorkersDomain]
        public var resultInfo: Cloudflare.ResultInfo?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.WorkersDomain], resultInfo: Cloudflare.ResultInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts9.Accounts.Workers.Domains.Reply.List.Success,
            result: [Cloudflare.WorkersDomain],
            resultInfo: Cloudflare.ResultInfo?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Domains.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts9.Accounts.Workers.Domains.Reply.Replace.Success
        public var result: Cloudflare.WorkersDomain

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.WorkersDomain) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: CloudflareContracts9.Accounts.Workers.Domains.Reply.Replace.Success, result: Cloudflare.WorkersDomain) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Domains.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts9.Accounts.Workers.Domains.Reply.Get.Success
        public var result: Cloudflare.WorkersDomain

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.WorkersDomain) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: CloudflareContracts9.Accounts.Workers.Domains.Reply.Get.Success, result: Cloudflare.WorkersDomain) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts9.Accounts.Workers.Domains.Reply.List.Success {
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

extension CloudflareContracts9.Accounts.Workers.Domains.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts9.Accounts.Workers.Domains.Reply.Replace.Success {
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

extension CloudflareContracts9.Accounts.Workers.Domains.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts9.Accounts.Workers.Domains.Reply.Get.Success {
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

extension CloudflareContracts9.Accounts.Workers.Domains.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
