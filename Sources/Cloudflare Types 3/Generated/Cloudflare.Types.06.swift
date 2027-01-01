public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_3986
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2SlurperJobResponse: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: String?
        @Named("finishedAt")
        public var finishedAt: String?
        public var id: String?
        public var overwrite: Bool?
        public var source: Cloudflare.R2SlurperJobResponse.Source?
        public var status: Cloudflare.R2SlurperJobResponse.Status?
        public var target: Cloudflare.R2SlurperJobResponse.Target?

        public init(
            createdAt: String? = nil,
            finishedAt: String? = nil,
            id: String? = nil,
            overwrite: Bool? = nil,
            source: Cloudflare.R2SlurperJobResponse.Source? = nil,
            status: Cloudflare.R2SlurperJobResponse.Status? = nil,
            target: Cloudflare.R2SlurperJobResponse.Target? = nil
        ) {
            self.createdAt = createdAt
            self.finishedAt = finishedAt
            self.id = id
            self.overwrite = overwrite
            self.source = source
            self.status = status
            self.target = target
        }
    }
}

extension Cloudflare.R2SlurperJobResponse.Source.R2SourceResponseSchema.Jurisdiction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "default": .`default`
            case "eu": .eu
            case "us": .us
            case "fedramp": .fedramp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`default`: "default"
        case .eu: "eu"
        case .us: "us"
        case .fedramp: "fedramp"
        case .other(let value): value
        }
    }
}

extension Cloudflare.R2SlurperJobResponse.Source.R2SourceResponseSchema {
    public enum Jurisdiction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case eu
        case us
        case fedramp
        case other(String)
    }
}

extension Cloudflare.R2SlurperJobResponse.Source {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .s3SourceResponseSchema(try Cloudflare.R2SlurperJobResponse.Source.S3SourceResponseSchema.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .gcsSourceResponseSchema(try Cloudflare.R2SlurperJobResponse.Source.GcsSourceResponseSchema.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .r2SourceResponseSchema(try Cloudflare.R2SlurperJobResponse.Source.R2SourceResponseSchema.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .s3SourceResponseSchema(let value): try Cloudflare.R2SlurperJobResponse.Source.S3SourceResponseSchema.coder.json(value)
                case .gcsSourceResponseSchema(let value): try Cloudflare.R2SlurperJobResponse.Source.GcsSourceResponseSchema.coder.json(value)
                case .r2SourceResponseSchema(let value): try Cloudflare.R2SlurperJobResponse.Source.R2SourceResponseSchema.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.R2SlurperJobResponse.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct S3SourceResponseSchema: Hashable, Sendable, JSON.Coded {
        public var bucket: String?
        public var endpoint: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var keys: [String]?
        @Named("pathPrefix")
        public var pathPrefix: String?
        public var vendor: String?

        public init(bucket: String? = nil, endpoint: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, keys: [String]? = nil, pathPrefix: String? = nil, vendor: String? = nil) {
            self.bucket = bucket
            self.endpoint = endpoint
            self.keys = keys
            self.pathPrefix = pathPrefix
            self.vendor = vendor
        }
    }
}

extension Cloudflare.R2SlurperJobResponse.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GcsSourceResponseSchema: Hashable, Sendable, JSON.Coded {
        public var bucket: String?
        public var keys: [String]?
        @Named("pathPrefix")
        public var pathPrefix: String?
        public var vendor: String?

        public init(bucket: String? = nil, keys: [String]? = nil, pathPrefix: String? = nil, vendor: String? = nil) {
            self.bucket = bucket
            self.keys = keys
            self.pathPrefix = pathPrefix
            self.vendor = vendor
        }
    }
}

extension Cloudflare.R2SlurperJobResponse.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2SourceResponseSchema: Hashable, Sendable, JSON.Coded {
        public var bucket: String?
        public var jurisdiction: Cloudflare.R2SlurperJobResponse.Source.R2SourceResponseSchema.Jurisdiction?
        public var keys: [String]?
        @Named("pathPrefix")
        public var pathPrefix: String?
        public var vendor: String?

        public init(
            bucket: String? = nil,
            jurisdiction: Cloudflare.R2SlurperJobResponse.Source.R2SourceResponseSchema.Jurisdiction? = nil,
            keys: [String]? = nil,
            pathPrefix: String? = nil,
            vendor: String? = nil
        ) {
            self.bucket = bucket
            self.jurisdiction = jurisdiction
            self.keys = keys
            self.pathPrefix = pathPrefix
            self.vendor = vendor
        }
    }
}

extension Cloudflare.R2SlurperJobResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "running": .running
            case "paused": .paused
            case "aborted": .aborted
            case "completed": .completed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .running: "running"
        case .paused: "paused"
        case .aborted: "aborted"
        case .completed: "completed"
        case .other(let value): value
        }
    }
}

extension Cloudflare.R2SlurperJobResponse.Target.Jurisdiction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "default": .`default`
            case "eu": .eu
            case "us": .us
            case "fedramp": .fedramp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`default`: "default"
        case .eu: "eu"
        case .us: "us"
        case .fedramp: "fedramp"
        case .other(let value): value
        }
    }
}

extension Cloudflare.R2SlurperJobResponse.Target {
    public enum Jurisdiction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case eu
        case us
        case fedramp
        case other(String)
    }
}

extension Cloudflare.R2SlurperJobResponse {
    public enum Source: Hashable, Sendable, JSON.Coded {
        indirect case s3SourceResponseSchema(Cloudflare.R2SlurperJobResponse.Source.S3SourceResponseSchema)
        indirect case gcsSourceResponseSchema(Cloudflare.R2SlurperJobResponse.Source.GcsSourceResponseSchema)
        indirect case r2SourceResponseSchema(Cloudflare.R2SlurperJobResponse.Source.R2SourceResponseSchema)
        case other(JSON)
    }
}

extension Cloudflare.R2SlurperJobResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case running
        case paused
        case aborted
        case completed
        case other(String)
    }
}

extension Cloudflare.R2SlurperJobResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Target: Hashable, Sendable, JSON.Coded {
        public var bucket: String?
        public var jurisdiction: Cloudflare.R2SlurperJobResponse.Target.Jurisdiction?
        public var vendor: String?

        public init(bucket: String? = nil, jurisdiction: Cloudflare.R2SlurperJobResponse.Target.Jurisdiction? = nil, vendor: String? = nil) {
            self.bucket = bucket
            self.jurisdiction = jurisdiction
            self.vendor = vendor
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Organization: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2SlurperConnectivityResponse: Hashable, Sendable, JSON.Coded {
        @Named("connectivityStatus")
        public var connectivityStatus: Cloudflare.R2SlurperConnectivityResponse.ConnectivityStatus?

        public init(connectivityStatus: Cloudflare.R2SlurperConnectivityResponse.ConnectivityStatus? = nil) {
            self.connectivityStatus = connectivityStatus
        }
    }
}

extension Cloudflare.R2SlurperConnectivityResponse.ConnectivityStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "success": .success
            case "error": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .success: "success"
        case .error: "error"
        case .other(let value): value
        }
    }
}

extension Cloudflare.R2SlurperConnectivityResponse {
    public enum ConnectivityStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case success
        case error
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2SlurperS3LikeCredsSchema: Hashable, Sendable, JSON.Coded {
        @Named("accessKeyId")
        public var accessKeyId: String
        @Named("secretAccessKey")
        public var secretAccessKey: String

        public init(accessKeyId: String, secretAccessKey: String) {
            self.accessKeyId = accessKeyId
            self.secretAccessKey = secretAccessKey
        }
    }
}

extension Cloudflare.R2SlurperS3LikeCredsSchema: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "accessKeyId": accessKeyId as Any,
                "secretAccessKey": "hidden",
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rank: Hashable, Sendable, JSON.Coded {
        public var bucket: String
        public var name: String
        public var rank: Int64?

        public init(bucket: String, name: String, rank: Int64? = nil) {
            self.bucket = bucket
            self.name = name
            self.rank = rank
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Link: Hashable, Sendable, JSON.Coded {
        public var href: String
        public var text: String

        public init(href: String, text: String) {
            self.href = href
            self.text = text
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: String

        public init(name: String, type: String) {
            self.name = name
            self.type = type
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Options3: Hashable, Sendable, JSON.Coded {
        public var useragent: String?

        public init(useragent: String? = nil) {
            self.useragent = useragent
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Phishing: Hashable, Sendable, JSON.Coded {
        public var data: [String]

        public init(data: [String]) {
            self.data = data
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages5: Hashable, Sendable, JSON.Coded {
        public let message: Cloudflare.Messages5.Message

        public init() {
            self.message = .resourceCreated
        }

        private init(message: Cloudflare.Messages5.Message) {
            self.message = message
        }
    }
}

extension Cloudflare.Messages5.Message {
    public var description: String { rawValue }
}

extension Cloudflare.Messages5 {
    public enum Message: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case resourceCreated = "Resource created"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Members2: Hashable, Sendable, JSON.Coded {
        public var fingerprint: String
        @Named("issueId")
        public var issueId: String
        public var title: String

        public init(fingerprint: String, issueId: String, title: String) {
            self.fingerprint = fingerprint
            self.issueId = issueId
            self.title = title
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Needle: Hashable, Sendable, JSON.Coded {
        public var value: Cloudflare.Needle.Value
        @Named("isRegex")
        public var isRegex: Bool?
        @Named("matchCase")
        public var matchCase: Bool?

        public init(value: Cloudflare.Needle.Value, isRegex: Bool? = nil, matchCase: Bool? = nil) {
            self.value = value
            self.isRegex = isRegex
            self.matchCase = matchCase
        }
    }
}

extension Cloudflare.Needle.Value {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.Needle {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PackageDependencies: Hashable, Sendable, JSON.Coded {
        @Named("installedVersion")
        public var installedVersion: String
        public var name: String
        @Named("packageJsonVersion")
        public var packageJsonVersion: String

        public init(installedVersion: String, name: String, packageJsonVersion: String) {
            self.installedVersion = installedVersion
            self.name = name
            self.packageJsonVersion = packageJsonVersion
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Limits2: Hashable, Sendable, JSON.Coded {
        public var cpuMs: Int64?
        public var subrequests: Int64?

        public init(cpuMs: Int64? = nil, subrequests: Int64? = nil) {
            self.cpuMs = cpuMs
            self.subrequests = subrequests
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Modules: Hashable, Sendable, JSON.Coded {
        public var contentBase64: IETF.RFC.`4648`.Base64.Bytes
        public var contentType: String
        public var name: String

        public init(contentBase64: IETF.RFC.`4648`.Base64.Bytes, contentType: String, name: String) {
            self.contentBase64 = contentBase64
            self.contentType = contentType
            self.name = name
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Issues: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Logs: Hashable, Sendable, JSON.Coded {
        public var destinations: [String]?
        public var enabled: Bool?
        public var headSamplingRate: Double?
        public var invocationLogs: Bool?
        public var persist: Bool?

        public init(destinations: [String]? = nil, enabled: Bool? = nil, headSamplingRate: Double? = nil, invocationLogs: Bool? = nil, persist: Bool? = nil) {
            self.destinations = destinations
            self.enabled = enabled
            self.headSamplingRate = headSamplingRate
            self.invocationLogs = invocationLogs
            self.persist = persist
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueueProducers: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InstanceRetention: Hashable, Sendable, JSON.Coded {
        public var errorRetention: Cloudflare.InstanceRetention.ErrorRetention?
        public var successRetention: Cloudflare.InstanceRetention.SuccessRetention?

        public init(errorRetention: Cloudflare.InstanceRetention.ErrorRetention? = nil, successRetention: Cloudflare.InstanceRetention.SuccessRetention? = nil) {
            self.errorRetention = errorRetention
            self.successRetention = successRetention
        }
    }
}

extension Cloudflare.InstanceRetention.ErrorRetention {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.InstanceRetention.SuccessRetention {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.InstanceRetention {
    public enum ErrorRetention: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case text(String)
        case other(JSON)
    }
}

extension Cloudflare.InstanceRetention {
    public enum SuccessRetention: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case text(String)
        case other(JSON)
    }
}

extension Cloudflare {
    public enum Payload: Hashable, Sendable, JSON.Coded {
        indirect case unknown(Cloudflare.Payload.Unknown)
        indirect case object(Cloudflare.Payload.Object)
        case other(JSON)
    }
}

extension Cloudflare.Payload.Unknown.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.Payload.Unknown {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case unknown
    }
}

extension Cloudflare.Payload.Object.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.Payload.Object {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case object
    }
}

extension Cloudflare.Payload {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("object") { return .object(try Cloudflare.Payload.Object.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("unknown") { return .unknown(try Cloudflare.Payload.Unknown.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .unknown(let value): try Cloudflare.Payload.Unknown.coder.json(value)
                case .object(let value): try Cloudflare.Payload.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.Payload {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Unknown: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.Payload.Unknown.TypeValue

        public init() {
            self.type = .unknown
        }

        private init(type: Cloudflare.Payload.Unknown.TypeValue) {
            self.type = type
        }
    }
}

extension Cloudflare.Payload {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var fields: [String: JSON]
        public let type: Cloudflare.Payload.Object.TypeValue

        public init(fields: [String: JSON]) {
            self.fields = fields
            self.type = .object
        }

        private init(fields: [String: JSON], type: Cloudflare.Payload.Object.TypeValue) {
            self.fields = fields
            self.type = type
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Limits3: Hashable, Sendable, JSON.Coded {
        public var steps: Int64?

        public init(steps: Int64? = nil) {
            self.steps = steps
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationsMoveAccountResult: Hashable, Sendable, JSON.Coded {
        public var accountId: String
        public var destinationOrganizationId: String
        public var sourceOrganizationId: String

        public init(accountId: String, destinationOrganizationId: String, sourceOrganizationId: String) {
            self.accountId = accountId
            self.destinationOrganizationId = destinationOrganizationId
            self.sourceOrganizationId = sourceOrganizationId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublicIpIps: Hashable, Sendable, JSON.Coded {
        public var etag: String?
        public var ipv4Cidrs: [String]?
        public var ipv6Cidrs: [String]?

        public init(etag: String? = nil, ipv4Cidrs: [String]? = nil, ipv6Cidrs: [String]? = nil) {
            self.etag = etag
            self.ipv4Cidrs = ipv4Cidrs
            self.ipv6Cidrs = ipv6Cidrs
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublicIpIpsJdcloud: Hashable, Sendable, JSON.Coded {
        public var etag: String?
        public var ipv4Cidrs: [String]?
        public var ipv6Cidrs: [String]?
        public var jdcloudCidrs: [String]?

        public init(etag: String? = nil, ipv4Cidrs: [String]? = nil, ipv6Cidrs: [String]? = nil, jdcloudCidrs: [String]? = nil) {
            self.etag = etag
            self.ipv4Cidrs = ipv4Cidrs
            self.ipv6Cidrs = ipv6Cidrs
            self.jdcloudCidrs = jdcloudCidrs
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationsAccount: Hashable, Sendable, JSON.Coded {
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var settings: Cloudflare.OrganizationsAccount.Settings
        public var type: Cloudflare.OrganizationsAccount.TypeValue
        public var enterpriseProvisioningStatus: Cloudflare.OrganizationsAccount.EnterpriseProvisioningStatus?
        public var name: String?
        public var parentOrganizationId: String?
        public var provisioningMode: String?
        public var tags: [String: String]?

        public init(
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            settings: Cloudflare.OrganizationsAccount.Settings,
            type: Cloudflare.OrganizationsAccount.TypeValue,
            enterpriseProvisioningStatus: Cloudflare.OrganizationsAccount.EnterpriseProvisioningStatus? = nil,
            name: String? = nil,
            parentOrganizationId: String? = nil,
            provisioningMode: String? = nil,
            tags: [String: String]? = nil
        ) {
            self.createdOn = createdOn
            self.id = id
            self.settings = settings
            self.type = type
            self.enterpriseProvisioningStatus = enterpriseProvisioningStatus
            self.name = name
            self.parentOrganizationId = parentOrganizationId
            self.provisioningMode = provisioningMode
            self.tags = tags
        }
    }
}

extension Cloudflare.OrganizationsAccount.EnterpriseProvisioningStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "completed": .completed
            case "rejected": .rejected
            case "cancelled": .cancelled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .completed: "completed"
        case .rejected: "rejected"
        case .cancelled: "cancelled"
        case .other(let value): value
        }
    }
}

extension Cloudflare.OrganizationsAccount.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "standard": .standard
            case "enterprise": .enterprise
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "standard"
        case .enterprise: "enterprise"
        case .other(let value): value
        }
    }
}

extension Cloudflare.OrganizationsAccount {
    public enum EnterpriseProvisioningStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case completed
        case rejected
        case cancelled
        case other(String)
    }
}

extension Cloudflare.OrganizationsAccount {
    @Coded(keys: .snake)
    public struct Settings: Hashable, Sendable, JSON.Coded {
        public var abuseContactEmail: String?
        public var accessApprovalExpiry: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var apiAccessEnabled: Bool?
        public var defaultNameservers: String?
        public var enforceTwofactor: Bool?
        public var useAccountCustomNsByDefault: Bool?

        public init(
            abuseContactEmail: String? = nil,
            accessApprovalExpiry: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            apiAccessEnabled: Bool? = nil,
            defaultNameservers: String? = nil,
            enforceTwofactor: Bool? = nil,
            useAccountCustomNsByDefault: Bool? = nil
        ) {
            self.abuseContactEmail = abuseContactEmail
            self.accessApprovalExpiry = accessApprovalExpiry
            self.apiAccessEnabled = apiAccessEnabled
            self.defaultNameservers = defaultNameservers
            self.enforceTwofactor = enforceTwofactor
            self.useAccountCustomNsByDefault = useAccountCustomNsByDefault
        }
    }
}

extension Cloudflare.OrganizationsAccount {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case enterprise
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct OrganizationsLegacyAccount: Hashable, Sendable, JSON.Coded {
        public var accountTag: String
        public var accountType: Cloudflare.OrganizationsLegacyAccount.AccountType
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var settings: Cloudflare.OrganizationsLegacyAccount.Settings
        public var accountPubname: String?

        public init(
            accountTag: String,
            accountType: Cloudflare.OrganizationsLegacyAccount.AccountType,
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            settings: Cloudflare.OrganizationsLegacyAccount.Settings,
            accountPubname: String? = nil
        ) {
            self.accountTag = accountTag
            self.accountType = accountType
            self.createdOn = createdOn
            self.settings = settings
            self.accountPubname = accountPubname
        }
    }
}

extension Cloudflare.OrganizationsLegacyAccount.AccountType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "standard": .standard
            case "enterprise": .enterprise
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "standard"
        case .enterprise: "enterprise"
        case .other(let value): value
        }
    }
}

extension Cloudflare.OrganizationsLegacyAccount {
    public enum AccountType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case enterprise
        case other(String)
    }
}

extension Cloudflare.OrganizationsLegacyAccount {
    @Coded(keys: .snake)
    public struct Settings: Hashable, Sendable, JSON.Coded {
        public var apiAccessEnabled: Bool
        public var enforceTwoFactor: Bool
        public var useAccountCustomNsByDefault: Bool
        public var accessApprovalExpiry: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(apiAccessEnabled: Bool, enforceTwoFactor: Bool, useAccountCustomNsByDefault: Bool, accessApprovalExpiry: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.apiAccessEnabled = apiAccessEnabled
            self.enforceTwoFactor = enforceTwoFactor
            self.useAccountCustomNsByDefault = useAccountCustomNsByDefault
            self.accessApprovalExpiry = accessApprovalExpiry
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationsAccountListResultInfo: Hashable, Sendable, JSON.Coded {
        public var nextPageToken: String?
        public var totalSize: Int64?

        public init(nextPageToken: String? = nil, totalSize: Int64? = nil) {
            self.nextPageToken = nextPageToken
            self.totalSize = totalSize
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationsPageTokenResultInfo: Hashable, Sendable, JSON.Coded {
        public var nextPageToken: String?
        public var totalSize: Int64?

        public init(nextPageToken: String? = nil, totalSize: Int64? = nil) {
            self.nextPageToken = nextPageToken
            self.totalSize = totalSize
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationsDeleteOrganizationMemberResult: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationPoliciesEnableDefaultDenyRequest: Hashable, Sendable, JSON.Coded {
        public let enabled: Cloudflare.OrganizationPoliciesEnableDefaultDenyRequest.Enabled
        public let riskAcknowledged: Cloudflare.OrganizationPoliciesEnableDefaultDenyRequest.RiskAcknowledged
        public var initialExcludedAccountIds: [String]?

        public init(initialExcludedAccountIds: [String]? = nil) {
            self.initialExcludedAccountIds = initialExcludedAccountIds
            self.enabled = .`true`
            self.riskAcknowledged = .`true`
        }

        private init(
            enabled: Cloudflare.OrganizationPoliciesEnableDefaultDenyRequest.Enabled,
            riskAcknowledged: Cloudflare.OrganizationPoliciesEnableDefaultDenyRequest.RiskAcknowledged,
            initialExcludedAccountIds: [String]?
        ) {
            self.enabled = enabled
            self.riskAcknowledged = riskAcknowledged
            self.initialExcludedAccountIds = initialExcludedAccountIds
        }
    }
}

extension Cloudflare.OrganizationPoliciesEnableDefaultDenyRequest.Enabled {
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

extension Cloudflare.OrganizationPoliciesEnableDefaultDenyRequest.RiskAcknowledged {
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

extension Cloudflare.OrganizationPoliciesEnableDefaultDenyRequest {
    public enum Enabled: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.OrganizationPoliciesEnableDefaultDenyRequest {
    public enum RiskAcknowledged: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationPoliciesDisablePolicyRequest: Hashable, Sendable, JSON.Coded {
        public let enabled: Cloudflare.OrganizationPoliciesDisablePolicyRequest.Enabled

        public init() {
            self.enabled = .`false`
        }

        private init(enabled: Cloudflare.OrganizationPoliciesDisablePolicyRequest.Enabled) {
            self.enabled = enabled
        }
    }
}

extension Cloudflare.OrganizationPoliciesDisablePolicyRequest.Enabled {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(false) else { throw .typeMismatch(expected: "false", got: "another value") }
                return .`false`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(false) }
        )
    }
}

extension Cloudflare.OrganizationPoliciesDisablePolicyRequest {
    public enum Enabled: Hashable, Sendable, JSON.Coded {
        case `false`
    }
}
