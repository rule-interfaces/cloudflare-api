public import Cloudflare_Namespace
import Coder_Macros
public import JSON
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CcContainerImagePreparation: Hashable, Sendable, JSON.Coded {
        public var image: String
        public var status: Cloudflare.CcContainerImagePreparation.Status
        public var artifactDigest: String?
        public var reason: String?

        public init(image: String, status: Cloudflare.CcContainerImagePreparation.Status, artifactDigest: String? = nil, reason: String? = nil) {
            self.image = image
            self.status = status
            self.artifactDigest = artifactDigest
            self.reason = reason
        }
    }
}

extension Cloudflare.CcContainerImagePreparation.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "ready": .ready
            case "error": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .ready: "ready"
        case .error: "error"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CcContainerImagePreparation {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case ready
        case error
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CcCustomerImageRegistry: Hashable, Sendable, JSON.Coded {
        public var createdAt: String
        public var domain: String
        public var kind: Cloudflare.CcCustomerImageRegistry.Kind?
        public var publicKey: String?

        public init(createdAt: String, domain: String, kind: Cloudflare.CcCustomerImageRegistry.Kind? = nil, publicKey: String? = nil) {
            self.createdAt = createdAt
            self.domain = domain
            self.kind = kind
            self.publicKey = publicKey
        }
    }
}

extension Cloudflare.CcCustomerImageRegistry.Kind.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ECR": .ecr
            case "DockerHub": .dockerHub
            case "GAR": .gar
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ecr: "ECR"
        case .dockerHub: "DockerHub"
        case .gar: "GAR"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CcCustomerImageRegistry.Kind {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("ECR"), .string("DockerHub"), .string("GAR")].contains(json) {
                    return .choice(try Cloudflare.CcCustomerImageRegistry.Kind.Choice.coder.parse(json: json))
                }
                if json.isString && [.string("default")].contains(json) { return .`default`(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Cloudflare.CcCustomerImageRegistry.Kind.Choice.coder.json(value)
                case .`default`(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.CcCustomerImageRegistry.Kind {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ecr
        case dockerHub
        case gar
        case other(String)
    }
}

extension Cloudflare.CcCustomerImageRegistry {
    public enum Kind: Hashable, Sendable, JSON.Coded {
        indirect case choice(Cloudflare.CcCustomerImageRegistry.Kind.Choice)
        indirect case `default`(String)
        case other(JSON)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CcContainersDeleteImageRegistryResponseBody: Hashable, Sendable, JSON.Coded {
        public var domain: String

        public init(domain: String) {
            self.domain = domain
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CcContainersAccountRegistryToken: Hashable, Sendable, JSON.Coded {
        public var accountId: String
        public var password: String
        public var registryHost: String
        public var username: String

        public init(accountId: String, password: String, registryHost: String, username: String) {
            self.accountId = accountId
            self.password = password
            self.registryHost = registryHost
            self.username = username
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct CcSnapshot: Hashable, Sendable, JSON.Coded {
        public var applicationId: String
        public var blobSizeBytes: Int64
        public var createdAt: String
        public var id: String
        public var snapshotType: Cloudflare.CcSnapshot.SnapshotType
        public var dirId: String?
        public var imageDigest: String?
        public var imageRef: String?
        public var parentSnapshotId: String?

        public init(
            applicationId: String,
            blobSizeBytes: Int64,
            createdAt: String,
            id: String,
            snapshotType: Cloudflare.CcSnapshot.SnapshotType,
            dirId: String? = nil,
            imageDigest: String? = nil,
            imageRef: String? = nil,
            parentSnapshotId: String? = nil
        ) {
            self.applicationId = applicationId
            self.blobSizeBytes = blobSizeBytes
            self.createdAt = createdAt
            self.id = id
            self.snapshotType = snapshotType
            self.dirId = dirId
            self.imageDigest = imageDigest
            self.imageRef = imageRef
            self.parentSnapshotId = parentSnapshotId
        }
    }
}

extension Cloudflare.CcSnapshot.SnapshotType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "rootfs": .rootfs
            case "directory": .directory
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rootfs: "rootfs"
        case .directory: "directory"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CcSnapshot {
    public enum SnapshotType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rootfs
        case directory
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CcDeletedSnapshot: Hashable, Sendable, JSON.Coded {
        public var bytesReclaimed: Int64
        public var id: String

        public init(bytesReclaimed: Int64, id: String) {
            self.bytesReclaimed = bytesReclaimed
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CcSnapshotDeletionInProgress: Hashable, Sendable, JSON.Coded {
        public var bytesReclaimed: Int64
        public var id: String

        public init(bytesReclaimed: Int64, id: String) {
            self.bytesReclaimed = bytesReclaimed
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountUserGroupMembersUpdateRequest: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudflareK2K2StreamWorkerBindingInput: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdvancedDdosProtectionNewPrefix: Hashable, Sendable, JSON.Coded {
        public var comment: String
        public var excluded: Bool
        public var prefix: String

        public init(comment: String, excluded: Bool, prefix: String) {
            self.comment = comment
            self.excluded = excluded
            self.prefix = prefix
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuildConfig: Hashable, Sendable, JSON.Coded {
        public var buildCaching: Bool?
        public var buildCommand: String?
        public var destinationDir: String?
        public var rootDir: String?
        public var webAnalyticsTag: String?
        public var webAnalyticsToken: String?

        public init(buildCaching: Bool? = nil, buildCommand: String? = nil, destinationDir: String? = nil, rootDir: String? = nil, webAnalyticsTag: String? = nil, webAnalyticsToken: String? = nil) {
            self.buildCaching = buildCaching
            self.buildCommand = buildCommand
            self.destinationDir = destinationDir
            self.rootDir = rootDir
            self.webAnalyticsTag = webAnalyticsTag
            self.webAnalyticsToken = webAnalyticsToken
        }
    }
}

extension Cloudflare.BuildConfig: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "buildCaching": buildCaching as Any,
                "buildCommand": buildCommand as Any,
                "destinationDir": destinationDir as Any,
                "rootDir": rootDir as Any,
                "webAnalyticsTag": webAnalyticsTag as Any,
                "webAnalyticsToken": webAnalyticsToken.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare {
    public enum CloudflarePipelinesFormat: Hashable, Sendable, JSON.Coded {
        indirect case json(Cloudflare.CloudflarePipelinesFormat.Json)
        indirect case parquet(Cloudflare.CloudflarePipelinesFormat.Parquet)
        case other(JSON)
    }
}

extension Cloudflare.CloudflarePipelinesFormat.Json.DecimalEncoding {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "number": .number
            case "string": .string
            case "bytes": .bytes
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .number: "number"
        case .string: "string"
        case .bytes: "bytes"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CloudflarePipelinesFormat.Json.TimestampFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "rfc3339": .rfc3339
            case "unix_millis": .unixMillis
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rfc3339: "rfc3339"
        case .unixMillis: "unix_millis"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CloudflarePipelinesFormat.Json.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.CloudflarePipelinesFormat.Json {
    public enum DecimalEncoding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case number
        case string
        case bytes
        case other(String)
    }
}

extension Cloudflare.CloudflarePipelinesFormat.Json {
    public enum TimestampFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rfc3339
        case unixMillis
        case other(String)
    }
}

extension Cloudflare.CloudflarePipelinesFormat.Json {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case json
    }
}

extension Cloudflare.CloudflarePipelinesFormat.Parquet.Compression {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "uncompressed": .uncompressed
            case "snappy": .snappy
            case "gzip": .gzip
            case "zstd": .zstd
            case "lz4": .lz4
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .uncompressed: "uncompressed"
        case .snappy: "snappy"
        case .gzip: "gzip"
        case .zstd: "zstd"
        case .lz4: "lz4"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CloudflarePipelinesFormat.Parquet.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.CloudflarePipelinesFormat.Parquet {
    public enum Compression: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case uncompressed
        case snappy
        case gzip
        case zstd
        case lz4
        case other(String)
    }
}

extension Cloudflare.CloudflarePipelinesFormat.Parquet {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case parquet
    }
}

extension Cloudflare.CloudflarePipelinesFormat {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("json") { return .json(try Cloudflare.CloudflarePipelinesFormat.Json.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("parquet") { return .parquet(try Cloudflare.CloudflarePipelinesFormat.Parquet.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .json(let value): try Cloudflare.CloudflarePipelinesFormat.Json.coder.json(value)
                case .parquet(let value): try Cloudflare.CloudflarePipelinesFormat.Parquet.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.CloudflarePipelinesFormat {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Json: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.CloudflarePipelinesFormat.Json.TypeValue
        public var decimalEncoding: Cloudflare.CloudflarePipelinesFormat.Json.DecimalEncoding?
        public var timestampFormat: Cloudflare.CloudflarePipelinesFormat.Json.TimestampFormat?
        public var unstructured: Bool?

        public init(
            decimalEncoding: Cloudflare.CloudflarePipelinesFormat.Json.DecimalEncoding? = nil,
            timestampFormat: Cloudflare.CloudflarePipelinesFormat.Json.TimestampFormat? = nil,
            unstructured: Bool? = nil
        ) {
            self.decimalEncoding = decimalEncoding
            self.timestampFormat = timestampFormat
            self.unstructured = unstructured
            self.type = .json
        }

        private init(
            type: Cloudflare.CloudflarePipelinesFormat.Json.TypeValue,
            decimalEncoding: Cloudflare.CloudflarePipelinesFormat.Json.DecimalEncoding?,
            timestampFormat: Cloudflare.CloudflarePipelinesFormat.Json.TimestampFormat?,
            unstructured: Bool?
        ) {
            self.type = type
            self.decimalEncoding = decimalEncoding
            self.timestampFormat = timestampFormat
            self.unstructured = unstructured
        }
    }
}

extension Cloudflare.CloudflarePipelinesFormat {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parquet: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.CloudflarePipelinesFormat.Parquet.TypeValue
        public var compression: Cloudflare.CloudflarePipelinesFormat.Parquet.Compression?
        public var rowGroupBytes: Int64?

        public init(compression: Cloudflare.CloudflarePipelinesFormat.Parquet.Compression? = nil, rowGroupBytes: Int64? = nil) {
            self.compression = compression
            self.rowGroupBytes = rowGroupBytes
            self.type = .parquet
        }

        private init(type: Cloudflare.CloudflarePipelinesFormat.Parquet.TypeValue, compression: Cloudflare.CloudflarePipelinesFormat.Parquet.Compression?, rowGroupBytes: Int64?) {
            self.type = type
            self.compression = compression
            self.rowGroupBytes = rowGroupBytes
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Batch: Hashable, Sendable, JSON.Coded {
        public var maxBytes: Int64?
        public var maxDurationS: Double?
        public var maxRows: Int64?

        public init(maxBytes: Int64? = nil, maxDurationS: Double? = nil, maxRows: Int64? = nil) {
            self.maxBytes = maxBytes
            self.maxDurationS = maxDurationS
            self.maxRows = maxRows
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Acks: Hashable, Sendable, JSON.Coded {
        public var leaseId: String?

        public init(leaseId: String? = nil) {
            self.leaseId = leaseId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Audio: Hashable, Sendable, JSON.Coded {
        public var enableHighBitrate: Bool?
        public var enableStereo: Bool?

        public init(enableHighBitrate: Bool? = nil, enableStereo: Bool? = nil) {
            self.enableHighBitrate = enableHighBitrate
            self.enableStereo = enableStereo
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Audio2: Hashable, Sendable, JSON.Coded {
        public var canProduce: Cloudflare.Audio2.CanProduce

        public init(canProduce: Cloudflare.Audio2.CanProduce) {
            self.canProduce = canProduce
        }
    }
}

extension Cloudflare.Audio2.CanProduce {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALLOWED": .allowed
            case "NOT_ALLOWED": .notAllowed
            case "CAN_REQUEST": .canRequest
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allowed: "ALLOWED"
        case .notAllowed: "NOT_ALLOWED"
        case .canRequest: "CAN_REQUEST"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Audio2 {
    public enum CanProduce: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allowed
        case notAllowed
        case canRequest
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Audio3: Hashable, Sendable, JSON.Coded {
        public var canProduce: Cloudflare.Audio3.CanProduce?

        public init(canProduce: Cloudflare.Audio3.CanProduce? = nil) {
            self.canProduce = canProduce
        }
    }
}

extension Cloudflare.Audio3.CanProduce {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALLOWED": .allowed
            case "NOT_ALLOWED": .notAllowed
            case "CAN_REQUEST": .canRequest
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allowed: "ALLOWED"
        case .notAllowed: "NOT_ALLOWED"
        case .canRequest: "CAN_REQUEST"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Audio3 {
    public enum CanProduce: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allowed
        case notAllowed
        case canRequest
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillSubsComponentValue: Hashable, Sendable, JSON.Coded {
        public var `default`: Double?
        public var displayName: String?
        public var kind: Cloudflare.BillSubsComponentValue.Kind?
        public var name: String?
        public var price: Double?
        public var value: Double?

        public init(default: Double? = nil, displayName: String? = nil, kind: Cloudflare.BillSubsComponentValue.Kind? = nil, name: String? = nil, price: Double? = nil, value: Double? = nil) {
            self.`default` = `default`
            self.displayName = displayName
            self.kind = kind
            self.name = name
            self.price = price
            self.value = value
        }
    }
}

extension Cloudflare.BillSubsComponentValue.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enum": .`enum`
            case "sum": .sum
            case "usage": .usage
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`enum`: "enum"
        case .sum: "sum"
        case .usage: "usage"
        case .other(let value): value
        }
    }
}

extension Cloudflare.BillSubsComponentValue {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `enum`
        case sum
        case usage
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillSubsRatePlan: Hashable, Sendable, JSON.Coded {
        public var currency: String?
        public var externallyManaged: Bool?
        public var id: String?
        public var isContract: Bool?
        public var publicName: String?
        public var scope: String?
        public var sets: [String]?

        public init(currency: String? = nil, externallyManaged: Bool? = nil, id: String? = nil, isContract: Bool? = nil, publicName: String? = nil, scope: String? = nil, sets: [String]? = nil) {
            self.currency = currency
            self.externallyManaged = externallyManaged
            self.id = id
            self.isContract = isContract
            self.publicName = publicName
            self.scope = scope
            self.sets = sets
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Certificates: Hashable, Sendable, JSON.Coded {
        public var issuer: String
        @Named("subjectName")
        public var subjectName: String
        @Named("validFrom")
        public var validFrom: Double
        @Named("validTo")
        public var validTo: Double

        public init(issuer: String, subjectName: String, validFrom: Double, validTo: Double) {
            self.issuer = issuer
            self.subjectName = subjectName
            self.validFrom = validFrom
            self.validTo = validTo
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Attributes: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var value: String

        public init(name: String, value: String) {
            self.name = name
            self.value = value
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Categories: Hashable, Sendable, JSON.Coded {
        public var id: Double
        public var name: String
        public var superCategoryId: Double

        public init(id: Double, name: String, superCategoryId: Double) {
            self.id = id
            self.name = name
            self.superCategoryId = superCategoryId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Asn: Hashable, Sendable, JSON.Coded {
        public var asn: String
        public var country: String
        public var description: String
        public var ip: String
        public var name: String
        public var org: String

        public init(asn: String, country: String, description: String, ip: String, name: String, org: String) {
            self.asn = asn
            self.country = country
            self.description = description
            self.ip = ip
            self.name = name
            self.org = org
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct Automations: Hashable, Sendable, JSON.Coded {
        @Named("ansPolicyId")
        public var ansPolicyId: String
        public var created: Double
        public var enabled: Bool
        public var id: String
        public var name: String
        public var revision: Double
        public var scope: Cloudflare.Automations.Scope
        @Named("triggerType")
        public var triggerType: Cloudflare.Automations.TriggerType
        public var updated: Double
        @Named("createdByUserId")
        public var createdByUserId: String?
        @Named("inactivitySeconds")
        public var inactivitySeconds: Double?
        public var service: String?
        @Named("serviceType")
        public var serviceType: String?
        public var threshold: Double?
        @Named("updatedByUserId")
        public var updatedByUserId: String?

        public init(
            ansPolicyId: String,
            created: Double,
            enabled: Bool,
            id: String,
            name: String,
            revision: Double,
            scope: Cloudflare.Automations.Scope,
            triggerType: Cloudflare.Automations.TriggerType,
            updated: Double,
            createdByUserId: String? = nil,
            inactivitySeconds: Double? = nil,
            service: String? = nil,
            serviceType: String? = nil,
            threshold: Double? = nil,
            updatedByUserId: String? = nil
        ) {
            self.ansPolicyId = ansPolicyId
            self.created = created
            self.enabled = enabled
            self.id = id
            self.name = name
            self.revision = revision
            self.scope = scope
            self.triggerType = triggerType
            self.updated = updated
            self.createdByUserId = createdByUserId
            self.inactivitySeconds = inactivitySeconds
            self.service = service
            self.serviceType = serviceType
            self.threshold = threshold
            self.updatedByUserId = updatedByUserId
        }
    }
}

extension Cloudflare.Automations.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "account": .account
            case "service": .service
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .account: "account"
        case .service: "service"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Automations.TriggerType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "occurrence_threshold": .occurrenceThreshold
            case "recurrence_after_inactivity": .recurrenceAfterInactivity
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .occurrenceThreshold: "occurrence_threshold"
        case .recurrenceAfterInactivity: "recurrence_after_inactivity"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Automations {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case account
        case service
        case other(String)
    }
}

extension Cloudflare.Automations {
    public enum TriggerType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case occurrenceThreshold
        case recurrenceAfterInactivity
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatchBlock: Hashable, Sendable, JSON.Coded {
        public var nodes: [JSON]
        public let type: Cloudflare.CatchBlock.TypeValue

        public init(nodes: [JSON]) {
            self.nodes = nodes
            self.type = .block
        }

        private init(nodes: [JSON], type: Cloudflare.CatchBlock.TypeValue) {
            self.nodes = nodes
            self.type = type
        }
    }
}

extension Cloudflare.CatchBlock.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.CatchBlock {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case block
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct Branches: Hashable, Sendable, JSON.Coded {
        public var nodes: [JSON]
        public var condition: String?

        public init(nodes: [JSON], condition: String? = nil) {
            self.nodes = nodes
            self.condition = condition
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudflareK2K2ProduceRecord: Hashable, Sendable, JSON.Coded {
        public var content: String
        public var headers: [String: String]?

        public init(content: String, headers: [String: String]? = nil) {
            self.content = content
            self.headers = headers
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudflareK2K2ProduceResponse: Hashable, Sendable, JSON.Coded {
        public let success: Cloudflare.CloudflareK2K2ProduceResponse.Success

        public init() {
            self.success = .`true`
        }

        private init(success: Cloudflare.CloudflareK2K2ProduceResponse.Success) {
            self.success = success
        }
    }
}

extension Cloudflare.CloudflareK2K2ProduceResponse.Success {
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

extension Cloudflare.CloudflareK2K2ProduceResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Annotations3: Hashable, Sendable, JSON.Coded {
        @Named("clientCountryAlpha2")
        public var clientCountryAlpha2: String
        @Named("clientCountryName")
        public var clientCountryName: String
        public var value: String

        public init(clientCountryAlpha2: String, clientCountryName: String, value: String) {
            self.clientCountryAlpha2 = clientCountryAlpha2
            self.clientCountryName = clientCountryName
            self.value = value
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AsnInfo: Hashable, Sendable, JSON.Coded {
        public var asn: Int64
        public var countryCode: String
        public var orgName: String

        public init(asn: Int64, countryCode: String, orgName: String) {
            self.asn = asn
            self.countryCode = countryCode
            self.orgName = orgName
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AsnInfo2: Hashable, Sendable, JSON.Coded {
        @Named("13335")
        public var _13335: Cloudflare.AsnInfo2._13335

        public init(_13335: Cloudflare.AsnInfo2._13335) {
            self._13335 = _13335
        }
    }
}

extension Cloudflare.AsnInfo2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct _13335: Hashable, Sendable, JSON.Coded {
        public var asn: Int64
        public var country: String
        public var name: String

        public init(asn: Int64, country: String, name: String) {
            self.asn = asn
            self.country = country
            self.name = name
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlternateTerms: Hashable, Sendable, JSON.Coded {
        public var term: String
        public var description: String?

        public init(term: String, description: String? = nil) {
            self.term = term
            self.description = description
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AttackTechniques: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String?

        public init(id: String, name: String? = nil) {
            self.id = id
            self.name = name
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Categories2: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var name: String
        @Named("superCategoryId")
        public var superCategoryId: Int64

        public init(id: Int64, name: String, superCategoryId: Int64) {
            self.id = id
            self.name = name
            self.superCategoryId = superCategoryId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlogPost: Hashable, Sendable, JSON.Coded {
        public var label: String
        public var url: String

        public init(label: String, url: String) {
            self.label = label
            self.url = url
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudflareK2K2EmptyResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CloudflareK2K2EmptyResponse.Errors]
        public var messages: [Cloudflare.CloudflareK2K2EmptyResponse.Messages]
        public var result: JSON
        public var success: Bool

        public init(errors: [Cloudflare.CloudflareK2K2EmptyResponse.Errors], messages: [Cloudflare.CloudflareK2K2EmptyResponse.Messages], result: JSON, success: Bool) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.CloudflareK2K2EmptyResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var code: Int64?

        public init(message: String, code: Int64? = nil) {
            self.message = message
            self.code = code
        }
    }
}

extension Cloudflare.CloudflareK2K2EmptyResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var code: Int64?

        public init(message: String, code: Int64? = nil) {
            self.message = message
            self.code = code
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudflareK2K2ExtendResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CloudflareK2K2ExtendResponse.Errors]
        public var messages: [Cloudflare.CloudflareK2K2ExtendResponse.Messages]
        public var result: Cloudflare.CloudflareK2K2ExtendResponse.Result
        public var success: Bool

        public init(
            errors: [Cloudflare.CloudflareK2K2ExtendResponse.Errors],
            messages: [Cloudflare.CloudflareK2K2ExtendResponse.Messages],
            result: Cloudflare.CloudflareK2K2ExtendResponse.Result,
            success: Bool
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.CloudflareK2K2ExtendResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var code: Int64?

        public init(message: String, code: Int64? = nil) {
            self.message = message
            self.code = code
        }
    }
}

extension Cloudflare.CloudflareK2K2ExtendResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var code: Int64?

        public init(message: String, code: Int64? = nil) {
            self.message = message
            self.code = code
        }
    }
}

extension Cloudflare.CloudflareK2K2ExtendResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var leasedUntilMs: Int64

        public init(leasedUntilMs: Int64) {
            self.leasedUntilMs = leasedUntilMs
        }
    }
}
