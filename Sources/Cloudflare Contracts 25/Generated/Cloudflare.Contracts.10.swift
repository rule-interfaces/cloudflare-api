public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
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
    public struct Managed: Managed.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                bucketName: String,
                _ headers: CloudflareContracts25.Accounts.R2.Buckets.Domains.Managed.Request.GetHeaders
            ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2.Buckets.Domains.Managed.Reply.Get
            func replace(
                accountId: String,
                bucketName: String,
                _ headers: CloudflareContracts25.Accounts.R2.Buckets.Domains.Managed.Request.ReplaceHeaders,
                _ request: CloudflareContracts25.Accounts.R2.Buckets.Domains.Managed.Request.Replace
            ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2.Buckets.Domains.Managed.Reply.Replace
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Domains.Managed: HTTP.Interface {}

extension CloudflareContracts25.Accounts.R2.Buckets.Domains.Managed.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "r2/buckets"
        \.bucketName
        "domains/managed"
        HTTP.Header.record(CloudflareContracts25.Accounts.R2.Buckets.Domains.Managed.Request.GetHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts25.Accounts.R2.Buckets.Domains.Managed.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts25.Accounts.R2.Buckets.Domains.Managed.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Domains.Managed.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "r2/buckets"
        \.bucketName
        "domains/managed"
        HTTP.Header.record(CloudflareContracts25.Accounts.R2.Buckets.Domains.Managed.Request.ReplaceHeaders.self)
        HTTP.Body.json(CloudflareContracts25.Accounts.R2.Buckets.Domains.Managed.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts25.Accounts.R2.Buckets.Domains.Managed.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts25.Accounts.R2.Buckets.Domains.Managed.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Domains.Managed {
    public enum Request {}
}

extension CloudflareContracts25.Accounts.R2.Buckets.Domains.Managed.Request {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Domains.Managed.Request.GetHeaders.Values.CfR2Jurisdiction?

        public init(cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Domains.Managed.Request.GetHeaders.Values.CfR2Jurisdiction? = nil) {
            self.cfR2Jurisdiction = cfR2Jurisdiction
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Domains.Managed.Request {
    public struct ReplaceHeaders: Hashable, HTTP.Header.Record {
        public var cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Domains.Managed.Request.ReplaceHeaders.Values.CfR2Jurisdiction?

        public init(cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Domains.Managed.Request.ReplaceHeaders.Values.CfR2Jurisdiction? = nil) {
            self.cfR2Jurisdiction = cfR2Jurisdiction
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Domains.Managed.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Domains.Managed {
    public enum Reply {}
}

extension CloudflareContracts25.Accounts.R2.Buckets.Domains.Managed.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [String]
        public var result: Cloudflare.R2ManagedDomainResponse
        public let success: CloudflareContracts25.Accounts.R2.Buckets.Domains.Managed.Reply.Get.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [String], result: Cloudflare.R2ManagedDomainResponse) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [String],
            result: Cloudflare.R2ManagedDomainResponse,
            success: CloudflareContracts25.Accounts.R2.Buckets.Domains.Managed.Reply.Get.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Domains.Managed.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [String]
        public var result: Cloudflare.R2ManagedDomainResponse
        public let success: CloudflareContracts25.Accounts.R2.Buckets.Domains.Managed.Reply.Replace.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [String], result: Cloudflare.R2ManagedDomainResponse) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [String],
            result: Cloudflare.R2ManagedDomainResponse,
            success: CloudflareContracts25.Accounts.R2.Buckets.Domains.Managed.Reply.Replace.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Domains.Managed.Request.GetHeaders.Values.CfR2Jurisdiction {
    public var description: String { rawValue }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Domains.Managed.Request.GetHeaders.Values {
    public enum CfR2Jurisdiction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `default`
        case eu
        case us
        case fedramp
        case fedrampHigh = "fedramp-high"
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Domains.Managed.Request.GetHeaders {
    public static var names: [String] { ["cf-r2-jurisdiction"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(cfR2Jurisdiction: values.cfR2Jurisdiction)
    }

    public var values: Values { .init(cfR2Jurisdiction: cfR2Jurisdiction) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Domains.Managed.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("cf-r2-jurisdiction")
        public var cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Domains.Managed.Request.GetHeaders.Values.CfR2Jurisdiction?

        public init(cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Domains.Managed.Request.GetHeaders.Values.CfR2Jurisdiction? = nil) {
            self.cfR2Jurisdiction = cfR2Jurisdiction
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Domains.Managed.Reply.Get.Success {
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

extension CloudflareContracts25.Accounts.R2.Buckets.Domains.Managed.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Domains.Managed.Request.ReplaceHeaders.Values.CfR2Jurisdiction {
    public var description: String { rawValue }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Domains.Managed.Request.ReplaceHeaders.Values {
    public enum CfR2Jurisdiction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `default`
        case eu
        case us
        case fedramp
        case fedrampHigh = "fedramp-high"
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Domains.Managed.Request.ReplaceHeaders {
    public static var names: [String] { ["cf-r2-jurisdiction"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(cfR2Jurisdiction: values.cfR2Jurisdiction)
    }

    public var values: Values { .init(cfR2Jurisdiction: cfR2Jurisdiction) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Domains.Managed.Request.ReplaceHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("cf-r2-jurisdiction")
        public var cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Domains.Managed.Request.ReplaceHeaders.Values.CfR2Jurisdiction?

        public init(cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Domains.Managed.Request.ReplaceHeaders.Values.CfR2Jurisdiction? = nil) {
            self.cfR2Jurisdiction = cfR2Jurisdiction
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Domains.Managed.Reply.Replace.Success {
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

extension CloudflareContracts25.Accounts.R2.Buckets.Domains.Managed.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Domains: Domains.Interface, Sendable {
        public protocol Interface {
            var custom: CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom { get }
            var managed: CloudflareContracts25.Accounts.R2.Buckets.Domains.Managed { get }
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Domains: HTTP.Interface {}

extension CloudflareContracts25.Accounts.R2.Buckets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Jobs: Jobs.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                bucketName: String,
                _ query: CloudflareContracts25.Accounts.R2.Buckets.Jobs.Request.GetAccountIdBucketNameQuery,
                _ headers: CloudflareContracts25.Accounts.R2.Buckets.Jobs.Request.GetAccountIdBucketNameQueryHeaders
            ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2.Buckets.Jobs.Reply.GetAccountIdBucketNameQuery
            func create(
                accountId: String,
                bucketName: String,
                _ headers: CloudflareContracts25.Accounts.R2.Buckets.Jobs.Request.CreateHeaders,
                _ request: CloudflareContracts25.Accounts.R2.Buckets.Jobs.Request.CreateBody
            ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2.Buckets.Jobs.Reply.Create
            func get(
                accountId: String,
                bucketName: String,
                jobId: String,
                _ headers: CloudflareContracts25.Accounts.R2.Buckets.Jobs.Request.GetAccountIdBucketNameJobIdHeaders
            ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2.Buckets.Jobs.Reply.GetAccountIdBucketNameJobId
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Jobs: HTTP.Interface {}

extension CloudflareContracts25.Accounts.R2.Buckets.Jobs.GetAccountIdBucketNameQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "r2/buckets"
        \.bucketName
        "jobs"
        HTTP.Query.form(CloudflareContracts25.Accounts.R2.Buckets.Jobs.Request.GetAccountIdBucketNameQuery.self)
        HTTP.Header.record(CloudflareContracts25.Accounts.R2.Buckets.Jobs.Request.GetAccountIdBucketNameQueryHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts25.Accounts.R2.Buckets.Jobs.Reply.GetAccountIdBucketNameQuery.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts25.Accounts.R2.Buckets.Jobs.Reply.GetAccountIdBucketNameQuery.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Jobs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "r2/buckets"
        \.bucketName
        "jobs"
        HTTP.Header.record(CloudflareContracts25.Accounts.R2.Buckets.Jobs.Request.CreateHeaders.self)
        HTTP.Body.json(CloudflareContracts25.Accounts.R2.Buckets.Jobs.Request.CreateBody.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts25.Accounts.R2.Buckets.Jobs.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts25.Accounts.R2.Buckets.Jobs.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Jobs.GetAccountIdBucketNameJobId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "r2/buckets"
        \.bucketName
        "jobs"
        \.jobId
        HTTP.Header.record(CloudflareContracts25.Accounts.R2.Buckets.Jobs.Request.GetAccountIdBucketNameJobIdHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts25.Accounts.R2.Buckets.Jobs.Reply.GetAccountIdBucketNameJobId.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts25.Accounts.R2.Buckets.Jobs.Reply.GetAccountIdBucketNameJobId.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Jobs {
    public enum Request {}
}

extension CloudflareContracts25.Accounts.R2.Buckets.Jobs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAccountIdBucketNameQuery: Hashable, Sendable, Form.Coded {
        @Named("jobType")
        public var jobType: CloudflareContracts25.Accounts.R2.Buckets.Jobs.Request.GetAccountIdBucketNameQuery.JobType?
        public var status: CloudflareContracts25.Accounts.R2.Buckets.Jobs.Request.GetAccountIdBucketNameQuery.Status?
        @Named("maxKeys")
        public var maxKeys: Int64?
        @Named("continuationToken")
        public var continuationToken: String?

        public init(
            jobType: CloudflareContracts25.Accounts.R2.Buckets.Jobs.Request.GetAccountIdBucketNameQuery.JobType? = nil,
            status: CloudflareContracts25.Accounts.R2.Buckets.Jobs.Request.GetAccountIdBucketNameQuery.Status? = nil,
            maxKeys: Int64? = nil,
            continuationToken: String? = nil
        ) {
            self.jobType = jobType
            self.status = status
            self.maxKeys = maxKeys
            self.continuationToken = continuationToken
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Jobs.Request {
    public struct GetAccountIdBucketNameQueryHeaders: Hashable, HTTP.Header.Record {
        public var cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Jobs.Request.GetAccountIdBucketNameQueryHeaders.Values.CfR2Jurisdiction?

        public init(cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Jobs.Request.GetAccountIdBucketNameQueryHeaders.Values.CfR2Jurisdiction? = nil) {
            self.cfR2Jurisdiction = cfR2Jurisdiction
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Jobs.Request {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Jobs.Request.CreateHeaders.Values.CfR2Jurisdiction?
        public var cfR2DataCatalogCheck: String?

        public init(cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Jobs.Request.CreateHeaders.Values.CfR2Jurisdiction? = nil, cfR2DataCatalogCheck: String? = nil) {
            self.cfR2Jurisdiction = cfR2Jurisdiction
            self.cfR2DataCatalogCheck = cfR2DataCatalogCheck
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Jobs.Request {
    public enum CreateBody: Hashable, Sendable, JSON.Coded {
        indirect case r2CreatePrefixDeleteJobRequest(Cloudflare.R2CreatePrefixDeleteJobRequest)
        indirect case r2CreateStorageClassMigrationJobRequest(Cloudflare.R2CreateStorageClassMigrationJobRequest)
        case other(JSON)
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Jobs.Request {
    public struct GetAccountIdBucketNameJobIdHeaders: Hashable, HTTP.Header.Record {
        public var cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Jobs.Request.GetAccountIdBucketNameJobIdHeaders.Values.CfR2Jurisdiction?

        public init(cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Jobs.Request.GetAccountIdBucketNameJobIdHeaders.Values.CfR2Jurisdiction? = nil) {
            self.cfR2Jurisdiction = cfR2Jurisdiction
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Jobs {
    public enum Reply {}
}

extension CloudflareContracts25.Accounts.R2.Buckets.Jobs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAccountIdBucketNameQuery: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [String]
        public var result: Cloudflare.R2R2BucketJobsResult
        public let success: CloudflareContracts25.Accounts.R2.Buckets.Jobs.Reply.GetAccountIdBucketNameQuery.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [String], result: Cloudflare.R2R2BucketJobsResult) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [String],
            result: Cloudflare.R2R2BucketJobsResult,
            success: CloudflareContracts25.Accounts.R2.Buckets.Jobs.Reply.GetAccountIdBucketNameQuery.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Jobs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [String]
        public var result: Cloudflare.R2R2BucketJob
        public let success: CloudflareContracts25.Accounts.R2.Buckets.Jobs.Reply.Create.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [String], result: Cloudflare.R2R2BucketJob) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [String], result: Cloudflare.R2R2BucketJob, success: CloudflareContracts25.Accounts.R2.Buckets.Jobs.Reply.Create.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Jobs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAccountIdBucketNameJobId: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [String]
        public var result: Cloudflare.R2R2BucketJob
        public let success: CloudflareContracts25.Accounts.R2.Buckets.Jobs.Reply.GetAccountIdBucketNameJobId.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [String], result: Cloudflare.R2R2BucketJob) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [String],
            result: Cloudflare.R2R2BucketJob,
            success: CloudflareContracts25.Accounts.R2.Buckets.Jobs.Reply.GetAccountIdBucketNameJobId.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Jobs.Request.GetAccountIdBucketNameQuery.JobType {
    public var description: String { rawValue }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Jobs.Request.GetAccountIdBucketNameQuery.Status {
    public var description: String { rawValue }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Jobs.Request.GetAccountIdBucketNameQuery {
    public enum JobType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case prefixDelete
        case storageClassMigration
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Jobs.Request.GetAccountIdBucketNameQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case enqueued = "ENQUEUED"
        case running = "RUNNING"
        case completed = "COMPLETED"
        case failed = "FAILED"
        case cancelled = "CANCELLED"
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Jobs.Request.GetAccountIdBucketNameQueryHeaders.Values.CfR2Jurisdiction {
    public var description: String { rawValue }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Jobs.Request.GetAccountIdBucketNameQueryHeaders.Values {
    public enum CfR2Jurisdiction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `default`
        case eu
        case us
        case fedramp
        case fedrampHigh = "fedramp-high"
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Jobs.Request.GetAccountIdBucketNameQueryHeaders {
    public static var names: [String] { ["cf-r2-jurisdiction"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(cfR2Jurisdiction: values.cfR2Jurisdiction)
    }

    public var values: Values { .init(cfR2Jurisdiction: cfR2Jurisdiction) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Jobs.Request.GetAccountIdBucketNameQueryHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("cf-r2-jurisdiction")
        public var cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Jobs.Request.GetAccountIdBucketNameQueryHeaders.Values.CfR2Jurisdiction?

        public init(cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Jobs.Request.GetAccountIdBucketNameQueryHeaders.Values.CfR2Jurisdiction? = nil) {
            self.cfR2Jurisdiction = cfR2Jurisdiction
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Jobs.Reply.GetAccountIdBucketNameQuery.Success {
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

extension CloudflareContracts25.Accounts.R2.Buckets.Jobs.Reply.GetAccountIdBucketNameQuery {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Jobs.Request.CreateHeaders.Values.CfR2Jurisdiction {
    public var description: String { rawValue }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Jobs.Request.CreateHeaders.Values {
    public enum CfR2Jurisdiction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `default`
        case eu
        case us
        case fedramp
        case fedrampHigh = "fedramp-high"
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Jobs.Request.CreateHeaders {
    public static var names: [String] { ["cf-r2-jurisdiction", "cf-r2-data-catalog-check"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(cfR2Jurisdiction: values.cfR2Jurisdiction, cfR2DataCatalogCheck: values.cfR2DataCatalogCheck)
    }

    public var values: Values { .init(cfR2Jurisdiction: cfR2Jurisdiction, cfR2DataCatalogCheck: cfR2DataCatalogCheck) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Jobs.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("cf-r2-jurisdiction")
        public var cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Jobs.Request.CreateHeaders.Values.CfR2Jurisdiction?
        @Named("cf-r2-data-catalog-check")
        public var cfR2DataCatalogCheck: String?

        public init(cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Jobs.Request.CreateHeaders.Values.CfR2Jurisdiction? = nil, cfR2DataCatalogCheck: String? = nil) {
            self.cfR2Jurisdiction = cfR2Jurisdiction
            self.cfR2DataCatalogCheck = cfR2DataCatalogCheck
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Jobs.Request.CreateBody {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["jobType"] == .string("prefixDelete") { return .r2CreatePrefixDeleteJobRequest(try Cloudflare.R2CreatePrefixDeleteJobRequest.coder.parse(json: json)) }
                if json.isObject && json["jobType"] == .string("storageClassMigration") {
                    return .r2CreateStorageClassMigrationJobRequest(try Cloudflare.R2CreateStorageClassMigrationJobRequest.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .r2CreatePrefixDeleteJobRequest(let value): try Cloudflare.R2CreatePrefixDeleteJobRequest.coder.json(value)
                case .r2CreateStorageClassMigrationJobRequest(let value): try Cloudflare.R2CreateStorageClassMigrationJobRequest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Jobs.Reply.Create.Success {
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

extension CloudflareContracts25.Accounts.R2.Buckets.Jobs.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Jobs.Request.GetAccountIdBucketNameJobIdHeaders.Values.CfR2Jurisdiction {
    public var description: String { rawValue }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Jobs.Request.GetAccountIdBucketNameJobIdHeaders.Values {
    public enum CfR2Jurisdiction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `default`
        case eu
        case us
        case fedramp
        case fedrampHigh = "fedramp-high"
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Jobs.Request.GetAccountIdBucketNameJobIdHeaders {
    public static var names: [String] { ["cf-r2-jurisdiction"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(cfR2Jurisdiction: values.cfR2Jurisdiction)
    }

    public var values: Values { .init(cfR2Jurisdiction: cfR2Jurisdiction) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Jobs.Request.GetAccountIdBucketNameJobIdHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("cf-r2-jurisdiction")
        public var cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Jobs.Request.GetAccountIdBucketNameJobIdHeaders.Values.CfR2Jurisdiction?

        public init(cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Jobs.Request.GetAccountIdBucketNameJobIdHeaders.Values.CfR2Jurisdiction? = nil) {
            self.cfR2Jurisdiction = cfR2Jurisdiction
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Jobs.Reply.GetAccountIdBucketNameJobId.Success {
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

extension CloudflareContracts25.Accounts.R2.Buckets.Jobs.Reply.GetAccountIdBucketNameJobId {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
