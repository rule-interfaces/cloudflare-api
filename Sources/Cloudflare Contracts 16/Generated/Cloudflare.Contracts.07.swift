public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_14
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

extension CloudflareContracts16.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Cni: Cni.Interface, Sendable {
        public protocol Interface {
            var cnis: CloudflareContracts16.Accounts.Cni.Cnis { get }
            var interconnects: CloudflareContracts16.Accounts.Cni.Interconnects { get }
            var settings: CloudflareContracts16.Accounts.Cni.Settings { get }
            var slots: CloudflareContracts16.Accounts.Cni.Slots { get }
        }
    }
}

extension CloudflareContracts16.Accounts.Cni: HTTP.Interface {}

extension CloudflareContracts16.Accounts.Connectivity.Directory {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Services: Services.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts16.Accounts.Connectivity.Directory.Services.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts16.Accounts.Connectivity.Directory.Services.Reply.List
            func create(accountId: String, _ request: Cloudflare.InfraServiceConfig) async throws(Cloudflare.Failure) -> CloudflareContracts16.Accounts.Connectivity.Directory.Services.Reply.Create
            func get(accountId: String, serviceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> CloudflareContracts16.Accounts.Connectivity.Directory.Services.Reply.Get
            func replace(
                accountId: String,
                serviceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: Cloudflare.InfraServiceConfig
            ) async throws(Cloudflare.Failure) -> CloudflareContracts16.Accounts.Connectivity.Directory.Services.Reply.Replace
            func delete(accountId: String, serviceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure)
        }
    }
}

extension CloudflareContracts16.Accounts.Connectivity.Directory.Services: HTTP.Interface {}

extension CloudflareContracts16.Accounts.Connectivity.Directory.Services.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "connectivity/directory/services"
        HTTP.Query.form(CloudflareContracts16.Accounts.Connectivity.Directory.Services.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts16.Accounts.Connectivity.Directory.Services.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts16.Accounts.Connectivity.Directory.Services.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts16.Accounts.Connectivity.Directory.Services.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "connectivity/directory/services"
        HTTP.Body.json(Cloudflare.InfraServiceConfig.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts16.Accounts.Connectivity.Directory.Services.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts16.Accounts.Connectivity.Directory.Services.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts16.Accounts.Connectivity.Directory.Services.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "connectivity/directory/services"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts16.Accounts.Connectivity.Directory.Services.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts16.Accounts.Connectivity.Directory.Services.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts16.Accounts.Connectivity.Directory.Services.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "connectivity/directory/services"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(Cloudflare.InfraServiceConfig.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts16.Accounts.Connectivity.Directory.Services.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts16.Accounts.Connectivity.Directory.Services.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts16.Accounts.Connectivity.Directory.Services.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "connectivity/directory/services"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension CloudflareContracts16.Accounts.Connectivity.Directory.Services {
    public enum Request {}
}

extension CloudflareContracts16.Accounts.Connectivity.Directory.Services.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var type: CloudflareContracts16.Accounts.Connectivity.Directory.Services.Request.ListQuery.TypeValue?
        public var page: Int32?
        public var perPage: Int32?

        public init(type: CloudflareContracts16.Accounts.Connectivity.Directory.Services.Request.ListQuery.TypeValue? = nil, page: Int32? = nil, perPage: Int32? = nil) {
            self.type = type
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts16.Accounts.Connectivity.Directory.Services {
    public enum Reply {}
}

extension CloudflareContracts16.Accounts.Connectivity.Directory.Services.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts16.Accounts.Connectivity.Directory.Services.Reply.List.Success
        public var resultInfo: Cloudflare.ResultInfo?
        public var result: [Cloudflare.InfraServiceConfig]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.ResultInfo? = nil, result: [Cloudflare.InfraServiceConfig]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts16.Accounts.Connectivity.Directory.Services.Reply.List.Success,
            resultInfo: Cloudflare.ResultInfo?,
            result: [Cloudflare.InfraServiceConfig]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension CloudflareContracts16.Accounts.Connectivity.Directory.Services.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts16.Accounts.Connectivity.Directory.Services.Reply.Create.Success
        public var result: Cloudflare.InfraServiceConfig?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.InfraServiceConfig? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts16.Accounts.Connectivity.Directory.Services.Reply.Create.Success,
            result: Cloudflare.InfraServiceConfig?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts16.Accounts.Connectivity.Directory.Services.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts16.Accounts.Connectivity.Directory.Services.Reply.Get.Success
        public var result: Cloudflare.InfraServiceConfig?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.InfraServiceConfig? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts16.Accounts.Connectivity.Directory.Services.Reply.Get.Success,
            result: Cloudflare.InfraServiceConfig?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts16.Accounts.Connectivity.Directory.Services.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts16.Accounts.Connectivity.Directory.Services.Reply.Replace.Success
        public var result: Cloudflare.InfraServiceConfig?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.InfraServiceConfig? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts16.Accounts.Connectivity.Directory.Services.Reply.Replace.Success,
            result: Cloudflare.InfraServiceConfig?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts16.Accounts.Connectivity.Directory.Services.Request.ListQuery.TypeValue {
    public var description: String { rawValue }
}

extension CloudflareContracts16.Accounts.Connectivity.Directory.Services.Request.ListQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case tcp
        case http
    }
}

extension CloudflareContracts16.Accounts.Connectivity.Directory.Services.Reply.List.Success {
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

extension CloudflareContracts16.Accounts.Connectivity.Directory.Services.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts16.Accounts.Connectivity.Directory.Services.Reply.Create.Success {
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

extension CloudflareContracts16.Accounts.Connectivity.Directory.Services.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts16.Accounts.Connectivity.Directory.Services.Reply.Get.Success {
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

extension CloudflareContracts16.Accounts.Connectivity.Directory.Services.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts16.Accounts.Connectivity.Directory.Services.Reply.Replace.Success {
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

extension CloudflareContracts16.Accounts.Connectivity.Directory.Services.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
