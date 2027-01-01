public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_13
public import Cloudflare_Types_4
public import Cloudflare_Types_7
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts42.Zones.TokenValidation {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Config: Config.Interface, Sendable {
        public protocol Interface {
            var credentials: CloudflareContracts42.Zones.TokenValidation.Config.Credentials { get }
            func list(
                zoneId: String,
                _ query: CloudflareContracts42.Zones.TokenValidation.Config.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts42.Zones.TokenValidation.Config.Reply.List
            func create(
                zoneId: String,
                _ request: CloudflareContracts42.Zones.TokenValidation.Config.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts42.Zones.TokenValidation.Config.Reply.Create
            func get(zoneId: String, configId: String) async throws(Cloudflare.Failure) -> CloudflareContracts42.Zones.TokenValidation.Config.Reply.Get
            func update(
                zoneId: String,
                configId: String,
                _ request: CloudflareContracts42.Zones.TokenValidation.Config.Request.Update
            ) async throws(Cloudflare.Failure) -> CloudflareContracts42.Zones.TokenValidation.Config.Reply.Update
            func delete(zoneId: String, configId: String) async throws(Cloudflare.Failure) -> CloudflareContracts42.Zones.TokenValidation.Config.Reply.Delete
        }
    }
}

extension CloudflareContracts42.Zones.TokenValidation.Config: HTTP.Interface {}

extension CloudflareContracts42.Zones.TokenValidation.Config.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "token_validation/config"
        HTTP.Query.form(CloudflareContracts42.Zones.TokenValidation.Config.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts42.Zones.TokenValidation.Config.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts42.Zones.TokenValidation.Config.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Zones.TokenValidation.Config.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "token_validation/config"
        HTTP.Body.json(CloudflareContracts42.Zones.TokenValidation.Config.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts42.Zones.TokenValidation.Config.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts42.Zones.TokenValidation.Config.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Zones.TokenValidation.Config.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "token_validation/config"
        \.configId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts42.Zones.TokenValidation.Config.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts42.Zones.TokenValidation.Config.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Zones.TokenValidation.Config.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/zones"
        \.zoneId
        "token_validation/config"
        \.configId
        HTTP.Body.json(CloudflareContracts42.Zones.TokenValidation.Config.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts42.Zones.TokenValidation.Config.Reply.Update.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts42.Zones.TokenValidation.Config.Reply.Update.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Zones.TokenValidation.Config.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "token_validation/config"
        \.configId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts42.Zones.TokenValidation.Config.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts42.Zones.TokenValidation.Config.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Zones.TokenValidation.Config {
    public enum Request {}
}

extension CloudflareContracts42.Zones.TokenValidation.Config.Request {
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

extension CloudflareContracts42.Zones.TokenValidation.Config.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var credentials: Cloudflare.ApiShieldCredentialsRequest
        public var description: String
        public var title: String
        public var tokenSources: [CloudflareContracts42.Zones.TokenValidation.Config.Request.Create.TokenSources]
        public let tokenType: CloudflareContracts42.Zones.TokenValidation.Config.Request.Create.TokenType

        public init(
            credentials: Cloudflare.ApiShieldCredentialsRequest,
            description: String,
            title: String,
            tokenSources: [CloudflareContracts42.Zones.TokenValidation.Config.Request.Create.TokenSources]
        ) {
            self.credentials = credentials
            self.description = description
            self.title = title
            self.tokenSources = tokenSources
            self.tokenType = .jwt
        }

        private init(
            credentials: Cloudflare.ApiShieldCredentialsRequest,
            description: String,
            title: String,
            tokenSources: [CloudflareContracts42.Zones.TokenValidation.Config.Request.Create.TokenSources],
            tokenType: CloudflareContracts42.Zones.TokenValidation.Config.Request.Create.TokenType
        ) {
            self.credentials = credentials
            self.description = description
            self.title = title
            self.tokenSources = tokenSources
            self.tokenType = tokenType
        }
    }
}

extension CloudflareContracts42.Zones.TokenValidation.Config.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var title: String?
        public var tokenSources: [CloudflareContracts42.Zones.TokenValidation.Config.Request.Update.TokenSources]?

        public init(description: String? = nil, title: String? = nil, tokenSources: [CloudflareContracts42.Zones.TokenValidation.Config.Request.Update.TokenSources]? = nil) {
            self.description = description
            self.title = title
            self.tokenSources = tokenSources
        }
    }
}

extension CloudflareContracts42.Zones.TokenValidation.Config {
    public enum Reply {}
}

extension CloudflareContracts42.Zones.TokenValidation.Config.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts42.Zones.TokenValidation.Config.Reply.List.Success
        public var result: [Cloudflare.ApiShieldTokenConfiguration]
        public var resultInfo: Cloudflare.ResultInfo?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.ApiShieldTokenConfiguration], resultInfo: Cloudflare.ResultInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts42.Zones.TokenValidation.Config.Reply.List.Success,
            result: [Cloudflare.ApiShieldTokenConfiguration],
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

extension CloudflareContracts42.Zones.TokenValidation.Config.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts42.Zones.TokenValidation.Config.Reply.Create.Success
        public var result: Cloudflare.ApiShieldTokenConfiguration

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.ApiShieldTokenConfiguration) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts42.Zones.TokenValidation.Config.Reply.Create.Success,
            result: Cloudflare.ApiShieldTokenConfiguration
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts42.Zones.TokenValidation.Config.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts42.Zones.TokenValidation.Config.Reply.Get.Success
        public var result: Cloudflare.ApiShieldTokenConfiguration

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.ApiShieldTokenConfiguration) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts42.Zones.TokenValidation.Config.Reply.Get.Success,
            result: Cloudflare.ApiShieldTokenConfiguration
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts42.Zones.TokenValidation.Config.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts42.Zones.TokenValidation.Config.Reply.Update.Success
        public var result: CloudflareContracts42.Zones.TokenValidation.Config.Reply.Update.Result

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: CloudflareContracts42.Zones.TokenValidation.Config.Reply.Update.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts42.Zones.TokenValidation.Config.Reply.Update.Success,
            result: CloudflareContracts42.Zones.TokenValidation.Config.Reply.Update.Result
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts42.Zones.TokenValidation.Config.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts42.Zones.TokenValidation.Config.Reply.Delete.Success
        public var result: CloudflareContracts42.Zones.TokenValidation.Config.Reply.Delete.Result

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: CloudflareContracts42.Zones.TokenValidation.Config.Reply.Delete.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts42.Zones.TokenValidation.Config.Reply.Delete.Success,
            result: CloudflareContracts42.Zones.TokenValidation.Config.Reply.Delete.Result
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts42.Zones.TokenValidation.Config.Reply.List.Success {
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

extension CloudflareContracts42.Zones.TokenValidation.Config.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts42.Zones.TokenValidation.Config.Request.Create.TokenSources {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .apiShieldHeader(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .apiShieldCookie(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .apiShieldHeader(let value): try String.coder.json(value)
                case .apiShieldCookie(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts42.Zones.TokenValidation.Config.Request.Create.TokenType {
    public var description: String { rawValue }
}

extension CloudflareContracts42.Zones.TokenValidation.Config.Request.Create {
    public enum TokenSources: Hashable, Sendable, JSON.Coded {
        indirect case apiShieldHeader(String)
        indirect case apiShieldCookie(String)
        case other(JSON)
    }
}

extension CloudflareContracts42.Zones.TokenValidation.Config.Request.Create {
    public enum TokenType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case jwt = "JWT"
    }
}

extension CloudflareContracts42.Zones.TokenValidation.Config.Reply.Create.Success {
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

extension CloudflareContracts42.Zones.TokenValidation.Config.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts42.Zones.TokenValidation.Config.Reply.Get.Success {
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

extension CloudflareContracts42.Zones.TokenValidation.Config.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts42.Zones.TokenValidation.Config.Request.Update.TokenSources {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .apiShieldHeader(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .apiShieldCookie(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .apiShieldHeader(let value): try String.coder.json(value)
                case .apiShieldCookie(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts42.Zones.TokenValidation.Config.Request.Update {
    public enum TokenSources: Hashable, Sendable, JSON.Coded {
        indirect case apiShieldHeader(String)
        indirect case apiShieldCookie(String)
        case other(JSON)
    }
}

extension CloudflareContracts42.Zones.TokenValidation.Config.Reply.Update.Success {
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

extension CloudflareContracts42.Zones.TokenValidation.Config.Reply.Update.Result.TokenSources {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .apiShieldHeader(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .apiShieldCookie(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .apiShieldHeader(let value): try String.coder.json(value)
                case .apiShieldCookie(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts42.Zones.TokenValidation.Config.Reply.Update.Result {
    public enum TokenSources: Hashable, Sendable, JSON.Coded {
        indirect case apiShieldHeader(String)
        indirect case apiShieldCookie(String)
        case other(JSON)
    }
}

extension CloudflareContracts42.Zones.TokenValidation.Config.Reply.Update {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts42.Zones.TokenValidation.Config.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var id: String?
        public var title: String?
        public var tokenSources: [CloudflareContracts42.Zones.TokenValidation.Config.Reply.Update.Result.TokenSources]?

        public init(description: String? = nil, id: String? = nil, title: String? = nil, tokenSources: [CloudflareContracts42.Zones.TokenValidation.Config.Reply.Update.Result.TokenSources]? = nil) {
            self.description = description
            self.id = id
            self.title = title
            self.tokenSources = tokenSources
        }
    }
}

extension CloudflareContracts42.Zones.TokenValidation.Config.Reply.Delete.Success {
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

extension CloudflareContracts42.Zones.TokenValidation.Config.Reply.Delete {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts42.Zones.TokenValidation.Config.Reply.Delete {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}
