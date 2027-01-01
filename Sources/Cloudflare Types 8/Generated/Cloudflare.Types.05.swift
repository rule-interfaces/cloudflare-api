public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_5
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NetworkqualityTokenSuccess: Hashable, Sendable, JSON.Coded {
        public var errors: [String]
        public var messages: [String]
        public var result: Cloudflare.NetworkqualityTokenResult
        public let success: Cloudflare.NetworkqualityTokenSuccess.Success

        public init(errors: [String], messages: [String], result: Cloudflare.NetworkqualityTokenResult) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [String], messages: [String], result: Cloudflare.NetworkqualityTokenResult, success: Cloudflare.NetworkqualityTokenSuccess.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.NetworkqualityTokenSuccess.Success {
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

extension Cloudflare.NetworkqualityTokenSuccess {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Overrides: Hashable, Sendable, JSON.Coded {
        public var match: Cloudflare.Overrides.Match
        public var config: Cloudflare.Config5?
        public var enabled: Bool?
        public var headSamplingRate: Double?
        public var sendTo: [Cloudflare.SendTo]?

        public init(match: Cloudflare.Overrides.Match, config: Cloudflare.Config5? = nil, enabled: Bool? = nil, headSamplingRate: Double? = nil, sendTo: [Cloudflare.SendTo]? = nil) {
            self.match = match
            self.config = config
            self.enabled = enabled
            self.headSamplingRate = headSamplingRate
            self.sendTo = sendTo
        }
    }
}

extension Cloudflare.Overrides {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Match: Hashable, Sendable, JSON.Coded {
        public var resources: [String]?
        public var tags: [String: String]?

        public init(resources: [String]? = nil, tags: [String: String]? = nil) {
            self.resources = resources
            self.tags = tags
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationsOrganization: Hashable, Sendable, JSON.Coded {
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var meta: Cloudflare.OrganizationsOrganization.Meta
        public var name: String
        public var parent: Cloudflare.OrganizationsOrganization.Parent?
        public var profile: Cloudflare.OrganizationsProfile?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            meta: Cloudflare.OrganizationsOrganization.Meta,
            name: String,
            parent: Cloudflare.OrganizationsOrganization.Parent? = nil,
            profile: Cloudflare.OrganizationsProfile? = nil
        ) {
            self.createTime = createTime
            self.id = id
            self.meta = meta
            self.name = name
            self.parent = parent
            self.profile = profile
        }
    }
}

extension Cloudflare.OrganizationsOrganization {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        public var areChildAccountsAccessibleByOrgMembers: Bool?
        public var hierarchyTags: [String]?
        public var managedBy: String?
        public var tenantFlags: Cloudflare.OrganizationsOrganizationFlags?
        public var tenantType: String?
        @Rest
        public var additional: [String: JSON]

        public init(
            areChildAccountsAccessibleByOrgMembers: Bool? = nil,
            hierarchyTags: [String]? = nil,
            managedBy: String? = nil,
            tenantFlags: Cloudflare.OrganizationsOrganizationFlags? = nil,
            tenantType: String? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.areChildAccountsAccessibleByOrgMembers = areChildAccountsAccessibleByOrgMembers
            self.hierarchyTags = hierarchyTags
            self.managedBy = managedBy
            self.tenantFlags = tenantFlags
            self.tenantType = tenantType
            self.additional = additional
        }
    }
}

extension Cloudflare.OrganizationsOrganization {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parent: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String

        public init(id: String, name: String) {
            self.id = id
            self.name = name
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayPerCrawlUsageReportCreatedResponse: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.PayPerCrawlUsageReportCreated
        public var success: Bool

        public init(result: Cloudflare.PayPerCrawlUsageReportCreated, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MqApiV4Success: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]?
        public var messages: [String]?
        public var success: Bool?

        public init(errors: [Cloudflare.ImagesMessages2]? = nil, messages: [String]? = nil, success: Bool? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
        }
    }
}

extension Cloudflare {
    public enum MqProducer: Hashable, Sendable, JSON.Coded {
        indirect case mqWorkerProducer(Cloudflare.MqWorkerProducer)
        indirect case mqR2Producer(Cloudflare.MqR2Producer)
        case other(JSON)
    }
}

extension Cloudflare.MqProducer {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .mqWorkerProducer(try Cloudflare.MqWorkerProducer.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .mqR2Producer(try Cloudflare.MqR2Producer.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .mqWorkerProducer(let value): try Cloudflare.MqWorkerProducer.coder.json(value)
                case .mqR2Producer(let value): try Cloudflare.MqR2Producer.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2ListCustomDomainsLegacyResponse: Hashable, Sendable, JSON.Coded {
        public var domains: [Cloudflare.R2ListCustomDomainsLegacyResponse.Domains]

        public init(domains: [Cloudflare.R2ListCustomDomainsLegacyResponse.Domains]) {
            self.domains = domains
        }
    }
}

extension Cloudflare.R2ListCustomDomainsLegacyResponse.Domains.MinTLS {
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

extension Cloudflare.R2ListCustomDomainsLegacyResponse.Domains {
    public enum MinTLS: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _10
        case _11
        case _12
        case _13
        case other(String)
    }
}

extension Cloudflare.R2ListCustomDomainsLegacyResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Domains: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public var status: Cloudflare.Status
        public var ciphers: [String]?
        @Named("minTLS")
        public var minTls: Cloudflare.R2ListCustomDomainsLegacyResponse.Domains.MinTLS?
        @Named("zoneId")
        public var zoneId: String?
        @Named("zoneName")
        public var zoneName: String?

        public init(
            domain: String,
            status: Cloudflare.Status,
            ciphers: [String]? = nil,
            minTls: Cloudflare.R2ListCustomDomainsLegacyResponse.Domains.MinTLS? = nil,
            zoneId: String? = nil,
            zoneName: String? = nil
        ) {
            self.domain = domain
            self.status = status
            self.ciphers = ciphers
            self.minTls = minTls
            self.zoneId = zoneId
            self.zoneName = zoneName
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2ListCustomDomainsResponse: Hashable, Sendable, JSON.Coded {
        public var domains: [Cloudflare.R2ListCustomDomainsResponse.Domains]

        public init(domains: [Cloudflare.R2ListCustomDomainsResponse.Domains]) {
            self.domains = domains
        }
    }
}

extension Cloudflare.R2ListCustomDomainsResponse.Domains.MinTLS {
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

extension Cloudflare.R2ListCustomDomainsResponse.Domains {
    public enum MinTLS: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _10
        case _11
        case _12
        case _13
        case other(String)
    }
}

extension Cloudflare.R2ListCustomDomainsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Domains: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public var enabled: Bool
        public var status: Cloudflare.Status
        public var ciphers: [String]?
        @Named("minTLS")
        public var minTls: Cloudflare.R2ListCustomDomainsResponse.Domains.MinTLS?
        @Named("zoneId")
        public var zoneId: String?
        @Named("zoneName")
        public var zoneName: String?

        public init(
            domain: String,
            enabled: Bool,
            status: Cloudflare.Status,
            ciphers: [String]? = nil,
            minTls: Cloudflare.R2ListCustomDomainsResponse.Domains.MinTLS? = nil,
            zoneId: String? = nil,
            zoneName: String? = nil
        ) {
            self.domain = domain
            self.enabled = enabled
            self.status = status
            self.ciphers = ciphers
            self.minTls = minTls
            self.zoneId = zoneId
            self.zoneName = zoneName
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2GetCustomDomainResponse: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public var enabled: Bool
        public var status: Cloudflare.Status
        public var ciphers: [String]?
        @Named("minTLS")
        public var minTls: Cloudflare.R2GetCustomDomainResponse.MinTLS?
        @Named("zoneId")
        public var zoneId: String?
        @Named("zoneName")
        public var zoneName: String?

        public init(
            domain: String,
            enabled: Bool,
            status: Cloudflare.Status,
            ciphers: [String]? = nil,
            minTls: Cloudflare.R2GetCustomDomainResponse.MinTLS? = nil,
            zoneId: String? = nil,
            zoneName: String? = nil
        ) {
            self.domain = domain
            self.enabled = enabled
            self.status = status
            self.ciphers = ciphers
            self.minTls = minTls
            self.zoneId = zoneId
            self.zoneName = zoneName
        }
    }
}

extension Cloudflare.R2GetCustomDomainResponse.MinTLS {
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

extension Cloudflare.R2GetCustomDomainResponse {
    public enum MinTLS: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _10
        case _11
        case _12
        case _13
        case other(String)
    }
}

extension Cloudflare {
    public enum R2R2BucketJob: Hashable, Sendable, JSON.Coded {
        indirect case r2PrefixDeleteJob(Cloudflare.R2PrefixDeleteJob)
        indirect case r2StorageClassMigrationJob(Cloudflare.R2StorageClassMigrationJob)
        case other(JSON)
    }
}

extension Cloudflare.R2R2BucketJob {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["jobType"] == .string("prefixDelete") { return .r2PrefixDeleteJob(try Cloudflare.R2PrefixDeleteJob.coder.parse(json: json)) }
                if json.isObject && json["jobType"] == .string("storageClassMigration") { return .r2StorageClassMigrationJob(try Cloudflare.R2StorageClassMigrationJob.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .r2PrefixDeleteJob(let value): try Cloudflare.R2PrefixDeleteJob.coder.json(value)
                case .r2StorageClassMigrationJob(let value): try Cloudflare.R2StorageClassMigrationJob.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2BucketLockRule: Hashable, Sendable, JSON.Coded {
        public var condition: Cloudflare.R2BucketLockRule.Condition
        public var enabled: Bool
        public var id: String
        public var prefix: String?

        public init(condition: Cloudflare.R2BucketLockRule.Condition, enabled: Bool, id: String, prefix: String? = nil) {
            self.condition = condition
            self.enabled = enabled
            self.id = id
            self.prefix = prefix
        }
    }
}

extension Cloudflare.R2BucketLockRule.Condition {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("Age") { return .r2LockRuleAgeCondition(try Cloudflare.R2LockRuleAgeCondition.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("Date") { return .r2LockRuleDateCondition(try Cloudflare.R2LockRuleDateCondition.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("Indefinite") { return .r2LockRuleIndefiniteCondition(try Cloudflare.R2LockRuleIndefiniteCondition.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .r2LockRuleAgeCondition(let value): try Cloudflare.R2LockRuleAgeCondition.coder.json(value)
                case .r2LockRuleDateCondition(let value): try Cloudflare.R2LockRuleDateCondition.coder.json(value)
                case .r2LockRuleIndefiniteCondition(let value): try Cloudflare.R2LockRuleIndefiniteCondition.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.R2BucketLockRule {
    public enum Condition: Hashable, Sendable, JSON.Coded {
        indirect case r2LockRuleAgeCondition(Cloudflare.R2LockRuleAgeCondition)
        indirect case r2LockRuleDateCondition(Cloudflare.R2LockRuleDateCondition)
        indirect case r2LockRuleIndefiniteCondition(Cloudflare.R2LockRuleIndefiniteCondition)
        case other(JSON)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2R2Object: Hashable, Sendable, JSON.Coded {
        public var customMetadata: [String: String]?
        public var etag: String?
        public var httpMetadata: Cloudflare.R2R2ObjectHttpMetadata?
        public var key: String?
        public var lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var size: Int64?
        public var ssec: Bool?
        public var storageClass: Cloudflare.R2R2Object.StorageClass?

        public init(
            customMetadata: [String: String]? = nil,
            etag: String? = nil,
            httpMetadata: Cloudflare.R2R2ObjectHttpMetadata? = nil,
            key: String? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            size: Int64? = nil,
            ssec: Bool? = nil,
            storageClass: Cloudflare.R2R2Object.StorageClass? = nil
        ) {
            self.customMetadata = customMetadata
            self.etag = etag
            self.httpMetadata = httpMetadata
            self.key = key
            self.lastModified = lastModified
            self.size = size
            self.ssec = ssec
            self.storageClass = storageClass
        }
    }
}

extension Cloudflare.R2R2Object.StorageClass {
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

extension Cloudflare.R2R2Object {
    public enum StorageClass: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case infrequentAccess
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct R2V4ResponseFailure: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [String]
        public let success: Cloudflare.R2V4ResponseFailure.Success
        public var result: JSON?

        public init(errors: [Cloudflare.CodedMessage], messages: [String], result: JSON? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`false`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [String], success: Cloudflare.R2V4ResponseFailure.Success, result: JSON?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.R2V4ResponseFailure.Success {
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

extension Cloudflare.R2V4ResponseFailure {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `false`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2EnableSippyAws: Hashable, Sendable, JSON.Coded {
        public var destination: Cloudflare.Destination?
        public var source: Cloudflare.R2EnableSippyAws.Source?

        public init(destination: Cloudflare.Destination? = nil, source: Cloudflare.R2EnableSippyAws.Source? = nil) {
            self.destination = destination
            self.source = source
        }
    }
}

extension Cloudflare.R2EnableSippyAws.Source: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "accessKeyId": accessKeyId as Any,
                "bucket": bucket as Any,
                "provider": provider as Any,
                "region": region as Any,
                "secretAccessKey": secretAccessKey.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare.R2EnableSippyAws {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Source: Hashable, Sendable, JSON.Coded {
        @Named("accessKeyId")
        public var accessKeyId: String?
        public var bucket: String?
        public var provider: String?
        public var region: String?
        @Named("secretAccessKey")
        public var secretAccessKey: String?

        public init(accessKeyId: String? = nil, bucket: String? = nil, provider: String? = nil, region: String? = nil, secretAccessKey: String? = nil) {
            self.accessKeyId = accessKeyId
            self.bucket = bucket
            self.provider = provider
            self.region = region
            self.secretAccessKey = secretAccessKey
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2EnableSippyS3: Hashable, Sendable, JSON.Coded {
        public var destination: Cloudflare.Destination?
        public var source: Cloudflare.R2EnableSippyS3.Source?

        public init(destination: Cloudflare.Destination? = nil, source: Cloudflare.R2EnableSippyS3.Source? = nil) {
            self.destination = destination
            self.source = source
        }
    }
}

extension Cloudflare.R2EnableSippyS3.Source: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "accessKeyId": accessKeyId as Any,
                "bucketUrl": bucketUrl as Any,
                "provider": provider as Any,
                "secretAccessKey": secretAccessKey.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare.R2EnableSippyS3 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Source: Hashable, Sendable, JSON.Coded {
        @Named("accessKeyId")
        public var accessKeyId: String?
        @Named("bucketUrl")
        public var bucketUrl: String?
        public var provider: String?
        @Named("secretAccessKey")
        public var secretAccessKey: String?

        public init(accessKeyId: String? = nil, bucketUrl: String? = nil, provider: String? = nil, secretAccessKey: String? = nil) {
            self.accessKeyId = accessKeyId
            self.bucketUrl = bucketUrl
            self.provider = provider
            self.secretAccessKey = secretAccessKey
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2EnableSippyAzure: Hashable, Sendable, JSON.Coded {
        public var destination: Cloudflare.Destination?
        public var source: Cloudflare.R2EnableSippyAzure.Source?

        public init(destination: Cloudflare.Destination? = nil, source: Cloudflare.R2EnableSippyAzure.Source? = nil) {
            self.destination = destination
            self.source = source
        }
    }
}

extension Cloudflare.R2EnableSippyAzure.Source: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "accountKey": accountKey.map { _ in "hidden" } as Any,
                "accountName": accountName as Any,
                "container": container as Any,
                "provider": provider as Any,
                "sasToken": sasToken.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare.R2EnableSippyAzure {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Source: Hashable, Sendable, JSON.Coded {
        @Named("accountKey")
        public var accountKey: String?
        @Named("accountName")
        public var accountName: String?
        public var container: String?
        public var provider: String?
        @Named("sasToken")
        public var sasToken: String?

        public init(accountKey: String? = nil, accountName: String? = nil, container: String? = nil, provider: String? = nil, sasToken: String? = nil) {
            self.accountKey = accountKey
            self.accountName = accountName
            self.container = container
            self.provider = provider
            self.sasToken = sasToken
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2V4Response: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [String]
        public var result: JSON
        public let success: Cloudflare.R2V4Response.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [String], result: JSON) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [String], result: JSON, success: Cloudflare.R2V4Response.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.R2V4Response.Success {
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

extension Cloudflare.R2V4Response {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimekitPoll: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var options: [Cloudflare.RealtimekitPoll.Options]
        public var question: String
        public var anonymous: Bool?
        public var createdBy: String?
        public var hideVotes: Bool?
        public var voted: [String]?

        public init(id: String, options: [Cloudflare.RealtimekitPoll.Options], question: String, anonymous: Bool? = nil, createdBy: String? = nil, hideVotes: Bool? = nil, voted: [String]? = nil) {
            self.id = id
            self.options = options
            self.question = question
            self.anonymous = anonymous
            self.createdBy = createdBy
            self.hideVotes = hideVotes
            self.voted = voted
        }
    }
}

extension Cloudflare.RealtimekitPoll {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Options: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var text: String
        public var votes: [Cloudflare.Votes]

        public init(count: Int64, text: String, votes: [Cloudflare.Votes]) {
            self.count = count
            self.text = text
            self.votes = votes
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimekitAIConfig: Hashable, Sendable, JSON.Coded {
        public var summarization: Cloudflare.RealtimekitSummarizationConfig?
        public var transcription: Cloudflare.RealtimekitTranscriptionConfig?

        public init(summarization: Cloudflare.RealtimekitSummarizationConfig? = nil, transcription: Cloudflare.RealtimekitTranscriptionConfig? = nil) {
            self.summarization = summarization
            self.transcription = transcription
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimekitRecordingConfig: Hashable, Sendable, JSON.Coded {
        public var audioConfig: Cloudflare.RealtimekitAudioConfig?
        public var fileNamePrefix: String?
        public var liveStreamingConfig: Cloudflare.RealtimekitLivestreamingConfig?
        public var maxSeconds: Int64?
        public var realtimekitBucketConfig: Cloudflare.RealtimekitRealtimekitBucketConfig?
        public var storageConfig: Cloudflare.RealtimekitStorageConfig?
        public var videoConfig: Cloudflare.RealtimekitVideoConfig?

        public init(
            audioConfig: Cloudflare.RealtimekitAudioConfig? = nil,
            fileNamePrefix: String? = nil,
            liveStreamingConfig: Cloudflare.RealtimekitLivestreamingConfig? = nil,
            maxSeconds: Int64? = nil,
            realtimekitBucketConfig: Cloudflare.RealtimekitRealtimekitBucketConfig? = nil,
            storageConfig: Cloudflare.RealtimekitStorageConfig? = nil,
            videoConfig: Cloudflare.RealtimekitVideoConfig? = nil
        ) {
            self.audioConfig = audioConfig
            self.fileNamePrefix = fileNamePrefix
            self.liveStreamingConfig = liveStreamingConfig
            self.maxSeconds = maxSeconds
            self.realtimekitBucketConfig = realtimekitBucketConfig
            self.storageConfig = storageConfig
            self.videoConfig = videoConfig
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimekitStartReason: Hashable, Sendable, JSON.Coded {
        public var caller: Cloudflare.Caller?
        public var reason: Cloudflare.RealtimekitStartReason.Reason?

        public init(caller: Cloudflare.Caller? = nil, reason: Cloudflare.RealtimekitStartReason.Reason? = nil) {
            self.caller = caller
            self.reason = reason
        }
    }
}

extension Cloudflare.RealtimekitStartReason.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "API_CALL": .apiCall
            case "RECORD_ON_START": .recordOnStart
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .apiCall: "API_CALL"
        case .recordOnStart: "RECORD_ON_START"
        case .other(let value): value
        }
    }
}

extension Cloudflare.RealtimekitStartReason {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case apiCall
        case recordOnStart
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimekitStopReason: Hashable, Sendable, JSON.Coded {
        public var caller: Cloudflare.Caller?
        public var reason: Cloudflare.RealtimekitStopReason.Reason?

        public init(caller: Cloudflare.Caller? = nil, reason: Cloudflare.RealtimekitStopReason.Reason? = nil) {
            self.caller = caller
            self.reason = reason
        }
    }
}

extension Cloudflare.RealtimekitStopReason.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "API_CALL": .apiCall
            case "INTERNAL_ERROR": .internalError
            case "ALL_PEERS_LEFT": .allPeersLeft
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .apiCall: "API_CALL"
        case .internalError: "INTERNAL_ERROR"
        case .allPeersLeft: "ALL_PEERS_LEFT"
        case .other(let value): value
        }
    }
}

extension Cloudflare.RealtimekitStopReason {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case apiCall
        case internalError
        case allPeersLeft
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimekitParticipantsList: Hashable, Sendable, JSON.Coded {
        public var createdAt: String?
        public var customParticipantId: String?
        public var displayName: String?
        public var duration: Double?
        public var id: String?
        public var joinedAt: String?
        public var leftAt: String?
        public var peerEvents: [Cloudflare.RealtimekitPeerEvent]?
        public var presetName: String?
        public var updatedAt: String?
        public var userId: String?

        public init(
            createdAt: String? = nil,
            customParticipantId: String? = nil,
            displayName: String? = nil,
            duration: Double? = nil,
            id: String? = nil,
            joinedAt: String? = nil,
            leftAt: String? = nil,
            peerEvents: [Cloudflare.RealtimekitPeerEvent]? = nil,
            presetName: String? = nil,
            updatedAt: String? = nil,
            userId: String? = nil
        ) {
            self.createdAt = createdAt
            self.customParticipantId = customParticipantId
            self.displayName = displayName
            self.duration = duration
            self.id = id
            self.joinedAt = joinedAt
            self.leftAt = leftAt
            self.peerEvents = peerEvents
            self.presetName = presetName
            self.updatedAt = updatedAt
            self.userId = userId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimekitWebhooksListSuccessResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Cloudflare.RealtimekitWebhook]
        public var success: Bool

        public init(data: [Cloudflare.RealtimekitWebhook], success: Bool) {
            self.data = data
            self.success = success
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimekitWebhookSuccessResponse: Hashable, Sendable, JSON.Coded {
        public var data: Cloudflare.RealtimekitWebhook
        public var success: Bool

        public init(data: Cloudflare.RealtimekitWebhook, success: Bool) {
            self.data = data
            self.success = success
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegistrarSandboxRegistrationContactPatch: Hashable, Sendable, JSON.Coded {
        public var email: String?
        public var fax: String?
        public var phone: String?
        public var postalInfo: Cloudflare.PostalInfo?

        public init(email: String? = nil, fax: String? = nil, phone: String? = nil, postalInfo: Cloudflare.PostalInfo? = nil) {
            self.email = email
            self.fax = fax
            self.phone = phone
            self.postalInfo = postalInfo
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegistrarRegistrationContactPatch: Hashable, Sendable, JSON.Coded {
        public var email: String?
        public var fax: String?
        public var phone: String?
        public var postalInfo: Cloudflare.PostalInfo?

        public init(email: String? = nil, fax: String? = nil, phone: String? = nil, postalInfo: Cloudflare.PostalInfo? = nil) {
            self.email = email
            self.fax = fax
            self.phone = phone
            self.postalInfo = postalInfo
        }
    }
}
