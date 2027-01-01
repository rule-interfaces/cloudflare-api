public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_8
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts25.Accounts.R2.Buckets.Domains {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Custom: Custom.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                bucketName: String,
                _ headers: CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request.GetAccountIdBucketNameHeaders
            ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Reply.GetAccountIdBucketNameHeaders
            func create(
                accountId: String,
                bucketName: String,
                _ headers: CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request.CreateHeaders,
                _ request: CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Reply.Create
            func get(
                accountId: String,
                bucketName: String,
                domain: String,
                _ headers: CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request.GetAccountIdBucketNameDomainHeaders
            ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Reply.GetAccountIdBucketNameDomain
            func replace(
                accountId: String,
                bucketName: String,
                domain: String,
                _ headers: CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request.ReplaceHeaders,
                _ request: CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request.Replace
            ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Reply.Replace
            func delete(
                accountId: String,
                bucketName: String,
                domain: String,
                _ headers: CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request.DeleteHeaders
            ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Reply.Delete
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom: HTTP.Interface {}

extension CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.GetAccountIdBucketNameHeaders: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "r2/buckets"
        \.bucketName
        "domains/custom"
        HTTP.Header.record(CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request.GetAccountIdBucketNameHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Reply.GetAccountIdBucketNameHeaders.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Reply.GetAccountIdBucketNameHeaders.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "r2/buckets"
        \.bucketName
        "domains/custom"
        HTTP.Header.record(CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request.CreateHeaders.self)
        HTTP.Body.json(CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.GetAccountIdBucketNameDomain: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "r2/buckets"
        \.bucketName
        "domains/custom"
        \.domain
        HTTP.Header.record(CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request.GetAccountIdBucketNameDomainHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Reply.GetAccountIdBucketNameDomain.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Reply.GetAccountIdBucketNameDomain.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "r2/buckets"
        \.bucketName
        "domains/custom"
        \.domain
        HTTP.Header.record(CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request.ReplaceHeaders.self)
        HTTP.Body.json(CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "r2/buckets"
        \.bucketName
        "domains/custom"
        \.domain
        HTTP.Header.record(CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request.DeleteHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom {
    public enum Request {}
}

extension CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request {
    public struct GetAccountIdBucketNameHeaders: Hashable, HTTP.Header.Record {
        public var cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request.GetAccountIdBucketNameHeaders.Values.CfR2Jurisdiction?

        public init(cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request.GetAccountIdBucketNameHeaders.Values.CfR2Jurisdiction? = nil) {
            self.cfR2Jurisdiction = cfR2Jurisdiction
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request.CreateHeaders.Values.CfR2Jurisdiction?

        public init(cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request.CreateHeaders.Values.CfR2Jurisdiction? = nil) {
            self.cfR2Jurisdiction = cfR2Jurisdiction
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public var enabled: Bool
        @Named("zoneId")
        public var zoneId: String
        public var ciphers: [String]?
        @Named("minTLS")
        public var minTls: CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request.Create.MinTLS?

        public init(domain: String, enabled: Bool, zoneId: String, ciphers: [String]? = nil, minTls: CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request.Create.MinTLS? = nil) {
            self.domain = domain
            self.enabled = enabled
            self.zoneId = zoneId
            self.ciphers = ciphers
            self.minTls = minTls
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request {
    public struct GetAccountIdBucketNameDomainHeaders: Hashable, HTTP.Header.Record {
        public var cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request.GetAccountIdBucketNameDomainHeaders.Values.CfR2Jurisdiction?

        public init(cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request.GetAccountIdBucketNameDomainHeaders.Values.CfR2Jurisdiction? = nil) {
            self.cfR2Jurisdiction = cfR2Jurisdiction
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request {
    public struct ReplaceHeaders: Hashable, HTTP.Header.Record {
        public var cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request.ReplaceHeaders.Values.CfR2Jurisdiction?

        public init(cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request.ReplaceHeaders.Values.CfR2Jurisdiction? = nil) {
            self.cfR2Jurisdiction = cfR2Jurisdiction
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var ciphers: [String]?
        public var enabled: Bool?
        @Named("minTLS")
        public var minTls: CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request.Replace.MinTLS?

        public init(ciphers: [String]? = nil, enabled: Bool? = nil, minTls: CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request.Replace.MinTLS? = nil) {
            self.ciphers = ciphers
            self.enabled = enabled
            self.minTls = minTls
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request {
    public struct DeleteHeaders: Hashable, HTTP.Header.Record {
        public var cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request.DeleteHeaders.Values.CfR2Jurisdiction?

        public init(cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request.DeleteHeaders.Values.CfR2Jurisdiction? = nil) {
            self.cfR2Jurisdiction = cfR2Jurisdiction
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom {
    public enum Reply {}
}

extension CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAccountIdBucketNameHeaders: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [String]
        public var result: Cloudflare.R2ListCustomDomainsResponse
        public let success: CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Reply.GetAccountIdBucketNameHeaders.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [String], result: Cloudflare.R2ListCustomDomainsResponse) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [String],
            result: Cloudflare.R2ListCustomDomainsResponse,
            success: CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Reply.GetAccountIdBucketNameHeaders.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [String]
        public var result: Cloudflare.R2AddCustomDomainResponse
        public let success: CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Reply.Create.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [String], result: Cloudflare.R2AddCustomDomainResponse) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [String],
            result: Cloudflare.R2AddCustomDomainResponse,
            success: CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Reply.Create.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAccountIdBucketNameDomain: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [String]
        public var result: Cloudflare.R2GetCustomDomainResponse
        public let success: CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Reply.GetAccountIdBucketNameDomain.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [String], result: Cloudflare.R2GetCustomDomainResponse) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [String],
            result: Cloudflare.R2GetCustomDomainResponse,
            success: CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Reply.GetAccountIdBucketNameDomain.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [String]
        public var result: Cloudflare.R2EditCustomDomainResponse
        public let success: CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Reply.Replace.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [String], result: Cloudflare.R2EditCustomDomainResponse) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [String],
            result: Cloudflare.R2EditCustomDomainResponse,
            success: CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Reply.Replace.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [String]
        public var result: Cloudflare.R2RemoveCustomDomainResponse
        public let success: CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Reply.Delete.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [String], result: Cloudflare.R2RemoveCustomDomainResponse) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [String],
            result: Cloudflare.R2RemoveCustomDomainResponse,
            success: CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Reply.Delete.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request.GetAccountIdBucketNameHeaders.Values.CfR2Jurisdiction {
    public var description: String { rawValue }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request.GetAccountIdBucketNameHeaders.Values {
    public enum CfR2Jurisdiction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `default`
        case eu
        case us
        case fedramp
        case fedrampHigh = "fedramp-high"
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request.GetAccountIdBucketNameHeaders {
    public static var names: [String] { ["cf-r2-jurisdiction"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(cfR2Jurisdiction: values.cfR2Jurisdiction)
    }

    public var values: Values { .init(cfR2Jurisdiction: cfR2Jurisdiction) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request.GetAccountIdBucketNameHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("cf-r2-jurisdiction")
        public var cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request.GetAccountIdBucketNameHeaders.Values.CfR2Jurisdiction?

        public init(cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request.GetAccountIdBucketNameHeaders.Values.CfR2Jurisdiction? = nil) {
            self.cfR2Jurisdiction = cfR2Jurisdiction
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Reply.GetAccountIdBucketNameHeaders.Success {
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

extension CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Reply.GetAccountIdBucketNameHeaders {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request.CreateHeaders.Values.CfR2Jurisdiction {
    public var description: String { rawValue }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request.CreateHeaders.Values {
    public enum CfR2Jurisdiction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `default`
        case eu
        case us
        case fedramp
        case fedrampHigh = "fedramp-high"
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request.CreateHeaders {
    public static var names: [String] { ["cf-r2-jurisdiction"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(cfR2Jurisdiction: values.cfR2Jurisdiction)
    }

    public var values: Values { .init(cfR2Jurisdiction: cfR2Jurisdiction) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("cf-r2-jurisdiction")
        public var cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request.CreateHeaders.Values.CfR2Jurisdiction?

        public init(cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request.CreateHeaders.Values.CfR2Jurisdiction? = nil) {
            self.cfR2Jurisdiction = cfR2Jurisdiction
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request.Create.MinTLS {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "1.0": ._10
            case "1.1": ._11
            case "1.2": ._12
            case "1.3": ._13
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._10: "1.0"
        case ._11: "1.1"
        case ._12: "1.2"
        case ._13: "1.3"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request.Create {
    public enum MinTLS: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _10
        case _11
        case _12
        case _13
        case other(String)
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Reply.Create.Success {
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

extension CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request.GetAccountIdBucketNameDomainHeaders.Values.CfR2Jurisdiction {
    public var description: String { rawValue }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request.GetAccountIdBucketNameDomainHeaders.Values {
    public enum CfR2Jurisdiction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `default`
        case eu
        case us
        case fedramp
        case fedrampHigh = "fedramp-high"
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request.GetAccountIdBucketNameDomainHeaders {
    public static var names: [String] { ["cf-r2-jurisdiction"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(cfR2Jurisdiction: values.cfR2Jurisdiction)
    }

    public var values: Values { .init(cfR2Jurisdiction: cfR2Jurisdiction) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request.GetAccountIdBucketNameDomainHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("cf-r2-jurisdiction")
        public var cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request.GetAccountIdBucketNameDomainHeaders.Values.CfR2Jurisdiction?

        public init(cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request.GetAccountIdBucketNameDomainHeaders.Values.CfR2Jurisdiction? = nil) {
            self.cfR2Jurisdiction = cfR2Jurisdiction
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Reply.GetAccountIdBucketNameDomain.Success {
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

extension CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Reply.GetAccountIdBucketNameDomain {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request.ReplaceHeaders.Values.CfR2Jurisdiction {
    public var description: String { rawValue }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request.ReplaceHeaders.Values {
    public enum CfR2Jurisdiction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `default`
        case eu
        case us
        case fedramp
        case fedrampHigh = "fedramp-high"
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request.ReplaceHeaders {
    public static var names: [String] { ["cf-r2-jurisdiction"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(cfR2Jurisdiction: values.cfR2Jurisdiction)
    }

    public var values: Values { .init(cfR2Jurisdiction: cfR2Jurisdiction) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request.ReplaceHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("cf-r2-jurisdiction")
        public var cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request.ReplaceHeaders.Values.CfR2Jurisdiction?

        public init(cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request.ReplaceHeaders.Values.CfR2Jurisdiction? = nil) {
            self.cfR2Jurisdiction = cfR2Jurisdiction
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request.Replace.MinTLS {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "1.0": ._10
            case "1.1": ._11
            case "1.2": ._12
            case "1.3": ._13
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._10: "1.0"
        case ._11: "1.1"
        case ._12: "1.2"
        case ._13: "1.3"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request.Replace {
    public enum MinTLS: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _10
        case _11
        case _12
        case _13
        case other(String)
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Reply.Replace.Success {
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

extension CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request.DeleteHeaders.Values.CfR2Jurisdiction {
    public var description: String { rawValue }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request.DeleteHeaders.Values {
    public enum CfR2Jurisdiction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `default`
        case eu
        case us
        case fedramp
        case fedrampHigh = "fedramp-high"
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request.DeleteHeaders {
    public static var names: [String] { ["cf-r2-jurisdiction"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(cfR2Jurisdiction: values.cfR2Jurisdiction)
    }

    public var values: Values { .init(cfR2Jurisdiction: cfR2Jurisdiction) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("cf-r2-jurisdiction")
        public var cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request.DeleteHeaders.Values.CfR2Jurisdiction?

        public init(cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request.DeleteHeaders.Values.CfR2Jurisdiction? = nil) {
            self.cfR2Jurisdiction = cfR2Jurisdiction
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Reply.Delete.Success {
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

extension CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Reply.Delete {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
