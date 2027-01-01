public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_13
public import Cloudflare_Types_2
public import Cloudflare_Types_7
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

extension CloudflareContracts20.Accounts.Hyperdrive {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Configs: Configs.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts20.Accounts.Hyperdrive.Configs.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts20.Accounts.Hyperdrive.Configs.Reply.List
            func create(accountId: String, _ request: Cloudflare.HyperdriveHyperdriveConfigCreate) async throws(Cloudflare.Failure) -> CloudflareContracts20.Accounts.Hyperdrive.Configs.Reply.Create
            func get(accountId: String, hyperdriveId: String) async throws(Cloudflare.Failure) -> CloudflareContracts20.Accounts.Hyperdrive.Configs.Reply.Get
            func replace(
                accountId: String,
                hyperdriveId: String,
                _ request: CloudflareContracts20.Accounts.Hyperdrive.Configs.Request.Replace
            ) async throws(Cloudflare.Failure) -> CloudflareContracts20.Accounts.Hyperdrive.Configs.Reply.Replace
            func update(
                accountId: String,
                hyperdriveId: String,
                _ request: CloudflareContracts20.Accounts.Hyperdrive.Configs.Request.Update
            ) async throws(Cloudflare.Failure) -> CloudflareContracts20.Accounts.Hyperdrive.Configs.Reply.Update
            func delete(accountId: String, hyperdriveId: String) async throws(Cloudflare.Failure) -> CloudflareContracts20.Accounts.Hyperdrive.Configs.Reply.Delete
            func restart(accountId: String, hyperdriveId: String) async throws(Cloudflare.Failure) -> CloudflareContracts20.Accounts.Hyperdrive.Configs.Reply.Restart
        }
    }
}

extension CloudflareContracts20.Accounts.Hyperdrive.Configs: HTTP.Interface {}

extension CloudflareContracts20.Accounts.Hyperdrive.Configs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "hyperdrive/configs"
        HTTP.Query.form(CloudflareContracts20.Accounts.Hyperdrive.Configs.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts20.Accounts.Hyperdrive.Configs.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts20.Accounts.Hyperdrive.Configs.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Hyperdrive.Configs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "hyperdrive/configs"
        HTTP.Body.json(Cloudflare.HyperdriveHyperdriveConfigCreate.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts20.Accounts.Hyperdrive.Configs.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts20.Accounts.Hyperdrive.Configs.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Hyperdrive.Configs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "hyperdrive/configs"
        \.hyperdriveId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts20.Accounts.Hyperdrive.Configs.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts20.Accounts.Hyperdrive.Configs.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Hyperdrive.Configs.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "hyperdrive/configs"
        \.hyperdriveId
        HTTP.Body.json(CloudflareContracts20.Accounts.Hyperdrive.Configs.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts20.Accounts.Hyperdrive.Configs.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts20.Accounts.Hyperdrive.Configs.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Hyperdrive.Configs.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "hyperdrive/configs"
        \.hyperdriveId
        HTTP.Body.json(CloudflareContracts20.Accounts.Hyperdrive.Configs.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts20.Accounts.Hyperdrive.Configs.Reply.Update.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts20.Accounts.Hyperdrive.Configs.Reply.Update.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Hyperdrive.Configs.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "hyperdrive/configs"
        \.hyperdriveId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts20.Accounts.Hyperdrive.Configs.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts20.Accounts.Hyperdrive.Configs.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Hyperdrive.Configs.Restart: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "hyperdrive/configs"
        \.hyperdriveId
        "restart"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts20.Accounts.Hyperdrive.Configs.Reply.Restart.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts20.Accounts.Hyperdrive.Configs.Reply.Restart.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Hyperdrive.Configs {
    public enum Request {}
}

extension CloudflareContracts20.Accounts.Hyperdrive.Configs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?

        public init(page: Int64? = nil, perPage: Int64? = nil) {
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts20.Accounts.Hyperdrive.Configs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var origin: Cloudflare.HyperdriveHyperdriveOriginFull
        public var caching: Cloudflare.HyperdriveHyperdriveCaching?
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var mtls: Cloudflare.HyperdriveHyperdriveMtls?
        public var originConnectionLimit: Int64?
        public var restartedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var startupOptions: [String: String]?

        public init(
            id: String,
            name: String,
            origin: Cloudflare.HyperdriveHyperdriveOriginFull,
            caching: Cloudflare.HyperdriveHyperdriveCaching? = nil,
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            mtls: Cloudflare.HyperdriveHyperdriveMtls? = nil,
            originConnectionLimit: Int64? = nil,
            restartedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            startupOptions: [String: String]? = nil
        ) {
            self.id = id
            self.name = name
            self.origin = origin
            self.caching = caching
            self.createdOn = createdOn
            self.modifiedOn = modifiedOn
            self.mtls = mtls
            self.originConnectionLimit = originConnectionLimit
            self.restartedOn = restartedOn
            self.startupOptions = startupOptions
        }
    }
}

extension CloudflareContracts20.Accounts.Hyperdrive.Configs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var caching: Cloudflare.HyperdriveHyperdriveCaching?
        public var mtls: Cloudflare.HyperdriveHyperdriveMtls?
        public var name: String?
        public var origin: CloudflareContracts20.Accounts.Hyperdrive.Configs.Request.Update.Origin?
        public var originConnectionLimit: Int64?
        public var startupOptions: [String: String]?

        public init(
            caching: Cloudflare.HyperdriveHyperdriveCaching? = nil,
            mtls: Cloudflare.HyperdriveHyperdriveMtls? = nil,
            name: String? = nil,
            origin: CloudflareContracts20.Accounts.Hyperdrive.Configs.Request.Update.Origin? = nil,
            originConnectionLimit: Int64? = nil,
            startupOptions: [String: String]? = nil
        ) {
            self.caching = caching
            self.mtls = mtls
            self.name = name
            self.origin = origin
            self.originConnectionLimit = originConnectionLimit
            self.startupOptions = startupOptions
        }
    }
}

extension CloudflareContracts20.Accounts.Hyperdrive.Configs {
    public enum Reply {}
}

extension CloudflareContracts20.Accounts.Hyperdrive.Configs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: CloudflareContracts20.Accounts.Hyperdrive.Configs.Reply.List.Success
        public var result: [Cloudflare.HyperdriveHyperdriveConfigResponse]
        public var resultInfo: Cloudflare.HyperdriveResultInfo?

        public init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: [Cloudflare.HyperdriveHyperdriveConfigResponse],
            resultInfo: Cloudflare.HyperdriveResultInfo? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: CloudflareContracts20.Accounts.Hyperdrive.Configs.Reply.List.Success,
            result: [Cloudflare.HyperdriveHyperdriveConfigResponse],
            resultInfo: Cloudflare.HyperdriveResultInfo?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts20.Accounts.Hyperdrive.Configs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: CloudflareContracts20.Accounts.Hyperdrive.Configs.Reply.Create.Success
        public var result: Cloudflare.HyperdriveHyperdriveConfigResponse

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.HyperdriveHyperdriveConfigResponse) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: CloudflareContracts20.Accounts.Hyperdrive.Configs.Reply.Create.Success,
            result: Cloudflare.HyperdriveHyperdriveConfigResponse
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts20.Accounts.Hyperdrive.Configs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: CloudflareContracts20.Accounts.Hyperdrive.Configs.Reply.Get.Success
        public var result: Cloudflare.HyperdriveHyperdriveConfigResponse

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.HyperdriveHyperdriveConfigResponse) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: CloudflareContracts20.Accounts.Hyperdrive.Configs.Reply.Get.Success,
            result: Cloudflare.HyperdriveHyperdriveConfigResponse
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts20.Accounts.Hyperdrive.Configs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: CloudflareContracts20.Accounts.Hyperdrive.Configs.Reply.Replace.Success
        public var result: Cloudflare.HyperdriveHyperdriveConfigResponse

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.HyperdriveHyperdriveConfigResponse) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: CloudflareContracts20.Accounts.Hyperdrive.Configs.Reply.Replace.Success,
            result: Cloudflare.HyperdriveHyperdriveConfigResponse
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts20.Accounts.Hyperdrive.Configs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: CloudflareContracts20.Accounts.Hyperdrive.Configs.Reply.Update.Success
        public var result: Cloudflare.HyperdriveHyperdriveConfigResponse

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.HyperdriveHyperdriveConfigResponse) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: CloudflareContracts20.Accounts.Hyperdrive.Configs.Reply.Update.Success,
            result: Cloudflare.HyperdriveHyperdriveConfigResponse
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts20.Accounts.Hyperdrive.Configs.Reply {
    @Coded(keys: .snake)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: CloudflareContracts20.Accounts.Hyperdrive.Configs.Reply.Delete.Success
        public var result: JSON?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: JSON? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], success: CloudflareContracts20.Accounts.Hyperdrive.Configs.Reply.Delete.Success, result: JSON?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts20.Accounts.Hyperdrive.Configs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Restart: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: CloudflareContracts20.Accounts.Hyperdrive.Configs.Reply.Restart.Success
        public var result: Cloudflare.HyperdriveHyperdriveConfigResponse

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.HyperdriveHyperdriveConfigResponse) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: CloudflareContracts20.Accounts.Hyperdrive.Configs.Reply.Restart.Success,
            result: Cloudflare.HyperdriveHyperdriveConfigResponse
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts20.Accounts.Hyperdrive.Configs.Reply.List.Success {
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

extension CloudflareContracts20.Accounts.Hyperdrive.Configs.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts20.Accounts.Hyperdrive.Configs.Reply.Create.Success {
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

extension CloudflareContracts20.Accounts.Hyperdrive.Configs.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts20.Accounts.Hyperdrive.Configs.Reply.Get.Success {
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

extension CloudflareContracts20.Accounts.Hyperdrive.Configs.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts20.Accounts.Hyperdrive.Configs.Reply.Replace.Success {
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

extension CloudflareContracts20.Accounts.Hyperdrive.Configs.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts20.Accounts.Hyperdrive.Configs.Request.Update.Origin.`Any` {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["host", "access_client_id", "access_client_secret"]) {
                    return .hyperdriveOverAccessOrigin(try Cloudflare.HyperdriveOverAccessOrigin.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["host", "port"]) { return .hyperdriveInternetOrigin(try Cloudflare.HyperdriveInternetOrigin.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["service_id"]) { return .hyperdriveVpcServiceOrigin(try Cloudflare.HyperdriveVpcServiceOrigin.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .hyperdriveInternetOrigin(let value): try Cloudflare.HyperdriveInternetOrigin.coder.json(value)
                case .hyperdriveOverAccessOrigin(let value): try Cloudflare.HyperdriveOverAccessOrigin.coder.json(value)
                case .hyperdriveVpcServiceOrigin(let value): try Cloudflare.HyperdriveVpcServiceOrigin.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts20.Accounts.Hyperdrive.Configs.Request.Update.Origin {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .hyperdriveHyperdriveDatabase(try Cloudflare.HyperdriveHyperdriveDatabase.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .any(try CloudflareContracts20.Accounts.Hyperdrive.Configs.Request.Update.Origin.`Any`.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .hyperdriveHyperdriveDatabase(let value): try Cloudflare.HyperdriveHyperdriveDatabase.coder.json(value)
                case .any(let value): try CloudflareContracts20.Accounts.Hyperdrive.Configs.Request.Update.Origin.`Any`.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts20.Accounts.Hyperdrive.Configs.Request.Update.Origin {
    public enum `Any`: Hashable, Sendable, JSON.Coded {
        indirect case hyperdriveInternetOrigin(Cloudflare.HyperdriveInternetOrigin)
        indirect case hyperdriveOverAccessOrigin(Cloudflare.HyperdriveOverAccessOrigin)
        indirect case hyperdriveVpcServiceOrigin(Cloudflare.HyperdriveVpcServiceOrigin)
        case other(JSON)
    }
}

extension CloudflareContracts20.Accounts.Hyperdrive.Configs.Request.Update {
    public enum Origin: Hashable, Sendable, JSON.Coded {
        indirect case hyperdriveHyperdriveDatabase(Cloudflare.HyperdriveHyperdriveDatabase)
        indirect case any(CloudflareContracts20.Accounts.Hyperdrive.Configs.Request.Update.Origin.`Any`)
        case other(JSON)
    }
}

extension CloudflareContracts20.Accounts.Hyperdrive.Configs.Reply.Update.Success {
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

extension CloudflareContracts20.Accounts.Hyperdrive.Configs.Reply.Update {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts20.Accounts.Hyperdrive.Configs.Reply.Delete.Success {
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

extension CloudflareContracts20.Accounts.Hyperdrive.Configs.Reply.Delete {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts20.Accounts.Hyperdrive.Configs.Reply.Restart.Success {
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

extension CloudflareContracts20.Accounts.Hyperdrive.Configs.Reply.Restart {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
