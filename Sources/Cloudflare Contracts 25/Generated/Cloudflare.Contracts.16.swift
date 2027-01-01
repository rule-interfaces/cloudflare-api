public import Byte
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_2
public import Cloudflare_Types_3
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

extension CloudflareContracts25.Accounts.R2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Metrics: Metrics.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2.Metrics.Reply.Get
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Metrics: HTTP.Interface {}

extension CloudflareContracts25.Accounts.R2.Metrics.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "r2/metrics"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts25.Accounts.R2.Metrics.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts25.Accounts.R2.Metrics.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts25.Accounts.R2.Metrics {
    public enum Reply {}
}

extension CloudflareContracts25.Accounts.R2.Metrics.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [String]
        public var result: Cloudflare.R2AccountLevelMetrics
        public let success: CloudflareContracts25.Accounts.R2.Metrics.Reply.Get.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [String], result: Cloudflare.R2AccountLevelMetrics) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [String], result: Cloudflare.R2AccountLevelMetrics, success: CloudflareContracts25.Accounts.R2.Metrics.Reply.Get.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Metrics.Reply.Get.Success {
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

extension CloudflareContracts25.Accounts.R2.Metrics.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts25.Accounts.R2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TempAccessCredentials: TempAccessCredentials.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ headers: CloudflareContracts25.Accounts.R2.TempAccessCredentials.Request.CreateHeaders,
                _ request: CloudflareContracts25.Accounts.R2.TempAccessCredentials.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2.TempAccessCredentials.Reply.Create
        }
    }
}

extension CloudflareContracts25.Accounts.R2.TempAccessCredentials: HTTP.Interface {}

extension CloudflareContracts25.Accounts.R2.TempAccessCredentials.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "r2/temp-access-credentials"
        HTTP.Header.record(CloudflareContracts25.Accounts.R2.TempAccessCredentials.Request.CreateHeaders.self)
        HTTP.Body.json(CloudflareContracts25.Accounts.R2.TempAccessCredentials.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts25.Accounts.R2.TempAccessCredentials.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts25.Accounts.R2.TempAccessCredentials.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts25.Accounts.R2.TempAccessCredentials {
    public enum Request {}
}

extension CloudflareContracts25.Accounts.R2.TempAccessCredentials.Request {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.TempAccessCredentials.Request.CreateHeaders.Values.CfR2Jurisdiction?

        public init(cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.TempAccessCredentials.Request.CreateHeaders.Values.CfR2Jurisdiction? = nil) {
            self.cfR2Jurisdiction = cfR2Jurisdiction
        }
    }
}

extension CloudflareContracts25.Accounts.R2.TempAccessCredentials.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var bucket: String
        @Named("parentAccessKeyId")
        public var parentAccessKeyId: String
        @Named("ttlSeconds")
        public var ttlSeconds: Int64
        public var actions: [CloudflareContracts25.Accounts.R2.TempAccessCredentials.Request.Create.Actions]?
        public var objects: [String]?
        public var permission: CloudflareContracts25.Accounts.R2.TempAccessCredentials.Request.Create.Permission?
        public var prefixes: [String]?

        public init(
            bucket: String,
            parentAccessKeyId: String,
            ttlSeconds: Int64,
            actions: [CloudflareContracts25.Accounts.R2.TempAccessCredentials.Request.Create.Actions]? = nil,
            objects: [String]? = nil,
            permission: CloudflareContracts25.Accounts.R2.TempAccessCredentials.Request.Create.Permission? = nil,
            prefixes: [String]? = nil
        ) {
            self.bucket = bucket
            self.parentAccessKeyId = parentAccessKeyId
            self.ttlSeconds = ttlSeconds
            self.actions = actions
            self.objects = objects
            self.permission = permission
            self.prefixes = prefixes
        }
    }
}

extension CloudflareContracts25.Accounts.R2.TempAccessCredentials {
    public enum Reply {}
}

extension CloudflareContracts25.Accounts.R2.TempAccessCredentials.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [String]
        public var result: Cloudflare.R2TempAccessCredsResponse
        public let success: CloudflareContracts25.Accounts.R2.TempAccessCredentials.Reply.Create.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [String], result: Cloudflare.R2TempAccessCredsResponse) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [String],
            result: Cloudflare.R2TempAccessCredsResponse,
            success: CloudflareContracts25.Accounts.R2.TempAccessCredentials.Reply.Create.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts25.Accounts.R2.TempAccessCredentials.Request.CreateHeaders.Values.CfR2Jurisdiction {
    public var description: String { rawValue }
}

extension CloudflareContracts25.Accounts.R2.TempAccessCredentials.Request.CreateHeaders.Values {
    public enum CfR2Jurisdiction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `default`
        case eu
        case us
        case fedramp
        case fedrampHigh = "fedramp-high"
    }
}

extension CloudflareContracts25.Accounts.R2.TempAccessCredentials.Request.CreateHeaders {
    public static var names: [String] { ["cf-r2-jurisdiction"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(cfR2Jurisdiction: values.cfR2Jurisdiction)
    }

    public var values: Values { .init(cfR2Jurisdiction: cfR2Jurisdiction) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts25.Accounts.R2.TempAccessCredentials.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("cf-r2-jurisdiction")
        public var cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.TempAccessCredentials.Request.CreateHeaders.Values.CfR2Jurisdiction?

        public init(cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.TempAccessCredentials.Request.CreateHeaders.Values.CfR2Jurisdiction? = nil) {
            self.cfR2Jurisdiction = cfR2Jurisdiction
        }
    }
}

extension CloudflareContracts25.Accounts.R2.TempAccessCredentials.Request.Create.Actions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "HeadBucket": .headBucket
            case "HeadObject": .headObject
            case "GetObject": .getObject
            case "GetBucketLocation": .getBucketLocation
            case "ListObjectsV1": .listObjectsV1
            case "ListObjectsV2": .listObjectsV2
            case "ListMultipartUploads": .listMultipartUploads
            case "ListParts": .listParts
            case "PutObject": .putObject
            case "DeleteObject": .deleteObject
            case "DeleteObjects": .deleteObjects
            case "DeleteObjectsByPrefix": .deleteObjectsByPrefix
            case "CopyObject": .copyObject
            case "CreateMultipartUpload": .createMultipartUpload
            case "UploadPart": .uploadPart
            case "UploadPartCopy": .uploadPartCopy
            case "AbortMultipartUpload": .abortMultipartUpload
            case "CompleteMultipartUpload": .completeMultipartUpload
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .headBucket: "HeadBucket"
        case .headObject: "HeadObject"
        case .getObject: "GetObject"
        case .getBucketLocation: "GetBucketLocation"
        case .listObjectsV1: "ListObjectsV1"
        case .listObjectsV2: "ListObjectsV2"
        case .listMultipartUploads: "ListMultipartUploads"
        case .listParts: "ListParts"
        case .putObject: "PutObject"
        case .deleteObject: "DeleteObject"
        case .deleteObjects: "DeleteObjects"
        case .deleteObjectsByPrefix: "DeleteObjectsByPrefix"
        case .copyObject: "CopyObject"
        case .createMultipartUpload: "CreateMultipartUpload"
        case .uploadPart: "UploadPart"
        case .uploadPartCopy: "UploadPartCopy"
        case .abortMultipartUpload: "AbortMultipartUpload"
        case .completeMultipartUpload: "CompleteMultipartUpload"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts25.Accounts.R2.TempAccessCredentials.Request.Create.Permission {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "admin-read-write": .adminReadWrite
            case "admin-read-only": .adminReadOnly
            case "object-read-write": .objectReadWrite
            case "object-read-only": .objectReadOnly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .adminReadWrite: "admin-read-write"
        case .adminReadOnly: "admin-read-only"
        case .objectReadWrite: "object-read-write"
        case .objectReadOnly: "object-read-only"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts25.Accounts.R2.TempAccessCredentials.Request.Create {
    public enum Actions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case headBucket
        case headObject
        case getObject
        case getBucketLocation
        case listObjectsV1
        case listObjectsV2
        case listMultipartUploads
        case listParts
        case putObject
        case deleteObject
        case deleteObjects
        case deleteObjectsByPrefix
        case copyObject
        case createMultipartUpload
        case uploadPart
        case uploadPartCopy
        case abortMultipartUpload
        case completeMultipartUpload
        case other(String)
    }
}

extension CloudflareContracts25.Accounts.R2.TempAccessCredentials.Request.Create {
    public enum Permission: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adminReadWrite
        case adminReadOnly
        case objectReadWrite
        case objectReadOnly
        case other(String)
    }
}

extension CloudflareContracts25.Accounts.R2.TempAccessCredentials.Reply.Create.Success {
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

extension CloudflareContracts25.Accounts.R2.TempAccessCredentials.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts25.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct R2: R2.Interface, Sendable {
        public protocol Interface {
            var buckets: CloudflareContracts25.Accounts.R2.Buckets { get }
            var metrics: CloudflareContracts25.Accounts.R2.Metrics { get }
            var tempAccessCredentials: CloudflareContracts25.Accounts.R2.TempAccessCredentials { get }
        }
    }
}

extension CloudflareContracts25.Accounts.R2: HTTP.Interface {}

extension CloudflareContracts25.Accounts.Receipts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Pdf: Pdf.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, receiptId: String, _ query: CloudflareContracts25.Accounts.Receipts.Pdf.Request.GetQuery) async throws(Cloudflare.Failure) -> [Byte]
        }
    }
}

extension CloudflareContracts25.Accounts.Receipts.Pdf: HTTP.Interface {}

extension CloudflareContracts25.Accounts.Receipts.Pdf.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "receipts"
        \.receiptId
        "pdf"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/pdf"))
        HTTP.Query.form(CloudflareContracts25.Accounts.Receipts.Pdf.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.Octets(type: "application", subtype: "pdf"), or: Cloudflare.Failure.refusal)
    }
}

extension CloudflareContracts25.Accounts.Receipts.Pdf {
    public enum Request {}
}

extension CloudflareContracts25.Accounts.Receipts.Pdf.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var doctype: String?

        public init(doctype: String? = nil) {
            self.doctype = doctype
        }
    }
}

extension CloudflareContracts25.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Receipts: Receipts.Interface, Sendable {
        public protocol Interface {
            var pdf: CloudflareContracts25.Accounts.Receipts.Pdf { get }
        }
    }
}

extension CloudflareContracts25.Accounts.Receipts: HTTP.Interface {}
