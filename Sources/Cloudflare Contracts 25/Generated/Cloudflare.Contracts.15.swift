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

extension CloudflareContracts25.Accounts.R2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Buckets: Buckets.Interface, Sendable {
        public protocol Interface {
            var cors: CloudflareContracts25.Accounts.R2.Buckets.Cors { get }
            var customDomains: CloudflareContracts25.Accounts.R2.Buckets.CustomDomains { get }
            var domains: CloudflareContracts25.Accounts.R2.Buckets.Domains { get }
            var jobs: CloudflareContracts25.Accounts.R2.Buckets.Jobs { get }
            var lifecycle: CloudflareContracts25.Accounts.R2.Buckets.Lifecycle { get }
            var localUploads: CloudflareContracts25.Accounts.R2.Buckets.LocalUploads { get }
            var lock: CloudflareContracts25.Accounts.R2.Buckets.Lock { get }
            var objects: CloudflareContracts25.Accounts.R2.Buckets.Objects { get }
            var sippy: CloudflareContracts25.Accounts.R2.Buckets.Sippy { get }
            func get(
                accountId: String,
                _ query: CloudflareContracts25.Accounts.R2.Buckets.Request.GetAccountIdQuery,
                _ headers: CloudflareContracts25.Accounts.R2.Buckets.Request.GetAccountIdQueryHeaders
            ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2.Buckets.Reply.GetAccountIdQuery
            func create(
                accountId: String,
                _ headers: CloudflareContracts25.Accounts.R2.Buckets.Request.CreateHeaders,
                _ request: CloudflareContracts25.Accounts.R2.Buckets.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2.Buckets.Reply.Create
            func get(
                accountId: String,
                bucketName: String,
                _ headers: CloudflareContracts25.Accounts.R2.Buckets.Request.GetAccountIdBucketNameHeaders
            ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2.Buckets.Reply.GetAccountIdBucketName
            func replace(
                accountId: String,
                bucketName: String,
                _ headers: CloudflareContracts25.Accounts.R2.Buckets.Request.ReplaceHeaders
            ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2.Buckets.Reply.Replace
            func update(
                accountId: String,
                bucketName: String,
                _ headers: CloudflareContracts25.Accounts.R2.Buckets.Request.UpdateHeaders
            ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2.Buckets.Reply.Update
            func delete(accountId: String, bucketName: String, _ headers: CloudflareContracts25.Accounts.R2.Buckets.Request.DeleteHeaders) async throws(Cloudflare.Failure) -> Cloudflare.R2V4Response
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets: HTTP.Interface {}

extension CloudflareContracts25.Accounts.R2.Buckets.GetAccountIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "r2/buckets"
        HTTP.Query.form(CloudflareContracts25.Accounts.R2.Buckets.Request.GetAccountIdQuery.self)
        HTTP.Header.record(CloudflareContracts25.Accounts.R2.Buckets.Request.GetAccountIdQueryHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts25.Accounts.R2.Buckets.Reply.GetAccountIdQuery.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts25.Accounts.R2.Buckets.Reply.GetAccountIdQuery.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "r2/buckets"
        HTTP.Header.record(CloudflareContracts25.Accounts.R2.Buckets.Request.CreateHeaders.self)
        HTTP.Body.json(CloudflareContracts25.Accounts.R2.Buckets.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts25.Accounts.R2.Buckets.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts25.Accounts.R2.Buckets.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.GetAccountIdBucketName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "r2/buckets"
        \.bucketName
        HTTP.Header.record(CloudflareContracts25.Accounts.R2.Buckets.Request.GetAccountIdBucketNameHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts25.Accounts.R2.Buckets.Reply.GetAccountIdBucketName.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts25.Accounts.R2.Buckets.Reply.GetAccountIdBucketName.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "r2/buckets"
        \.bucketName
        HTTP.Header.record(CloudflareContracts25.Accounts.R2.Buckets.Request.ReplaceHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts25.Accounts.R2.Buckets.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts25.Accounts.R2.Buckets.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "r2/buckets"
        \.bucketName
        HTTP.Header.record(CloudflareContracts25.Accounts.R2.Buckets.Request.UpdateHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts25.Accounts.R2.Buckets.Reply.Update.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts25.Accounts.R2.Buckets.Reply.Update.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "r2/buckets"
        \.bucketName
        HTTP.Header.record(CloudflareContracts25.Accounts.R2.Buckets.Request.DeleteHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.R2V4Response.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.R2V4Response.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets {
    public enum Request {}
}

extension CloudflareContracts25.Accounts.R2.Buckets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAccountIdQuery: Hashable, Sendable, Form.Coded {
        public var nameContains: String?
        public var startAfter: String?
        public var perPage: Int64?
        public var order: String?
        public var direction: CloudflareContracts25.Accounts.R2.Buckets.Request.GetAccountIdQuery.Direction?
        public var cursor: String?

        public init(
            nameContains: String? = nil,
            startAfter: String? = nil,
            perPage: Int64? = nil,
            order: String? = nil,
            direction: CloudflareContracts25.Accounts.R2.Buckets.Request.GetAccountIdQuery.Direction? = nil,
            cursor: String? = nil
        ) {
            self.nameContains = nameContains
            self.startAfter = startAfter
            self.perPage = perPage
            self.order = order
            self.direction = direction
            self.cursor = cursor
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Request {
    public struct GetAccountIdQueryHeaders: Hashable, HTTP.Header.Record {
        public var cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Request.GetAccountIdQueryHeaders.Values.CfR2Jurisdiction?

        public init(cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Request.GetAccountIdQueryHeaders.Values.CfR2Jurisdiction? = nil) {
            self.cfR2Jurisdiction = cfR2Jurisdiction
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Request {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Request.CreateHeaders.Values.CfR2Jurisdiction?

        public init(cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Request.CreateHeaders.Values.CfR2Jurisdiction? = nil) {
            self.cfR2Jurisdiction = cfR2Jurisdiction
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("locationHint")
        public var locationHint: CloudflareContracts25.Accounts.R2.Buckets.Request.Create.LocationHint?
        @Named("storageClass")
        public var storageClass: CloudflareContracts25.Accounts.R2.Buckets.Request.Create.StorageClass?

        public init(
            name: String,
            locationHint: CloudflareContracts25.Accounts.R2.Buckets.Request.Create.LocationHint? = nil,
            storageClass: CloudflareContracts25.Accounts.R2.Buckets.Request.Create.StorageClass? = nil
        ) {
            self.name = name
            self.locationHint = locationHint
            self.storageClass = storageClass
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Request {
    public struct GetAccountIdBucketNameHeaders: Hashable, HTTP.Header.Record {
        public var cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Request.GetAccountIdBucketNameHeaders.Values.CfR2Jurisdiction?

        public init(cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Request.GetAccountIdBucketNameHeaders.Values.CfR2Jurisdiction? = nil) {
            self.cfR2Jurisdiction = cfR2Jurisdiction
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Request {
    public struct ReplaceHeaders: Hashable, HTTP.Header.Record {
        public var cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Request.ReplaceHeaders.Values.CfR2Jurisdiction?
        public var cfR2StorageClass: CloudflareContracts25.Accounts.R2.Buckets.Request.ReplaceHeaders.Values.CfR2StorageClass?

        public init(
            cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Request.ReplaceHeaders.Values.CfR2Jurisdiction? = nil,
            cfR2StorageClass: CloudflareContracts25.Accounts.R2.Buckets.Request.ReplaceHeaders.Values.CfR2StorageClass? = nil
        ) {
            self.cfR2Jurisdiction = cfR2Jurisdiction
            self.cfR2StorageClass = cfR2StorageClass
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Request {
    public struct UpdateHeaders: Hashable, HTTP.Header.Record {
        public var cfR2StorageClass: CloudflareContracts25.Accounts.R2.Buckets.Request.UpdateHeaders.Values.CfR2StorageClass
        public var cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Request.UpdateHeaders.Values.CfR2Jurisdiction?

        public init(
            cfR2StorageClass: CloudflareContracts25.Accounts.R2.Buckets.Request.UpdateHeaders.Values.CfR2StorageClass,
            cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Request.UpdateHeaders.Values.CfR2Jurisdiction? = nil
        ) {
            self.cfR2StorageClass = cfR2StorageClass
            self.cfR2Jurisdiction = cfR2Jurisdiction
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Request {
    public struct DeleteHeaders: Hashable, HTTP.Header.Record {
        public var cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Request.DeleteHeaders.Values.CfR2Jurisdiction?

        public init(cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Request.DeleteHeaders.Values.CfR2Jurisdiction? = nil) {
            self.cfR2Jurisdiction = cfR2Jurisdiction
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets {
    public enum Reply {}
}

extension CloudflareContracts25.Accounts.R2.Buckets.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAccountIdQuery: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [String]
        public var result: CloudflareContracts25.Accounts.R2.Buckets.Reply.GetAccountIdQuery.Result
        public let success: CloudflareContracts25.Accounts.R2.Buckets.Reply.GetAccountIdQuery.Success
        public var resultInfo: Cloudflare.R2ResultInfo

        public init(errors: [Cloudflare.CodedMessage], messages: [String], result: CloudflareContracts25.Accounts.R2.Buckets.Reply.GetAccountIdQuery.Result, resultInfo: Cloudflare.R2ResultInfo) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [String],
            result: CloudflareContracts25.Accounts.R2.Buckets.Reply.GetAccountIdQuery.Result,
            success: CloudflareContracts25.Accounts.R2.Buckets.Reply.GetAccountIdQuery.Success,
            resultInfo: Cloudflare.R2ResultInfo
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [String]
        public var result: Cloudflare.R2Bucket
        public let success: CloudflareContracts25.Accounts.R2.Buckets.Reply.Create.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [String], result: Cloudflare.R2Bucket) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [String], result: Cloudflare.R2Bucket, success: CloudflareContracts25.Accounts.R2.Buckets.Reply.Create.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAccountIdBucketName: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [String]
        public var result: Cloudflare.R2Bucket
        public let success: CloudflareContracts25.Accounts.R2.Buckets.Reply.GetAccountIdBucketName.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [String], result: Cloudflare.R2Bucket) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [String], result: Cloudflare.R2Bucket, success: CloudflareContracts25.Accounts.R2.Buckets.Reply.GetAccountIdBucketName.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [String]
        public var result: Cloudflare.R2Bucket
        public let success: CloudflareContracts25.Accounts.R2.Buckets.Reply.Replace.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [String], result: Cloudflare.R2Bucket) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [String], result: Cloudflare.R2Bucket, success: CloudflareContracts25.Accounts.R2.Buckets.Reply.Replace.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [String]
        public var result: Cloudflare.R2Bucket
        public let success: CloudflareContracts25.Accounts.R2.Buckets.Reply.Update.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [String], result: Cloudflare.R2Bucket) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [String], result: Cloudflare.R2Bucket, success: CloudflareContracts25.Accounts.R2.Buckets.Reply.Update.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Request.GetAccountIdQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Request.GetAccountIdQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Request.GetAccountIdQueryHeaders.Values.CfR2Jurisdiction {
    public var description: String { rawValue }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Request.GetAccountIdQueryHeaders.Values {
    public enum CfR2Jurisdiction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `default`
        case eu
        case us
        case fedramp
        case fedrampHigh = "fedramp-high"
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Request.GetAccountIdQueryHeaders {
    public static var names: [String] { ["cf-r2-jurisdiction"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(cfR2Jurisdiction: values.cfR2Jurisdiction)
    }

    public var values: Values { .init(cfR2Jurisdiction: cfR2Jurisdiction) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Request.GetAccountIdQueryHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("cf-r2-jurisdiction")
        public var cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Request.GetAccountIdQueryHeaders.Values.CfR2Jurisdiction?

        public init(cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Request.GetAccountIdQueryHeaders.Values.CfR2Jurisdiction? = nil) {
            self.cfR2Jurisdiction = cfR2Jurisdiction
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Reply.GetAccountIdQuery.Success {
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

extension CloudflareContracts25.Accounts.R2.Buckets.Reply.GetAccountIdQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var buckets: [Cloudflare.R2Bucket]

        public init(buckets: [Cloudflare.R2Bucket]) {
            self.buckets = buckets
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Reply.GetAccountIdQuery {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Request.CreateHeaders.Values.CfR2Jurisdiction {
    public var description: String { rawValue }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Request.CreateHeaders.Values {
    public enum CfR2Jurisdiction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `default`
        case eu
        case us
        case fedramp
        case fedrampHigh = "fedramp-high"
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Request.CreateHeaders {
    public static var names: [String] { ["cf-r2-jurisdiction"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(cfR2Jurisdiction: values.cfR2Jurisdiction)
    }

    public var values: Values { .init(cfR2Jurisdiction: cfR2Jurisdiction) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("cf-r2-jurisdiction")
        public var cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Request.CreateHeaders.Values.CfR2Jurisdiction?

        public init(cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Request.CreateHeaders.Values.CfR2Jurisdiction? = nil) {
            self.cfR2Jurisdiction = cfR2Jurisdiction
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Request.Create.LocationHint {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "apac": .apac
            case "eeur": .eeur
            case "enam": .enam
            case "weur": .weur
            case "wnam": .wnam
            case "oc": .oc
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .apac: "apac"
        case .eeur: "eeur"
        case .enam: "enam"
        case .weur: "weur"
        case .wnam: "wnam"
        case .oc: "oc"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Request.Create.StorageClass {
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

extension CloudflareContracts25.Accounts.R2.Buckets.Request.Create {
    public enum LocationHint: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case apac
        case eeur
        case enam
        case weur
        case wnam
        case oc
        case other(String)
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Request.Create {
    public enum StorageClass: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case infrequentAccess
        case other(String)
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Reply.Create.Success {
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

extension CloudflareContracts25.Accounts.R2.Buckets.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Request.GetAccountIdBucketNameHeaders.Values.CfR2Jurisdiction {
    public var description: String { rawValue }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Request.GetAccountIdBucketNameHeaders.Values {
    public enum CfR2Jurisdiction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `default`
        case eu
        case us
        case fedramp
        case fedrampHigh = "fedramp-high"
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Request.GetAccountIdBucketNameHeaders {
    public static var names: [String] { ["cf-r2-jurisdiction"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(cfR2Jurisdiction: values.cfR2Jurisdiction)
    }

    public var values: Values { .init(cfR2Jurisdiction: cfR2Jurisdiction) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Request.GetAccountIdBucketNameHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("cf-r2-jurisdiction")
        public var cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Request.GetAccountIdBucketNameHeaders.Values.CfR2Jurisdiction?

        public init(cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Request.GetAccountIdBucketNameHeaders.Values.CfR2Jurisdiction? = nil) {
            self.cfR2Jurisdiction = cfR2Jurisdiction
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Reply.GetAccountIdBucketName.Success {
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

extension CloudflareContracts25.Accounts.R2.Buckets.Reply.GetAccountIdBucketName {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Request.ReplaceHeaders.Values.CfR2Jurisdiction {
    public var description: String { rawValue }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Request.ReplaceHeaders.Values.CfR2StorageClass {
    public var description: String { rawValue }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Request.ReplaceHeaders.Values {
    public enum CfR2Jurisdiction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `default`
        case eu
        case us
        case fedramp
        case fedrampHigh = "fedramp-high"
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Request.ReplaceHeaders.Values {
    public enum CfR2StorageClass: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case standard = "Standard"
        case infrequentAccess = "InfrequentAccess"
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Request.ReplaceHeaders {
    public static var names: [String] { ["cf-r2-jurisdiction", "cf-r2-storage-class"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(cfR2Jurisdiction: values.cfR2Jurisdiction, cfR2StorageClass: values.cfR2StorageClass)
    }

    public var values: Values { .init(cfR2Jurisdiction: cfR2Jurisdiction, cfR2StorageClass: cfR2StorageClass) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Request.ReplaceHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("cf-r2-jurisdiction")
        public var cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Request.ReplaceHeaders.Values.CfR2Jurisdiction?
        @Named("cf-r2-storage-class")
        public var cfR2StorageClass: CloudflareContracts25.Accounts.R2.Buckets.Request.ReplaceHeaders.Values.CfR2StorageClass?

        public init(
            cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Request.ReplaceHeaders.Values.CfR2Jurisdiction? = nil,
            cfR2StorageClass: CloudflareContracts25.Accounts.R2.Buckets.Request.ReplaceHeaders.Values.CfR2StorageClass? = nil
        ) {
            self.cfR2Jurisdiction = cfR2Jurisdiction
            self.cfR2StorageClass = cfR2StorageClass
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Reply.Replace.Success {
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

extension CloudflareContracts25.Accounts.R2.Buckets.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Request.UpdateHeaders.Values.CfR2Jurisdiction {
    public var description: String { rawValue }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Request.UpdateHeaders.Values.CfR2StorageClass {
    public var description: String { rawValue }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Request.UpdateHeaders.Values {
    public enum CfR2Jurisdiction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `default`
        case eu
        case us
        case fedramp
        case fedrampHigh = "fedramp-high"
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Request.UpdateHeaders.Values {
    public enum CfR2StorageClass: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case standard = "Standard"
        case infrequentAccess = "InfrequentAccess"
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Request.UpdateHeaders {
    public static var names: [String] { ["cf-r2-jurisdiction", "cf-r2-storage-class"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(cfR2StorageClass: values.cfR2StorageClass, cfR2Jurisdiction: values.cfR2Jurisdiction)
    }

    public var values: Values { .init(cfR2StorageClass: cfR2StorageClass, cfR2Jurisdiction: cfR2Jurisdiction) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("cf-r2-storage-class")
        public var cfR2StorageClass: CloudflareContracts25.Accounts.R2.Buckets.Request.UpdateHeaders.Values.CfR2StorageClass
        @Named("cf-r2-jurisdiction")
        public var cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Request.UpdateHeaders.Values.CfR2Jurisdiction?

        public init(
            cfR2StorageClass: CloudflareContracts25.Accounts.R2.Buckets.Request.UpdateHeaders.Values.CfR2StorageClass,
            cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Request.UpdateHeaders.Values.CfR2Jurisdiction? = nil
        ) {
            self.cfR2StorageClass = cfR2StorageClass
            self.cfR2Jurisdiction = cfR2Jurisdiction
        }
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Reply.Update.Success {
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

extension CloudflareContracts25.Accounts.R2.Buckets.Reply.Update {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Request.DeleteHeaders.Values.CfR2Jurisdiction {
    public var description: String { rawValue }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Request.DeleteHeaders.Values {
    public enum CfR2Jurisdiction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `default`
        case eu
        case us
        case fedramp
        case fedrampHigh = "fedramp-high"
    }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Request.DeleteHeaders {
    public static var names: [String] { ["cf-r2-jurisdiction"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(cfR2Jurisdiction: values.cfR2Jurisdiction)
    }

    public var values: Values { .init(cfR2Jurisdiction: cfR2Jurisdiction) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts25.Accounts.R2.Buckets.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("cf-r2-jurisdiction")
        public var cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Request.DeleteHeaders.Values.CfR2Jurisdiction?

        public init(cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Request.DeleteHeaders.Values.CfR2Jurisdiction? = nil) {
            self.cfR2Jurisdiction = cfR2Jurisdiction
        }
    }
}
