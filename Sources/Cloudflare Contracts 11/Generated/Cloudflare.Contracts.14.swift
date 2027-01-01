public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_4
public import Cloudflare_Types_6
import Coder_Macros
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

extension CloudflareContracts11.Accounts.AiGateway.Gateways {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ProviderConfigs: ProviderConfigs.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                gatewayId: String,
                _ query: CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Reply.List
            func create(
                accountId: String,
                gatewayId: String,
                _ request: CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Request.CreateBody
            ) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigCreateProvidersReply
            func get(accountId: String, gatewayId: String, id: String) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigCreateProvidersReply
            func replace(
                accountId: String,
                gatewayId: String,
                id: String,
                _ request: CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigCreateProvidersReply
            func delete(accountId: String, gatewayId: String, id: String) async throws(Cloudflare.Failure) -> Cloudflare.AigConfigCreateProvidersReply
            func test(
                accountId: String,
                gatewayId: String,
                id: String,
                _ request: CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Request.Test
            ) async throws(Cloudflare.Failure) -> CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Reply.Test
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs: HTTP.Interface {}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "ai-gateway/gateways"
        \.gatewayId
        "provider_configs"
        HTTP.Query.form(CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "ai-gateway/gateways"
        \.gatewayId
        "provider_configs"
        HTTP.Body.json(CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Request.CreateBody.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AigConfigCreateProvidersReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AigConfigCreateProvidersReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "ai-gateway/gateways"
        \.gatewayId
        "provider_configs"
        \.id
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AigConfigCreateProvidersReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AigConfigCreateProvidersReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "ai-gateway/gateways"
        \.gatewayId
        "provider_configs"
        \.id
        HTTP.Body.json(CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AigConfigCreateProvidersReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AigConfigCreateProvidersReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "ai-gateway/gateways"
        \.gatewayId
        "provider_configs"
        \.id
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AigConfigCreateProvidersReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AigConfigCreateProvidersReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Test: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "ai-gateway/gateways"
        \.gatewayId
        "provider_configs"
        \.id
        "test"
        HTTP.Body.json(CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Request.Test.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Reply.Test.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Reply.Test.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs {
    public enum Request {}
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Request {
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

extension CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Request {
    public enum CreateBody: Hashable, Sendable, JSON.Coded {
        indirect case iamRole(CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Request.CreateBody.IamRole)
        indirect case storedKey(CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Request.CreateBody.StoredKey)
        case other(JSON)
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var awsRole: CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Request.Replace.AwsRole?
        public var secret: String?

        public init(awsRole: CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Request.Replace.AwsRole? = nil, secret: String? = nil) {
            self.awsRole = awsRole
            self.secret = secret
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Test: Hashable, Sendable, JSON.Coded {

        public init() {
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs {
    public enum Reply {}
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var result: [Cloudflare.Result19]
        public var success: Bool

        public init(result: [Cloudflare.Result19], success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Test: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Reply.Test.Result
        public var success: Bool

        public init(result: CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Reply.Test.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Request.CreateBody.IamRole.AwsRole.SourceIdentity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "uuid": .uuid
            case "email": .email
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .uuid: "uuid"
        case .email: "email"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Request.CreateBody.IamRole.AwsRole {
    public enum SourceIdentity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case uuid
        case email
        case other(String)
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Request.CreateBody.IamRole.ProviderSlug {
    public var description: String { rawValue }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Request.CreateBody.IamRole {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AwsRole: Hashable, Sendable, JSON.Coded {
        public var roleArn: String
        public var stsRegion: String
        public var identityTracking: Bool?
        public var sourceIdentity: CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Request.CreateBody.IamRole.AwsRole.SourceIdentity?

        public init(
            roleArn: String,
            stsRegion: String,
            identityTracking: Bool? = nil,
            sourceIdentity: CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Request.CreateBody.IamRole.AwsRole.SourceIdentity? = nil
        ) {
            self.roleArn = roleArn
            self.stsRegion = stsRegion
            self.identityTracking = identityTracking
            self.sourceIdentity = sourceIdentity
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Request.CreateBody.IamRole {
    public enum ProviderSlug: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case awsBedrock = "aws-bedrock"
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Request.CreateBody.StoredKey: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "alias": alias as Any,
                "defaultConfig": defaultConfig as Any,
                "providerSlug": providerSlug as Any,
                "rateLimit": rateLimit as Any,
                "rateLimitPeriod": rateLimitPeriod as Any,
                "secret": secret.map { _ in "hidden" } as Any,
                "secretId": secretId as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Request.CreateBody {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["provider_slug"] == .string("aws-bedrock") {
                    return .iamRole(try CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Request.CreateBody.IamRole.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["provider_slug", "default_config", "alias"]) {
                    return .storedKey(try CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Request.CreateBody.StoredKey.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .iamRole(let value): try CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Request.CreateBody.IamRole.coder.json(value)
                case .storedKey(let value): try CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Request.CreateBody.StoredKey.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Request.CreateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamRole: Hashable, Sendable, JSON.Coded {
        public var alias: String
        public var awsRole: CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Request.CreateBody.IamRole.AwsRole
        public var defaultConfig: Bool
        public let providerSlug: CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Request.CreateBody.IamRole.ProviderSlug
        public var rateLimit: Int64?
        public var rateLimitPeriod: Int64?

        public init(
            alias: String,
            awsRole: CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Request.CreateBody.IamRole.AwsRole,
            defaultConfig: Bool,
            rateLimit: Int64? = nil,
            rateLimitPeriod: Int64? = nil
        ) {
            self.alias = alias
            self.awsRole = awsRole
            self.defaultConfig = defaultConfig
            self.rateLimit = rateLimit
            self.rateLimitPeriod = rateLimitPeriod
            self.providerSlug = .awsBedrock
        }

        private init(
            alias: String,
            awsRole: CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Request.CreateBody.IamRole.AwsRole,
            defaultConfig: Bool,
            providerSlug: CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Request.CreateBody.IamRole.ProviderSlug,
            rateLimit: Int64?,
            rateLimitPeriod: Int64?
        ) {
            self.alias = alias
            self.awsRole = awsRole
            self.defaultConfig = defaultConfig
            self.providerSlug = providerSlug
            self.rateLimit = rateLimit
            self.rateLimitPeriod = rateLimitPeriod
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Request.CreateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StoredKey: Hashable, Sendable, JSON.Coded {
        public var alias: String
        public var defaultConfig: Bool
        public var providerSlug: String
        public var rateLimit: Int64?
        public var rateLimitPeriod: Int64?
        public var secret: String?
        public var secretId: String?

        public init(alias: String, defaultConfig: Bool, providerSlug: String, rateLimit: Int64? = nil, rateLimitPeriod: Int64? = nil, secret: String? = nil, secretId: String? = nil) {
            self.alias = alias
            self.defaultConfig = defaultConfig
            self.providerSlug = providerSlug
            self.rateLimit = rateLimit
            self.rateLimitPeriod = rateLimitPeriod
            self.secret = secret
            self.secretId = secretId
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Request.Replace.AwsRole.SourceIdentity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "uuid": .uuid
            case "email": .email
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .uuid: "uuid"
        case .email: "email"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Request.Replace.AwsRole {
    public enum SourceIdentity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case uuid
        case email
        case other(String)
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AwsRole: Hashable, Sendable, JSON.Coded {
        public var identityTracking: Bool?
        public var roleArn: String?
        public var sourceIdentity: CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Request.Replace.AwsRole.SourceIdentity?
        public var stsRegion: String?

        public init(
            identityTracking: Bool? = nil,
            roleArn: String? = nil,
            sourceIdentity: CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Request.Replace.AwsRole.SourceIdentity? = nil,
            stsRegion: String? = nil
        ) {
            self.identityTracking = identityTracking
            self.roleArn = roleArn
            self.sourceIdentity = sourceIdentity
            self.stsRegion = stsRegion
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Request.Replace: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "awsRole": awsRole as Any,
                "secret": secret.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Reply.Test.Result.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unsupported_provider": .unsupportedProvider
            case "missing_secret": .missingSecret
            case "provider_error": .providerError
            case "permission_denied": .permissionDenied
            case "request_failed": .requestFailed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unsupportedProvider: "unsupported_provider"
        case .missingSecret: "missing_secret"
        case .providerError: "provider_error"
        case .permissionDenied: "permission_denied"
        case .requestFailed: "request_failed"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Reply.Test.Result.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "valid": .valid
            case "invalid": .invalid
            case "error": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .valid: "valid"
        case .invalid: "invalid"
        case .error: "error"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Reply.Test.Result {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unsupportedProvider
        case missingSecret
        case providerError
        case permissionDenied
        case requestFailed
        case other(String)
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Reply.Test.Result {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case valid
        case invalid
        case error
        case other(String)
    }
}

extension CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Reply.Test {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        @Named("providerSlug")
        public var providerSlug: String
        public var status: CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Reply.Test.Result.Status
        @Named("httpStatus")
        public var httpStatus: Double?
        public var reason: CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Reply.Test.Result.Reason?

        public init(
            providerSlug: String,
            status: CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Reply.Test.Result.Status,
            httpStatus: Double? = nil,
            reason: CloudflareContracts11.Accounts.AiGateway.Gateways.ProviderConfigs.Reply.Test.Result.Reason? = nil
        ) {
            self.providerSlug = providerSlug
            self.status = status
            self.httpStatus = httpStatus
            self.reason = reason
        }
    }
}
