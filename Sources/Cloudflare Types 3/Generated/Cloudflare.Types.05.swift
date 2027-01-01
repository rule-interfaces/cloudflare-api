public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Coder
import Coder_Macros
public import Email
import Email_JSON
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2CustomDomainLegacyResponse: Hashable, Sendable, JSON.Coded {
        public var domain: String

        public init(domain: String) {
            self.domain = domain
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2AddCustomDomainResponse: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public var enabled: Bool
        @Named("zoneId")
        public var zoneId: String
        public var ciphers: [String]?
        @Named("minTLS")
        public var minTls: Cloudflare.R2AddCustomDomainResponse.MinTLS?

        public init(domain: String, enabled: Bool, zoneId: String, ciphers: [String]? = nil, minTls: Cloudflare.R2AddCustomDomainResponse.MinTLS? = nil) {
            self.domain = domain
            self.enabled = enabled
            self.zoneId = zoneId
            self.ciphers = ciphers
            self.minTls = minTls
        }
    }
}

extension Cloudflare.R2AddCustomDomainResponse.MinTLS {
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

extension Cloudflare.R2AddCustomDomainResponse {
    public enum MinTLS: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _10
        case _11
        case _12
        case _13
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2EditCustomDomainResponse: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public var ciphers: [String]?
        public var enabled: Bool?
        @Named("minTLS")
        public var minTls: Cloudflare.R2EditCustomDomainResponse.MinTLS?

        public init(domain: String, ciphers: [String]? = nil, enabled: Bool? = nil, minTls: Cloudflare.R2EditCustomDomainResponse.MinTLS? = nil) {
            self.domain = domain
            self.ciphers = ciphers
            self.enabled = enabled
            self.minTls = minTls
        }
    }
}

extension Cloudflare.R2EditCustomDomainResponse.MinTLS {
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

extension Cloudflare.R2EditCustomDomainResponse {
    public enum MinTLS: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _10
        case _11
        case _12
        case _13
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2RemoveCustomDomainResponse: Hashable, Sendable, JSON.Coded {
        public var domain: String

        public init(domain: String) {
            self.domain = domain
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2ManagedDomainResponse: Hashable, Sendable, JSON.Coded {
        @Named("bucketId")
        public var bucketId: String
        public var domain: String
        public var enabled: Bool

        public init(bucketId: String, domain: String, enabled: Bool) {
            self.bucketId = bucketId
            self.domain = domain
            self.enabled = enabled
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2CreatePrefixDeleteJobRequest: Hashable, Sendable, JSON.Coded {
        @Named("jobType")
        public let jobType: Cloudflare.R2CreatePrefixDeleteJobRequest.JobType
        public var prefix: String

        public init(prefix: String) {
            self.prefix = prefix
            self.jobType = .prefixDelete
        }

        private init(jobType: Cloudflare.R2CreatePrefixDeleteJobRequest.JobType, prefix: String) {
            self.jobType = jobType
            self.prefix = prefix
        }
    }
}

extension Cloudflare.R2CreatePrefixDeleteJobRequest.JobType {
    public var description: String { rawValue }
}

extension Cloudflare.R2CreatePrefixDeleteJobRequest {
    public enum JobType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case prefixDelete
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2CreateStorageClassMigrationJobRequest: Hashable, Sendable, JSON.Coded {
        @Named("jobType")
        public let jobType: Cloudflare.R2CreateStorageClassMigrationJobRequest.JobType
        @Named("destinationStorageClass")
        public var destinationStorageClass: Cloudflare.R2CreateStorageClassMigrationJobRequest.DestinationStorageClass?
        @Named("sourceStorageClass")
        public var sourceStorageClass: Cloudflare.R2CreateStorageClassMigrationJobRequest.SourceStorageClass?

        public init(
            destinationStorageClass: Cloudflare.R2CreateStorageClassMigrationJobRequest.DestinationStorageClass? = nil,
            sourceStorageClass: Cloudflare.R2CreateStorageClassMigrationJobRequest.SourceStorageClass? = nil
        ) {
            self.destinationStorageClass = destinationStorageClass
            self.sourceStorageClass = sourceStorageClass
            self.jobType = .storageClassMigration
        }

        private init(
            jobType: Cloudflare.R2CreateStorageClassMigrationJobRequest.JobType,
            destinationStorageClass: Cloudflare.R2CreateStorageClassMigrationJobRequest.DestinationStorageClass?,
            sourceStorageClass: Cloudflare.R2CreateStorageClassMigrationJobRequest.SourceStorageClass?
        ) {
            self.jobType = jobType
            self.destinationStorageClass = destinationStorageClass
            self.sourceStorageClass = sourceStorageClass
        }
    }
}

extension Cloudflare.R2CreateStorageClassMigrationJobRequest.DestinationStorageClass {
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

extension Cloudflare.R2CreateStorageClassMigrationJobRequest.JobType {
    public var description: String { rawValue }
}

extension Cloudflare.R2CreateStorageClassMigrationJobRequest.SourceStorageClass {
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

extension Cloudflare.R2CreateStorageClassMigrationJobRequest {
    public enum DestinationStorageClass: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case infrequentAccess
        case other(String)
    }
}

extension Cloudflare.R2CreateStorageClassMigrationJobRequest {
    public enum JobType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case storageClassMigration
    }
}

extension Cloudflare.R2CreateStorageClassMigrationJobRequest {
    public enum SourceStorageClass: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case infrequentAccess
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2LocalUploadsConfiguration: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2R2ListObjectsResultInfo: Hashable, Sendable, JSON.Coded {
        public var cursor: String?
        public var delimited: [String]?
        public var isTruncated: Bool?
        public var perPage: Int64?

        public init(cursor: String? = nil, delimited: [String]? = nil, isTruncated: Bool? = nil, perPage: Int64? = nil) {
            self.cursor = cursor
            self.delimited = delimited
            self.isTruncated = isTruncated
            self.perPage = perPage
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2R2DeleteObjectResult: Hashable, Sendable, JSON.Coded {
        public var key: String?

        public init(key: String? = nil) {
            self.key = key
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2PrefixDeleteJob: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("jobType")
        public let jobType: Cloudflare.R2PrefixDeleteJob.JobType
        @Named("prefixDelete")
        public var prefixDelete: Cloudflare.R2PrefixDeleteJob.PrefixDelete
        @Named("startTime")
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var status: Cloudflare.R2PrefixDeleteJob.Status
        @Named("endTime")
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String,
            prefixDelete: Cloudflare.R2PrefixDeleteJob.PrefixDelete,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            status: Cloudflare.R2PrefixDeleteJob.Status,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.prefixDelete = prefixDelete
            self.startTime = startTime
            self.status = status
            self.endTime = endTime
            self.jobType = .prefixDelete
        }

        private init(
            id: String,
            jobType: Cloudflare.R2PrefixDeleteJob.JobType,
            prefixDelete: Cloudflare.R2PrefixDeleteJob.PrefixDelete,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            status: Cloudflare.R2PrefixDeleteJob.Status,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.id = id
            self.jobType = jobType
            self.prefixDelete = prefixDelete
            self.startTime = startTime
            self.status = status
            self.endTime = endTime
        }
    }
}

extension Cloudflare.R2PrefixDeleteJob.JobType {
    public var description: String { rawValue }
}

extension Cloudflare.R2PrefixDeleteJob.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ENQUEUED": .enqueued
            case "RUNNING": .running
            case "COMPLETED": .completed
            case "FAILED": .failed
            case "CANCELLED": .cancelled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enqueued: "ENQUEUED"
        case .running: "RUNNING"
        case .completed: "COMPLETED"
        case .failed: "FAILED"
        case .cancelled: "CANCELLED"
        case .other(let value): value
        }
    }
}

extension Cloudflare.R2PrefixDeleteJob {
    public enum JobType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case prefixDelete
    }
}

extension Cloudflare.R2PrefixDeleteJob {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrefixDelete: Hashable, Sendable, JSON.Coded {
        @Named("deletedObjects")
        public var deletedObjects: Int64
        public var prefix: String
        @Named("isBucketClear")
        public var isBucketClear: Bool?

        public init(deletedObjects: Int64, prefix: String, isBucketClear: Bool? = nil) {
            self.deletedObjects = deletedObjects
            self.prefix = prefix
            self.isBucketClear = isBucketClear
        }
    }
}

extension Cloudflare.R2PrefixDeleteJob {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enqueued
        case running
        case completed
        case failed
        case cancelled
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2R2PutObjectResult: Hashable, Sendable, JSON.Coded {
        public var etag: String?
        public var key: String?
        public var size: String?
        public var storageClass: Cloudflare.R2R2PutObjectResult.StorageClass?
        public var uploaded: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var version: String?

        public init(
            etag: String? = nil,
            key: String? = nil,
            size: String? = nil,
            storageClass: Cloudflare.R2R2PutObjectResult.StorageClass? = nil,
            uploaded: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            version: String? = nil
        ) {
            self.etag = etag
            self.key = key
            self.size = size
            self.storageClass = storageClass
            self.uploaded = uploaded
            self.version = version
        }
    }
}

extension Cloudflare.R2R2PutObjectResult.StorageClass {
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

extension Cloudflare.R2R2PutObjectResult {
    public enum StorageClass: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case infrequentAccess
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2Sippy: Hashable, Sendable, JSON.Coded {
        public var destination: Cloudflare.R2Sippy.Destination?
        public var enabled: Bool?
        public var source: Cloudflare.R2Sippy.Source?

        public init(destination: Cloudflare.R2Sippy.Destination? = nil, enabled: Bool? = nil, source: Cloudflare.R2Sippy.Source? = nil) {
            self.destination = destination
            self.enabled = enabled
            self.source = source
        }
    }
}

extension Cloudflare.R2Sippy.Source.Provider {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "aws": .aws
            case "gcs": .gcs
            case "s3": .s3
            case "azure": .azure
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aws: "aws"
        case .gcs: "gcs"
        case .s3: "s3"
        case .azure: "azure"
        case .other(let value): value
        }
    }
}

extension Cloudflare.R2Sippy.Source {
    public enum Provider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aws
        case gcs
        case s3
        case azure
        case other(String)
    }
}

extension Cloudflare.R2Sippy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Destination: Hashable, Sendable, JSON.Coded {
        @Named("accessKeyId")
        public var accessKeyId: String?
        public var account: String?
        public var bucket: String?
        public var provider: String?

        public init(accessKeyId: String? = nil, account: String? = nil, bucket: String? = nil, provider: String? = nil) {
            self.accessKeyId = accessKeyId
            self.account = account
            self.bucket = bucket
            self.provider = provider
        }
    }
}

extension Cloudflare.R2Sippy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Source: Hashable, Sendable, JSON.Coded {
        public var bucket: String?
        @Named("bucketUrl")
        public var bucketUrl: String?
        public var container: String?
        public var provider: Cloudflare.R2Sippy.Source.Provider?
        public var region: String?

        public init(bucket: String? = nil, bucketUrl: String? = nil, container: String? = nil, provider: Cloudflare.R2Sippy.Source.Provider? = nil, region: String? = nil) {
            self.bucket = bucket
            self.bucketUrl = bucketUrl
            self.container = container
            self.provider = provider
            self.region = region
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2EnableSippyGcs: Hashable, Sendable, JSON.Coded {
        public var destination: Cloudflare.R2EnableSippyGcs.Destination?
        public var source: Cloudflare.R2EnableSippyGcs.Source?

        public init(destination: Cloudflare.R2EnableSippyGcs.Destination? = nil, source: Cloudflare.R2EnableSippyGcs.Source? = nil) {
            self.destination = destination
            self.source = source
        }
    }
}

extension Cloudflare.R2EnableSippyGcs.Destination: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "accessKeyId": accessKeyId as Any,
                "provider": provider as Any,
                "secretAccessKey": secretAccessKey.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare.R2EnableSippyGcs.Source: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "bucket": bucket as Any,
                "clientEmail": clientEmail as Any,
                "privateKey": privateKey.map { _ in "hidden" } as Any,
                "provider": provider as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare.R2EnableSippyGcs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Destination: Hashable, Sendable, JSON.Coded {
        @Named("accessKeyId")
        public var accessKeyId: String?
        public var provider: String?
        @Named("secretAccessKey")
        public var secretAccessKey: String?

        public init(accessKeyId: String? = nil, provider: String? = nil, secretAccessKey: String? = nil) {
            self.accessKeyId = accessKeyId
            self.provider = provider
            self.secretAccessKey = secretAccessKey
        }
    }
}

extension Cloudflare.R2EnableSippyGcs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Source: Hashable, Sendable, JSON.Coded {
        public var bucket: String?
        @Named("clientEmail")
        public var clientEmail: String?
        @Named("privateKey")
        public var privateKey: String?
        public var provider: String?

        public init(bucket: String? = nil, clientEmail: String? = nil, privateKey: String? = nil, provider: String? = nil) {
            self.bucket = bucket
            self.clientEmail = clientEmail
            self.privateKey = privateKey
            self.provider = provider
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2Bucket: Hashable, Sendable, JSON.Coded {
        public var creationDate: String?
        public var jurisdiction: Cloudflare.R2Bucket.Jurisdiction?
        public var location: Cloudflare.R2Bucket.Location?
        public var name: String?
        public var storageClass: Cloudflare.R2Bucket.StorageClass?

        public init(
            creationDate: String? = nil,
            jurisdiction: Cloudflare.R2Bucket.Jurisdiction? = nil,
            location: Cloudflare.R2Bucket.Location? = nil,
            name: String? = nil,
            storageClass: Cloudflare.R2Bucket.StorageClass? = nil
        ) {
            self.creationDate = creationDate
            self.jurisdiction = jurisdiction
            self.location = location
            self.name = name
            self.storageClass = storageClass
        }
    }
}

extension Cloudflare.R2Bucket.Jurisdiction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "default": .`default`
            case "eu": .eu
            case "us": .us
            case "fedramp": .fedramp
            case "fedramp-high": .fedrampHigh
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
        case .fedrampHigh: "fedramp-high"
        case .other(let value): value
        }
    }
}

extension Cloudflare.R2Bucket.Location {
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

extension Cloudflare.R2Bucket.StorageClass {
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

extension Cloudflare.R2Bucket {
    public enum Jurisdiction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case eu
        case us
        case fedramp
        case fedrampHigh
        case other(String)
    }
}

extension Cloudflare.R2Bucket {
    public enum Location: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case apac
        case eeur
        case enam
        case weur
        case wnam
        case oc
        case other(String)
    }
}

extension Cloudflare.R2Bucket {
    public enum StorageClass: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case infrequentAccess
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2ResultInfo: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64
        public var cursor: String?
        public var perPage: Int64?

        public init(totalCount: Int64, cursor: String? = nil, perPage: Int64? = nil) {
            self.totalCount = totalCount
            self.cursor = cursor
            self.perPage = perPage
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2TempAccessCredsResponse: Hashable, Sendable, JSON.Coded {
        @Named("accessKeyId")
        public var accessKeyId: String?
        @Named("secretAccessKey")
        public var secretAccessKey: String?
        @Named("sessionToken")
        public var sessionToken: String?

        public init(accessKeyId: String? = nil, secretAccessKey: String? = nil, sessionToken: String? = nil) {
            self.accessKeyId = accessKeyId
            self.secretAccessKey = secretAccessKey
            self.sessionToken = sessionToken
        }
    }
}

extension Cloudflare.R2TempAccessCredsResponse: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "accessKeyId": accessKeyId as Any,
                "secretAccessKey": secretAccessKey.map { _ in "hidden" } as Any,
                "sessionToken": sessionToken.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListsListItemIpComment: Hashable, Sendable, JSON.Coded {
        public var ip: String
        public var comment: String?

        public init(ip: String, comment: String? = nil) {
            self.ip = ip
            self.comment = comment
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListsListItemAsnComment: Hashable, Sendable, JSON.Coded {
        public var asn: Int64
        public var comment: String?

        public init(asn: Int64, comment: String? = nil) {
            self.asn = asn
            self.comment = comment
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamScimGroupPatchMemberValue: Hashable, Sendable, JSON.Coded {
        public var value: String?

        public init(value: String? = nil) {
            self.value = value
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamScimUserEmailObject: Hashable, Sendable, JSON.Coded {
        public var value: Coder::Coder.Text<Email::Email.Address>
        public var primary: Bool?
        public var type: String?

        public init(value: Coder::Coder.Text<Email::Email.Address>, primary: Bool? = nil, type: String? = nil) {
            self.value = value
            self.primary = primary
            self.type = type
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamScimUserNameObject: Hashable, Sendable, JSON.Coded {
        @Named("familyName")
        public var familyName: String?
        public var formatted: String?
        @Named("givenName")
        public var givenName: String?

        public init(familyName: String? = nil, formatted: String? = nil, givenName: String? = nil) {
            self.familyName = familyName
            self.formatted = formatted
            self.givenName = givenName
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamScimPatchOperation: Hashable, Sendable, JSON.Coded {
        public var op: Cloudflare.IamScimPatchOperation.Op
        public var path: String?
        public var value: Cloudflare.IamScimPatchOperation.Value?

        public init(op: Cloudflare.IamScimPatchOperation.Op, path: String? = nil, value: Cloudflare.IamScimPatchOperation.Value? = nil) {
            self.op = op
            self.path = path
            self.value = value
        }
    }
}

extension Cloudflare.IamScimPatchOperation.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "add": .add
            case "remove": .remove
            case "replace": .replace
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .add: "add"
        case .remove: "remove"
        case .replace: "replace"
        case .other(let value): value
        }
    }
}

extension Cloudflare.IamScimPatchOperation.Value {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(JSON.coder).parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try JSON.coder.json(value)
                case .list(let value): try JSON.Array(JSON.coder).json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.IamScimPatchOperation {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case add
        case remove
        case replace
        case other(String)
    }
}

extension Cloudflare.IamScimPatchOperation {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case object(JSON)
        indirect case list([JSON])
        indirect case flag(Bool)
        indirect case text(String)
        case other(JSON)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2SlurperJobLogResponse: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: String?
        public var job: String?
        @Named("logType")
        public var logType: Cloudflare.R2SlurperJobLogResponse.LogType?
        public var message: String?
        @Named("objectKey")
        public var objectKey: String?

        public init(createdAt: String? = nil, job: String? = nil, logType: Cloudflare.R2SlurperJobLogResponse.LogType? = nil, message: String? = nil, objectKey: String? = nil) {
            self.createdAt = createdAt
            self.job = job
            self.logType = logType
            self.message = message
            self.objectKey = objectKey
        }
    }
}

extension Cloudflare.R2SlurperJobLogResponse.LogType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "migrationStart": .migrationStart
            case "migrationComplete": .migrationComplete
            case "migrationAbort": .migrationAbort
            case "migrationError": .migrationError
            case "migrationPause": .migrationPause
            case "migrationResume": .migrationResume
            case "migrationErrorFailedContinuation": .migrationErrorFailedContinuation
            case "importErrorRetryExhaustion": .importErrorRetryExhaustion
            case "importSkippedStorageClass": .importSkippedStorageClass
            case "importSkippedOversized": .importSkippedOversized
            case "importSkippedEmptyObject": .importSkippedEmptyObject
            case "importSkippedUnsupportedContentType": .importSkippedUnsupportedContentType
            case "importSkippedExcludedContentType": .importSkippedExcludedContentType
            case "importSkippedInvalidMedia": .importSkippedInvalidMedia
            case "importSkippedRequiresRetrieval": .importSkippedRequiresRetrieval
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .migrationStart: "migrationStart"
        case .migrationComplete: "migrationComplete"
        case .migrationAbort: "migrationAbort"
        case .migrationError: "migrationError"
        case .migrationPause: "migrationPause"
        case .migrationResume: "migrationResume"
        case .migrationErrorFailedContinuation: "migrationErrorFailedContinuation"
        case .importErrorRetryExhaustion: "importErrorRetryExhaustion"
        case .importSkippedStorageClass: "importSkippedStorageClass"
        case .importSkippedOversized: "importSkippedOversized"
        case .importSkippedEmptyObject: "importSkippedEmptyObject"
        case .importSkippedUnsupportedContentType: "importSkippedUnsupportedContentType"
        case .importSkippedExcludedContentType: "importSkippedExcludedContentType"
        case .importSkippedInvalidMedia: "importSkippedInvalidMedia"
        case .importSkippedRequiresRetrieval: "importSkippedRequiresRetrieval"
        case .other(let value): value
        }
    }
}

extension Cloudflare.R2SlurperJobLogResponse {
    public enum LogType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case migrationStart
        case migrationComplete
        case migrationAbort
        case migrationError
        case migrationPause
        case migrationResume
        case migrationErrorFailedContinuation
        case importErrorRetryExhaustion
        case importSkippedStorageClass
        case importSkippedOversized
        case importSkippedEmptyObject
        case importSkippedUnsupportedContentType
        case importSkippedExcludedContentType
        case importSkippedInvalidMedia
        case importSkippedRequiresRetrieval
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2SlurperJobProgressResponse: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: String?
        @Named("failedObjects")
        public var failedObjects: Int64?
        public var id: String?
        public var objects: Int64?
        @Named("skippedObjects")
        public var skippedObjects: Int64?
        public var status: Cloudflare.R2SlurperJobProgressResponse.Status?
        @Named("transferredObjects")
        public var transferredObjects: Int64?

        public init(
            createdAt: String? = nil,
            failedObjects: Int64? = nil,
            id: String? = nil,
            objects: Int64? = nil,
            skippedObjects: Int64? = nil,
            status: Cloudflare.R2SlurperJobProgressResponse.Status? = nil,
            transferredObjects: Int64? = nil
        ) {
            self.createdAt = createdAt
            self.failedObjects = failedObjects
            self.id = id
            self.objects = objects
            self.skippedObjects = skippedObjects
            self.status = status
            self.transferredObjects = transferredObjects
        }
    }
}

extension Cloudflare.R2SlurperJobProgressResponse.Status {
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

extension Cloudflare.R2SlurperJobProgressResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case running
        case paused
        case aborted
        case completed
        case other(String)
    }
}
