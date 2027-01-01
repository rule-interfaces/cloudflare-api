public import Byte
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
public import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts25.Accounts.R2.Buckets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Objects: Objects.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                bucketName: String,
                _ query: CloudflareContracts25.Accounts.R2.Buckets.Objects.Request.ListQuery,
                _ headers: CloudflareContracts25.Accounts.R2.Buckets.Objects.Request.ListHeaders
            ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2.Buckets.Objects.Reply.List
            func delete(
                accountId: String,
                bucketName: String,
                _ query: CloudflareContracts25.Accounts.R2.Buckets.Objects.Request.DeleteAccountIdBucketNameQuery,
                _ headers: CloudflareContracts25.Accounts.R2.Buckets.Objects.Request.DeleteAccountIdBucketNameQueryHeaders,
                _ request: [String]
            ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2.Buckets.Objects.Reply.DeleteAccountIdBucketNameQuery
            func get(
                accountId: String,
                bucketName: String,
                objectKey: String,
                _ headers: CloudflareContracts25.Accounts.R2.Buckets.Objects.Request.GetHeaders
            ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts25.Accounts.R2.Buckets.Objects.Reply.GetHeaders, [Byte]>
            func replace(
                accountId: String,
                bucketName: String,
                objectKey: String,
                _ headers: CloudflareContracts25.Accounts.R2.Buckets.Objects.Request.ReplaceHeaders,
                _ request: [Byte]
            ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2.Buckets.Objects.Reply.Replace
            func delete(
                accountId: String,
                bucketName: String,
                objectKey: String,
                _ headers: CloudflareContracts25.Accounts.R2.Buckets.Objects.Request.DeleteAccountIdBucketNameObjectKeyHeaders
            ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2.Buckets.Objects.Reply.DeleteAccountIdBucketNameObjectKey
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Objects: HTTP.Interface {}

extension CloudflareContracts25.Accounts.R2.Buckets.Objects.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "r2/buckets"
        \.bucketName
        "objects"
        HTTP.Query.form(CloudflareContracts25.Accounts.R2.Buckets.Objects.Request.ListQuery.self)
        HTTP.Header.record(CloudflareContracts25.Accounts.R2.Buckets.Objects.Request.ListHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts25.Accounts.R2.Buckets.Objects.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts25.Accounts.R2.Buckets.Objects.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Objects.DeleteAccountIdBucketNameQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "r2/buckets"
        \.bucketName
        "objects"
        HTTP.Query.form(CloudflareContracts25.Accounts.R2.Buckets.Objects.Request.DeleteAccountIdBucketNameQuery.self)
        HTTP.Header.record(CloudflareContracts25.Accounts.R2.Buckets.Objects.Request.DeleteAccountIdBucketNameQueryHeaders.self)
        HTTP.Body.json([String].self)
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Objects.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "r2/buckets"
        \.bucketName
        "objects"
        \.objectKey
        HTTP.Header.record(CloudflareContracts25.Accounts.R2.Buckets.Objects.Request.GetHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, CloudflareContracts25.Accounts.R2.Buckets.Objects.Reply.GetHeaders>, HTTP.Reply.Octets>, Cloudflare.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(CloudflareContracts25.Accounts.R2.Buckets.Objects.Reply.GetHeaders.self), HTTP.Reply.Octets()), or: Cloudflare.Failure.refusal)
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Objects.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "r2/buckets"
        \.bucketName
        "objects"
        \.objectKey
        HTTP.Header.record(CloudflareContracts25.Accounts.R2.Buckets.Objects.Request.ReplaceHeaders.self)
        HTTP.Body.Coded(HTTP.Body.Octets())
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts25.Accounts.R2.Buckets.Objects.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts25.Accounts.R2.Buckets.Objects.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Objects.DeleteAccountIdBucketNameObjectKey: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "r2/buckets"
        \.bucketName
        "objects"
        \.objectKey
        HTTP.Header.record(CloudflareContracts25.Accounts.R2.Buckets.Objects.Request.DeleteAccountIdBucketNameObjectKeyHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts25.Accounts.R2.Buckets.Objects.Reply.DeleteAccountIdBucketNameObjectKey.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts25.Accounts.R2.Buckets.Objects.Reply.DeleteAccountIdBucketNameObjectKey.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Objects {
    public enum Request {}
}

extension CloudflareContracts25.Accounts.R2.Buckets.Objects.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var prefix: String?
        public var delimiter: String?
        public var cursor: String?
        public var startAfter: String?

        public init(perPage: Int64? = nil, prefix: String? = nil, delimiter: String? = nil, cursor: String? = nil, startAfter: String? = nil) {
            self.perPage = perPage
            self.prefix = prefix
            self.delimiter = delimiter
            self.cursor = cursor
            self.startAfter = startAfter
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Objects.Request {
    public struct ListHeaders: Hashable, HTTP.Header.Record {
        public var cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Objects.Request.ListHeaders.Values.CfR2Jurisdiction?

        public init(cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Objects.Request.ListHeaders.Values.CfR2Jurisdiction? = nil) {
            self.cfR2Jurisdiction = cfR2Jurisdiction
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Objects.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteAccountIdBucketNameQuery: Hashable, Sendable, Form.Coded {
        public var prefix: String?

        public init(prefix: String? = nil) {
            self.prefix = prefix
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Objects.Request {
    public struct DeleteAccountIdBucketNameQueryHeaders: Hashable, HTTP.Header.Record {
        public var cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Objects.Request.DeleteAccountIdBucketNameQueryHeaders.Values.CfR2Jurisdiction?
        public var cfR2DataCatalogCheck: String?

        public init(
            cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Objects.Request.DeleteAccountIdBucketNameQueryHeaders.Values.CfR2Jurisdiction? = nil,
            cfR2DataCatalogCheck: String? = nil
        ) {
            self.cfR2Jurisdiction = cfR2Jurisdiction
            self.cfR2DataCatalogCheck = cfR2DataCatalogCheck
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Objects.Request {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Objects.Request.GetHeaders.Values.CfR2Jurisdiction?
        public var ifNoneMatch: String?
        public var ifModifiedSince: String?

        public init(cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Objects.Request.GetHeaders.Values.CfR2Jurisdiction? = nil, ifNoneMatch: String? = nil, ifModifiedSince: String? = nil) {
            self.cfR2Jurisdiction = cfR2Jurisdiction
            self.ifNoneMatch = ifNoneMatch
            self.ifModifiedSince = ifModifiedSince
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Objects.Request {
    public struct ReplaceHeaders: Hashable, HTTP.Header.Record {
        public var cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Objects.Request.ReplaceHeaders.Values.CfR2Jurisdiction?
        public var contentLength: Int64?
        public var cfR2StorageClass: CloudflareContracts25.Accounts.R2.Buckets.Objects.Request.ReplaceHeaders.Values.CfR2StorageClass?

        public init(
            cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Objects.Request.ReplaceHeaders.Values.CfR2Jurisdiction? = nil,
            contentLength: Int64? = nil,
            cfR2StorageClass: CloudflareContracts25.Accounts.R2.Buckets.Objects.Request.ReplaceHeaders.Values.CfR2StorageClass? = nil
        ) {
            self.cfR2Jurisdiction = cfR2Jurisdiction
            self.contentLength = contentLength
            self.cfR2StorageClass = cfR2StorageClass
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Objects.Request {
    public struct DeleteAccountIdBucketNameObjectKeyHeaders: Hashable, HTTP.Header.Record {
        public var cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Objects.Request.DeleteAccountIdBucketNameObjectKeyHeaders.Values.CfR2Jurisdiction?

        public init(cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Objects.Request.DeleteAccountIdBucketNameObjectKeyHeaders.Values.CfR2Jurisdiction? = nil) {
            self.cfR2Jurisdiction = cfR2Jurisdiction
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Objects {
    public enum Reply {}
}

extension CloudflareContracts25.Accounts.R2.Buckets.Objects.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [String]
        public var result: [Cloudflare.R2R2Object]
        public let success: CloudflareContracts25.Accounts.R2.Buckets.Objects.Reply.List.Success
        public var resultInfo: Cloudflare.R2R2ListObjectsResultInfo?

        public init(errors: [Cloudflare.CodedMessage], messages: [String], result: [Cloudflare.R2R2Object], resultInfo: Cloudflare.R2R2ListObjectsResultInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [String],
            result: [Cloudflare.R2R2Object],
            success: CloudflareContracts25.Accounts.R2.Buckets.Objects.Reply.List.Success,
            resultInfo: Cloudflare.R2R2ListObjectsResultInfo?
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Objects.Reply {
    public enum DeleteAccountIdBucketNameQuery: Hashable, Sendable, JSON.Coded {
        indirect case allKeysDeleted(CloudflareContracts25.Accounts.R2.Buckets.Objects.Reply.DeleteAccountIdBucketNameQuery.AllKeysDeleted)
        indirect case r2V4ResponseFailure(Cloudflare.R2V4ResponseFailure)
        indirect case prefixDeleteJobCreatedDeprecated(CloudflareContracts25.Accounts.R2.Buckets.Objects.Reply.DeleteAccountIdBucketNameQuery.PrefixDeleteJobCreatedDeprecated)
        case other(JSON)
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Objects.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var contentLength: Int64?
        public var eTag: String?
        public var lastModified: String?
        public var cfR2StorageClass: CloudflareContracts25.Accounts.R2.Buckets.Objects.Reply.GetHeaders.Values.CfR2StorageClass?

        public init(
            contentLength: Int64? = nil,
            eTag: String? = nil,
            lastModified: String? = nil,
            cfR2StorageClass: CloudflareContracts25.Accounts.R2.Buckets.Objects.Reply.GetHeaders.Values.CfR2StorageClass? = nil
        ) {
            self.contentLength = contentLength
            self.eTag = eTag
            self.lastModified = lastModified
            self.cfR2StorageClass = cfR2StorageClass
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Objects.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [String]
        public var result: Cloudflare.R2R2PutObjectResult
        public let success: CloudflareContracts25.Accounts.R2.Buckets.Objects.Reply.Replace.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [String], result: Cloudflare.R2R2PutObjectResult) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [String], result: Cloudflare.R2R2PutObjectResult, success: CloudflareContracts25.Accounts.R2.Buckets.Objects.Reply.Replace.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Objects.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteAccountIdBucketNameObjectKey: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [String]
        public var result: Cloudflare.R2R2DeleteObjectResult
        public let success: CloudflareContracts25.Accounts.R2.Buckets.Objects.Reply.DeleteAccountIdBucketNameObjectKey.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [String], result: Cloudflare.R2R2DeleteObjectResult) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [String],
            result: Cloudflare.R2R2DeleteObjectResult,
            success: CloudflareContracts25.Accounts.R2.Buckets.Objects.Reply.DeleteAccountIdBucketNameObjectKey.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Objects.Request.ListHeaders.Values.CfR2Jurisdiction {
    public var description: String { rawValue }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Objects.Request.ListHeaders.Values {
    public enum CfR2Jurisdiction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `default`
        case eu
        case us
        case fedramp
        case fedrampHigh = "fedramp-high"
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Objects.Request.ListHeaders {
    public static var names: [String] { ["cf-r2-jurisdiction"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(cfR2Jurisdiction: values.cfR2Jurisdiction)
    }

    public var values: Values { .init(cfR2Jurisdiction: cfR2Jurisdiction) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Objects.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("cf-r2-jurisdiction")
        public var cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Objects.Request.ListHeaders.Values.CfR2Jurisdiction?

        public init(cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Objects.Request.ListHeaders.Values.CfR2Jurisdiction? = nil) {
            self.cfR2Jurisdiction = cfR2Jurisdiction
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Objects.Reply.List.Success {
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

extension CloudflareContracts25.Accounts.R2.Buckets.Objects.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Objects.Request.DeleteAccountIdBucketNameQueryHeaders.Values.CfR2Jurisdiction {
    public var description: String { rawValue }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Objects.Request.DeleteAccountIdBucketNameQueryHeaders.Values {
    public enum CfR2Jurisdiction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `default`
        case eu
        case us
        case fedramp
        case fedrampHigh = "fedramp-high"
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Objects.Request.DeleteAccountIdBucketNameQueryHeaders {
    public static var names: [String] { ["cf-r2-jurisdiction", "cf-r2-data-catalog-check"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(cfR2Jurisdiction: values.cfR2Jurisdiction, cfR2DataCatalogCheck: values.cfR2DataCatalogCheck)
    }

    public var values: Values { .init(cfR2Jurisdiction: cfR2Jurisdiction, cfR2DataCatalogCheck: cfR2DataCatalogCheck) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Objects.Request.DeleteAccountIdBucketNameQueryHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("cf-r2-jurisdiction")
        public var cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Objects.Request.DeleteAccountIdBucketNameQueryHeaders.Values.CfR2Jurisdiction?
        @Named("cf-r2-data-catalog-check")
        public var cfR2DataCatalogCheck: String?

        public init(
            cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Objects.Request.DeleteAccountIdBucketNameQueryHeaders.Values.CfR2Jurisdiction? = nil,
            cfR2DataCatalogCheck: String? = nil
        ) {
            self.cfR2Jurisdiction = cfR2Jurisdiction
            self.cfR2DataCatalogCheck = cfR2DataCatalogCheck
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Objects.Reply.DeleteAccountIdBucketNameQuery.AllKeysDeleted.Success {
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

extension CloudflareContracts25.Accounts.R2.Buckets.Objects.Reply.DeleteAccountIdBucketNameQuery.AllKeysDeleted {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Objects.Reply.DeleteAccountIdBucketNameQuery.PrefixDeleteJobCreatedDeprecated.Success {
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

extension CloudflareContracts25.Accounts.R2.Buckets.Objects.Reply.DeleteAccountIdBucketNameQuery.PrefixDeleteJobCreatedDeprecated {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Objects.Reply.DeleteAccountIdBucketNameQuery {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["success"] == .bool(true) {
                    do throws(JSON.Error) {
                        return .allKeysDeleted(try CloudflareContracts25.Accounts.R2.Buckets.Objects.Reply.DeleteAccountIdBucketNameQuery.AllKeysDeleted.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["success"] == .bool(true) {
                    return .prefixDeleteJobCreatedDeprecated(
                        try CloudflareContracts25.Accounts.R2.Buckets.Objects.Reply.DeleteAccountIdBucketNameQuery.PrefixDeleteJobCreatedDeprecated.coder.parse(json: json)
                    )
                }
                if json.isObject && json["success"] == .bool(false) { return .r2V4ResponseFailure(try Cloudflare.R2V4ResponseFailure.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .allKeysDeleted(let value): try CloudflareContracts25.Accounts.R2.Buckets.Objects.Reply.DeleteAccountIdBucketNameQuery.AllKeysDeleted.coder.json(value)
                case .r2V4ResponseFailure(let value): try Cloudflare.R2V4ResponseFailure.coder.json(value)

                case .prefixDeleteJobCreatedDeprecated(let value):
                    try CloudflareContracts25.Accounts.R2.Buckets.Objects.Reply.DeleteAccountIdBucketNameQuery.PrefixDeleteJobCreatedDeprecated.coder.json(value)

                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Objects.Reply.DeleteAccountIdBucketNameQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllKeysDeleted: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [String]
        public var result: [Cloudflare.R2R2DeleteObjectResult]
        public let success: CloudflareContracts25.Accounts.R2.Buckets.Objects.Reply.DeleteAccountIdBucketNameQuery.AllKeysDeleted.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [String], result: [Cloudflare.R2R2DeleteObjectResult]) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [String],
            result: [Cloudflare.R2R2DeleteObjectResult],
            success: CloudflareContracts25.Accounts.R2.Buckets.Objects.Reply.DeleteAccountIdBucketNameQuery.AllKeysDeleted.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Objects.Reply.DeleteAccountIdBucketNameQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrefixDeleteJobCreatedDeprecated: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [String]
        public var result: Cloudflare.R2PrefixDeleteJob
        public let success: CloudflareContracts25.Accounts.R2.Buckets.Objects.Reply.DeleteAccountIdBucketNameQuery.PrefixDeleteJobCreatedDeprecated.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [String], result: Cloudflare.R2PrefixDeleteJob) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [String],
            result: Cloudflare.R2PrefixDeleteJob,
            success: CloudflareContracts25.Accounts.R2.Buckets.Objects.Reply.DeleteAccountIdBucketNameQuery.PrefixDeleteJobCreatedDeprecated.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Objects.Request.GetHeaders.Values.CfR2Jurisdiction {
    public var description: String { rawValue }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Objects.Request.GetHeaders.Values {
    public enum CfR2Jurisdiction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `default`
        case eu
        case us
        case fedramp
        case fedrampHigh = "fedramp-high"
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Objects.Request.GetHeaders {
    public static var names: [String] { ["cf-r2-jurisdiction", "If-None-Match", "If-Modified-Since"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(cfR2Jurisdiction: values.cfR2Jurisdiction, ifNoneMatch: values.ifNoneMatch, ifModifiedSince: values.ifModifiedSince)
    }

    public var values: Values { .init(cfR2Jurisdiction: cfR2Jurisdiction, ifNoneMatch: ifNoneMatch, ifModifiedSince: ifModifiedSince) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Objects.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("cf-r2-jurisdiction")
        public var cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Objects.Request.GetHeaders.Values.CfR2Jurisdiction?
        @Named("If-None-Match")
        public var ifNoneMatch: String?
        @Named("If-Modified-Since")
        public var ifModifiedSince: String?

        public init(cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Objects.Request.GetHeaders.Values.CfR2Jurisdiction? = nil, ifNoneMatch: String? = nil, ifModifiedSince: String? = nil) {
            self.cfR2Jurisdiction = cfR2Jurisdiction
            self.ifNoneMatch = ifNoneMatch
            self.ifModifiedSince = ifModifiedSince
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Objects.Reply.GetHeaders.Values.CfR2StorageClass {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Standard": .standard
            case "InfrequentAccess": .infrequentAccess
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "Standard"
        case .infrequentAccess: "InfrequentAccess"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Objects.Reply.GetHeaders.Values {
    public enum CfR2StorageClass: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case infrequentAccess
        case other(String)
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Objects.Reply.GetHeaders {
    public static var names: [String] { ["Content-Length", "ETag", "Last-Modified", "cf-r2-storage-class"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(contentLength: values.contentLength, eTag: values.eTag, lastModified: values.lastModified, cfR2StorageClass: values.cfR2StorageClass)
    }

    public var values: Values { .init(contentLength: contentLength, eTag: eTag, lastModified: lastModified, cfR2StorageClass: cfR2StorageClass) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Objects.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Content-Length")
        public var contentLength: Int64?
        @Named("ETag")
        public var eTag: String?
        @Named("Last-Modified")
        public var lastModified: String?
        @Named("cf-r2-storage-class")
        public var cfR2StorageClass: CloudflareContracts25.Accounts.R2.Buckets.Objects.Reply.GetHeaders.Values.CfR2StorageClass?

        public init(
            contentLength: Int64? = nil,
            eTag: String? = nil,
            lastModified: String? = nil,
            cfR2StorageClass: CloudflareContracts25.Accounts.R2.Buckets.Objects.Reply.GetHeaders.Values.CfR2StorageClass? = nil
        ) {
            self.contentLength = contentLength
            self.eTag = eTag
            self.lastModified = lastModified
            self.cfR2StorageClass = cfR2StorageClass
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Objects.Request.ReplaceHeaders.Values.CfR2Jurisdiction {
    public var description: String { rawValue }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Objects.Request.ReplaceHeaders.Values.CfR2StorageClass {
    public var description: String { rawValue }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Objects.Request.ReplaceHeaders.Values {
    public enum CfR2Jurisdiction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `default`
        case eu
        case us
        case fedramp
        case fedrampHigh = "fedramp-high"
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Objects.Request.ReplaceHeaders.Values {
    public enum CfR2StorageClass: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case standard = "Standard"
        case infrequentAccess = "InfrequentAccess"
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Objects.Request.ReplaceHeaders {
    public static var names: [String] { ["cf-r2-jurisdiction", "Content-Length", "cf-r2-storage-class"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(cfR2Jurisdiction: values.cfR2Jurisdiction, contentLength: values.contentLength, cfR2StorageClass: values.cfR2StorageClass)
    }

    public var values: Values { .init(cfR2Jurisdiction: cfR2Jurisdiction, contentLength: contentLength, cfR2StorageClass: cfR2StorageClass) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Objects.Request.ReplaceHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("cf-r2-jurisdiction")
        public var cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Objects.Request.ReplaceHeaders.Values.CfR2Jurisdiction?
        @Named("Content-Length")
        public var contentLength: Int64?
        @Named("cf-r2-storage-class")
        public var cfR2StorageClass: CloudflareContracts25.Accounts.R2.Buckets.Objects.Request.ReplaceHeaders.Values.CfR2StorageClass?

        public init(
            cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Objects.Request.ReplaceHeaders.Values.CfR2Jurisdiction? = nil,
            contentLength: Int64? = nil,
            cfR2StorageClass: CloudflareContracts25.Accounts.R2.Buckets.Objects.Request.ReplaceHeaders.Values.CfR2StorageClass? = nil
        ) {
            self.cfR2Jurisdiction = cfR2Jurisdiction
            self.contentLength = contentLength
            self.cfR2StorageClass = cfR2StorageClass
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Objects.Reply.Replace.Success {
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

extension CloudflareContracts25.Accounts.R2.Buckets.Objects.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Objects.Request.DeleteAccountIdBucketNameObjectKeyHeaders.Values.CfR2Jurisdiction {
    public var description: String { rawValue }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Objects.Request.DeleteAccountIdBucketNameObjectKeyHeaders.Values {
    public enum CfR2Jurisdiction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `default`
        case eu
        case us
        case fedramp
        case fedrampHigh = "fedramp-high"
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Objects.Request.DeleteAccountIdBucketNameObjectKeyHeaders {
    public static var names: [String] { ["cf-r2-jurisdiction"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(cfR2Jurisdiction: values.cfR2Jurisdiction)
    }

    public var values: Values { .init(cfR2Jurisdiction: cfR2Jurisdiction) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Objects.Request.DeleteAccountIdBucketNameObjectKeyHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("cf-r2-jurisdiction")
        public var cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Objects.Request.DeleteAccountIdBucketNameObjectKeyHeaders.Values.CfR2Jurisdiction?

        public init(cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Objects.Request.DeleteAccountIdBucketNameObjectKeyHeaders.Values.CfR2Jurisdiction? = nil) {
            self.cfR2Jurisdiction = cfR2Jurisdiction
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Objects.Reply.DeleteAccountIdBucketNameObjectKey.Success {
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

extension CloudflareContracts25.Accounts.R2.Buckets.Objects.Reply.DeleteAccountIdBucketNameObjectKey {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
