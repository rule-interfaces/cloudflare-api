public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomIndicatorFeedsUploadStatus: Hashable, Sendable, JSON.Coded {
        public var attempts: Int64
        public var feedId: Int64
        public var filename: String
        public var pollAfterSeconds: Int64
        public var status: String
        public var uploadId: Int64
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var error: String?
        public var stage: Cloudflare.CustomIndicatorFeedsUploadStatus.Stage?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            attempts: Int64,
            feedId: Int64,
            filename: String,
            pollAfterSeconds: Int64,
            status: String,
            uploadId: Int64,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            error: String? = nil,
            stage: Cloudflare.CustomIndicatorFeedsUploadStatus.Stage? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.attempts = attempts
            self.feedId = feedId
            self.filename = filename
            self.pollAfterSeconds = pollAfterSeconds
            self.status = status
            self.uploadId = uploadId
            self.createdAt = createdAt
            self.error = error
            self.stage = stage
            self.updatedAt = updatedAt
        }
    }
}

extension Cloudflare.CustomIndicatorFeedsUploadStatus.Stage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "queued": .queued
            case "loading": .loading
            case "provisioning": .provisioning
            case "retrying": .retrying
            case "complete": .complete
            case "error": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .queued: "queued"
        case .loading: "loading"
        case .provisioning: "provisioning"
        case .retrying: "retrying"
        case .complete: "complete"
        case .error: "error"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CustomIndicatorFeedsUploadStatus {
    public enum Stage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case queued
        case loading
        case provisioning
        case retrying
        case complete
        case error
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomIndicatorFeedsIndicatorFeedItem: Hashable, Sendable, JSON.Coded {
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var id: Int64?
        public var isAttributable: Bool?
        public var isDownloadable: Bool?
        public var isPublic: Bool?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?

        public init(
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            id: Int64? = nil,
            isAttributable: Bool? = nil,
            isDownloadable: Bool? = nil,
            isPublic: Bool? = nil,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil
        ) {
            self.createdOn = createdOn
            self.description = description
            self.id = id
            self.isAttributable = isAttributable
            self.isDownloadable = isDownloadable
            self.isPublic = isPublic
            self.modifiedOn = modifiedOn
            self.name = name
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudforceOneWhoisWhois: Hashable, Sendable, JSON.Coded {
        public var dnssec: Bool
        public var domain: String
        public var `extension`: String
        public var found: Bool
        public var nameservers: [String]
        public var punycode: String
        public var registrant: String
        public var registrar: String
        public var administrativeCity: String?
        public var administrativeCountry: String?
        public var administrativeEmail: String?
        public var administrativeFax: String?
        public var administrativeFaxExt: String?
        public var administrativeId: String?
        public var administrativeName: String?
        public var administrativeOrg: String?
        public var administrativePhone: String?
        public var administrativePhoneExt: String?
        public var administrativePostalCode: String?
        public var administrativeProvince: String?
        public var administrativeReferralUrl: String?
        public var administrativeStreet: String?
        public var billingCity: String?
        public var billingCountry: String?
        public var billingEmail: String?
        public var billingFax: String?
        public var billingFaxExt: String?
        public var billingId: String?
        public var billingName: String?
        public var billingOrg: String?
        public var billingPhone: String?
        public var billingPhoneExt: String?
        public var billingPostalCode: String?
        public var billingProvince: String?
        public var billingReferralUrl: String?
        public var billingStreet: String?
        public var createdDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdDateRaw: String?
        public var expirationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var expirationDateRaw: String?
        public var id: String?
        public var registrantCity: String?
        public var registrantCountry: String?
        public var registrantEmail: String?
        public var registrantFax: String?
        public var registrantFaxExt: String?
        public var registrantId: String?
        public var registrantName: String?
        public var registrantOrg: String?
        public var registrantPhone: String?
        public var registrantPhoneExt: String?
        public var registrantPostalCode: String?
        public var registrantProvince: String?
        public var registrantReferralUrl: String?
        public var registrantStreet: String?
        public var registrarCity: String?
        public var registrarCountry: String?
        public var registrarEmail: String?
        public var registrarFax: String?
        public var registrarFaxExt: String?
        public var registrarId: String?
        public var registrarName: String?
        public var registrarOrg: String?
        public var registrarPhone: String?
        public var registrarPhoneExt: String?
        public var registrarPostalCode: String?
        public var registrarProvince: String?
        public var registrarReferralUrl: String?
        public var registrarStreet: String?
        public var status: [String]?
        public var technicalCity: String?
        public var technicalCountry: String?
        public var technicalEmail: String?
        public var technicalFax: String?
        public var technicalFaxExt: String?
        public var technicalId: String?
        public var technicalName: String?
        public var technicalOrg: String?
        public var technicalPhone: String?
        public var technicalPhoneExt: String?
        public var technicalPostalCode: String?
        public var technicalProvince: String?
        public var technicalReferralUrl: String?
        public var technicalStreet: String?
        public var updatedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedDateRaw: String?
        public var whoisServer: String?

        @inline(never)
        public init(
            dnssec: Bool,
            domain: String,
            extension: String,
            found: Bool,
            nameservers: [String],
            punycode: String,
            registrant: String,
            registrar: String,
            administrativeCity: String? = nil,
            administrativeCountry: String? = nil,
            administrativeEmail: String? = nil,
            administrativeFax: String? = nil,
            administrativeFaxExt: String? = nil,
            administrativeId: String? = nil,
            administrativeName: String? = nil,
            administrativeOrg: String? = nil,
            administrativePhone: String? = nil,
            administrativePhoneExt: String? = nil,
            administrativePostalCode: String? = nil,
            administrativeProvince: String? = nil,
            administrativeReferralUrl: String? = nil,
            administrativeStreet: String? = nil,
            billingCity: String? = nil,
            billingCountry: String? = nil,
            billingEmail: String? = nil,
            billingFax: String? = nil,
            billingFaxExt: String? = nil,
            billingId: String? = nil,
            billingName: String? = nil,
            billingOrg: String? = nil,
            billingPhone: String? = nil,
            billingPhoneExt: String? = nil,
            billingPostalCode: String? = nil,
            billingProvince: String? = nil,
            billingReferralUrl: String? = nil,
            billingStreet: String? = nil,
            createdDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdDateRaw: String? = nil,
            expirationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            expirationDateRaw: String? = nil,
            id: String? = nil,
            registrantCity: String? = nil,
            registrantCountry: String? = nil,
            registrantEmail: String? = nil,
            registrantFax: String? = nil,
            registrantFaxExt: String? = nil,
            registrantId: String? = nil,
            registrantName: String? = nil,
            registrantOrg: String? = nil,
            registrantPhone: String? = nil,
            registrantPhoneExt: String? = nil,
            registrantPostalCode: String? = nil,
            registrantProvince: String? = nil,
            registrantReferralUrl: String? = nil,
            registrantStreet: String? = nil,
            registrarCity: String? = nil,
            registrarCountry: String? = nil,
            registrarEmail: String? = nil,
            registrarFax: String? = nil,
            registrarFaxExt: String? = nil,
            registrarId: String? = nil,
            registrarName: String? = nil,
            registrarOrg: String? = nil,
            registrarPhone: String? = nil,
            registrarPhoneExt: String? = nil,
            registrarPostalCode: String? = nil,
            registrarProvince: String? = nil,
            registrarReferralUrl: String? = nil,
            registrarStreet: String? = nil,
            status: [String]? = nil,
            technicalCity: String? = nil,
            technicalCountry: String? = nil,
            technicalEmail: String? = nil,
            technicalFax: String? = nil,
            technicalFaxExt: String? = nil,
            technicalId: String? = nil,
            technicalName: String? = nil,
            technicalOrg: String? = nil,
            technicalPhone: String? = nil,
            technicalPhoneExt: String? = nil,
            technicalPostalCode: String? = nil,
            technicalProvince: String? = nil,
            technicalReferralUrl: String? = nil,
            technicalStreet: String? = nil,
            updatedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedDateRaw: String? = nil,
            whoisServer: String? = nil
        ) {
            self.dnssec = dnssec
            self.domain = domain
            self.`extension` = `extension`
            self.found = found
            self.nameservers = nameservers
            self.punycode = punycode
            self.registrant = registrant
            self.registrar = registrar
            self.administrativeCity = administrativeCity
            self.administrativeCountry = administrativeCountry
            self.administrativeEmail = administrativeEmail
            self.administrativeFax = administrativeFax
            self.administrativeFaxExt = administrativeFaxExt
            self.administrativeId = administrativeId
            self.administrativeName = administrativeName
            self.administrativeOrg = administrativeOrg
            self.administrativePhone = administrativePhone
            self.administrativePhoneExt = administrativePhoneExt
            self.administrativePostalCode = administrativePostalCode
            self.administrativeProvince = administrativeProvince
            self.administrativeReferralUrl = administrativeReferralUrl
            self.administrativeStreet = administrativeStreet
            self.billingCity = billingCity
            self.billingCountry = billingCountry
            self.billingEmail = billingEmail
            self.billingFax = billingFax
            self.billingFaxExt = billingFaxExt
            self.billingId = billingId
            self.billingName = billingName
            self.billingOrg = billingOrg
            self.billingPhone = billingPhone
            self.billingPhoneExt = billingPhoneExt
            self.billingPostalCode = billingPostalCode
            self.billingProvince = billingProvince
            self.billingReferralUrl = billingReferralUrl
            self.billingStreet = billingStreet
            self.createdDate = createdDate
            self.createdDateRaw = createdDateRaw
            self.expirationDate = expirationDate
            self.expirationDateRaw = expirationDateRaw
            self.id = id
            self.registrantCity = registrantCity
            self.registrantCountry = registrantCountry
            self.registrantEmail = registrantEmail
            self.registrantFax = registrantFax
            self.registrantFaxExt = registrantFaxExt
            self.registrantId = registrantId
            self.registrantName = registrantName
            self.registrantOrg = registrantOrg
            self.registrantPhone = registrantPhone
            self.registrantPhoneExt = registrantPhoneExt
            self.registrantPostalCode = registrantPostalCode
            self.registrantProvince = registrantProvince
            self.registrantReferralUrl = registrantReferralUrl
            self.registrantStreet = registrantStreet
            self.registrarCity = registrarCity
            self.registrarCountry = registrarCountry
            self.registrarEmail = registrarEmail
            self.registrarFax = registrarFax
            self.registrarFaxExt = registrarFaxExt
            self.registrarId = registrarId
            self.registrarName = registrarName
            self.registrarOrg = registrarOrg
            self.registrarPhone = registrarPhone
            self.registrarPhoneExt = registrarPhoneExt
            self.registrarPostalCode = registrarPostalCode
            self.registrarProvince = registrarProvince
            self.registrarReferralUrl = registrarReferralUrl
            self.registrarStreet = registrarStreet
            self.status = status
            self.technicalCity = technicalCity
            self.technicalCountry = technicalCountry
            self.technicalEmail = technicalEmail
            self.technicalFax = technicalFax
            self.technicalFaxExt = technicalFaxExt
            self.technicalId = technicalId
            self.technicalName = technicalName
            self.technicalOrg = technicalOrg
            self.technicalPhone = technicalPhone
            self.technicalPhoneExt = technicalPhoneExt
            self.technicalPostalCode = technicalPostalCode
            self.technicalProvince = technicalProvince
            self.technicalReferralUrl = technicalReferralUrl
            self.technicalStreet = technicalStreet
            self.updatedDate = updatedDate
            self.updatedDateRaw = updatedDateRaw
            self.whoisServer = whoisServer
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var message: String

        public init(message: String) {
            self.message = message
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Gateway: Hashable, Sendable, JSON.Coded {
        @Named("requestId")
        public var requestId: String
        @Rest
        public var additional: [String: JSON]

        public init(requestId: String, additional: [String: JSON] = [:]) {
            self.requestId = requestId
            self.additional = additional
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileNaming: Hashable, Sendable, JSON.Coded {
        public var prefix: String?
        public var strategy: Cloudflare.FileNaming.Strategy?
        public var suffix: String?

        public init(prefix: String? = nil, strategy: Cloudflare.FileNaming.Strategy? = nil, suffix: String? = nil) {
            self.prefix = prefix
            self.strategy = strategy
            self.suffix = suffix
        }
    }
}

extension Cloudflare.FileNaming.Strategy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "serial": .serial
            case "uuid": .uuid
            case "uuid_v7": .uuidV7
            case "ulid": .ulid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .serial: "serial"
        case .uuid: "uuid"
        case .uuidV7: "uuid_v7"
        case .ulid: "ulid"
        case .other(let value): value
        }
    }
}

extension Cloudflare.FileNaming {
    public enum Strategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case serial
        case uuid
        case uuidV7
        case ulid
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudflarePipelinesSinkRollingPolicy: Hashable, Sendable, JSON.Coded {
        public var fileSizeBytes: UInt64?
        public var inactivitySeconds: UInt64?
        public var intervalSeconds: UInt64?

        public init(fileSizeBytes: UInt64? = nil, inactivitySeconds: UInt64? = nil, intervalSeconds: UInt64? = nil) {
            self.fileSizeBytes = fileSizeBytes
            self.inactivitySeconds = inactivitySeconds
            self.intervalSeconds = intervalSeconds
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudflarePipelinesSinkParquetFormat: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.CloudflarePipelinesSinkParquetFormat.TypeValue
        public var compression: Cloudflare.CloudflarePipelinesSinkParquetFormat.Compression?
        public var rowGroupBytes: Int64?

        public init(compression: Cloudflare.CloudflarePipelinesSinkParquetFormat.Compression? = nil, rowGroupBytes: Int64? = nil) {
            self.compression = compression
            self.rowGroupBytes = rowGroupBytes
            self.type = .parquet
        }

        private init(type: Cloudflare.CloudflarePipelinesSinkParquetFormat.TypeValue, compression: Cloudflare.CloudflarePipelinesSinkParquetFormat.Compression?, rowGroupBytes: Int64?) {
            self.type = type
            self.compression = compression
            self.rowGroupBytes = rowGroupBytes
        }
    }
}

extension Cloudflare.CloudflarePipelinesSinkParquetFormat.Compression {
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

extension Cloudflare.CloudflarePipelinesSinkParquetFormat.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.CloudflarePipelinesSinkParquetFormat {
    public enum Compression: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case uncompressed
        case snappy
        case gzip
        case zstd
        case lz4
        case other(String)
    }
}

extension Cloudflare.CloudflarePipelinesSinkParquetFormat {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case parquet
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudflarePipelinesSourceField: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: Cloudflare.CloudflarePipelinesSourceField.TypeValue
        public var metadataKey: String?
        public var required: Bool?
        public var sqlName: String?
        public var unit: Cloudflare.CloudflarePipelinesSourceField.Unit?
        public var fields: [Cloudflare.CloudflarePipelinesSourceField]?
        public var items: Cloudflare.Indirect<Cloudflare.CloudflarePipelinesSourceField>?

        public init(
            name: String,
            type: Cloudflare.CloudflarePipelinesSourceField.TypeValue,
            metadataKey: String? = nil,
            required: Bool? = nil,
            sqlName: String? = nil,
            unit: Cloudflare.CloudflarePipelinesSourceField.Unit? = nil,
            fields: [Cloudflare.CloudflarePipelinesSourceField]? = nil,
            items: Cloudflare.Indirect<Cloudflare.CloudflarePipelinesSourceField>? = nil
        ) {
            self.name = name
            self.type = type
            self.metadataKey = metadataKey
            self.required = required
            self.sqlName = sqlName
            self.unit = unit
            self.fields = fields
            self.items = items
        }
    }
}

extension Cloudflare.CloudflarePipelinesSourceField.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "int32": .int32
            case "int64": .int64
            case "float32": .float32
            case "float64": .float64
            case "bool": .bool
            case "string": .string
            case "binary": .binary
            case "timestamp": .timestamp
            case "json": .json
            case "struct": .`struct`
            case "list": .list
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .int32: "int32"
        case .int64: "int64"
        case .float32: "float32"
        case .float64: "float64"
        case .bool: "bool"
        case .string: "string"
        case .binary: "binary"
        case .timestamp: "timestamp"
        case .json: "json"
        case .`struct`: "struct"
        case .list: "list"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CloudflarePipelinesSourceField.Unit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "second": .second
            case "millisecond": .millisecond
            case "microsecond": .microsecond
            case "nanosecond": .nanosecond
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .second: "second"
        case .millisecond: "millisecond"
        case .microsecond: "microsecond"
        case .nanosecond: "nanosecond"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CloudflarePipelinesSourceField {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case int32
        case int64
        case float32
        case float64
        case bool
        case string
        case binary
        case timestamp
        case json
        case `struct`
        case list
        case other(String)
    }
}

extension Cloudflare.CloudflarePipelinesSourceField {
    public enum Unit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case second
        case millisecond
        case microsecond
        case nanosecond
        case other(String)
    }
}

extension Cloudflare {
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

extension Cloudflare.Destination: Swift.CustomReflectable {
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

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GroupBys: Hashable, Sendable, JSON.Coded {
        public var type: Cloudflare.GroupBys.TypeValue
        public var value: String

        public init(type: Cloudflare.GroupBys.TypeValue, value: String) {
            self.type = type
            self.value = value
        }
    }
}

extension Cloudflare.GroupBys.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "string": .string
            case "number": .number
            case "boolean": .boolean
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .string: "string"
        case .number: "number"
        case .boolean: "boolean"
        case .other(let value): value
        }
    }
}

extension Cloudflare.GroupBys {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case string
        case number
        case boolean
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Havings: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var operation: Cloudflare.Havings.Operation
        public var value: Double

        public init(key: String, operation: Cloudflare.Havings.Operation, value: Double) {
            self.key = key
            self.operation = operation
            self.value = value
        }
    }
}

extension Cloudflare.Havings.Operation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eq": .eq
            case "neq": .neq
            case "gt": .gt
            case "gte": .gte
            case "lt": .lt
            case "lte": .lte
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eq: "eq"
        case .neq: "neq"
        case .gt: "gt"
        case .gte: "gte"
        case .lt: "lt"
        case .lte: "lte"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Havings {
    public enum Operation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eq
        case neq
        case gt
        case gte
        case lt
        case lte
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DefaultRetention: Hashable, Sendable, JSON.Coded {
        public var errorRetention: Int64?
        public var successRetention: Int64?

        public init(errorRetention: Int64? = nil, successRetention: Int64? = nil) {
            self.errorRetention = errorRetention
            self.successRetention = successRetention
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamAccount: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var type: Cloudflare.IamAccount.TypeValue
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var legacyFlags: Cloudflare.IamAccount.LegacyFlags?
        public var managedBy: Cloudflare.IamAccount.ManagedBy?
        public var settings: Cloudflare.IamAccount.Settings?

        public init(
            id: String,
            name: String,
            type: Cloudflare.IamAccount.TypeValue,
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            legacyFlags: Cloudflare.IamAccount.LegacyFlags? = nil,
            managedBy: Cloudflare.IamAccount.ManagedBy? = nil,
            settings: Cloudflare.IamAccount.Settings? = nil
        ) {
            self.id = id
            self.name = name
            self.type = type
            self.createdOn = createdOn
            self.legacyFlags = legacyFlags
            self.managedBy = managedBy
            self.settings = settings
        }
    }
}

extension Cloudflare.IamAccount.LegacyFlags {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnterpriseZoneQuota: Hashable, Sendable, JSON.Coded {
        public var available: Int64?
        public var current: Int64?
        public var maximum: Int64?

        public init(available: Int64? = nil, current: Int64? = nil, maximum: Int64? = nil) {
            self.available = available
            self.current = current
            self.maximum = maximum
        }
    }
}

extension Cloudflare.IamAccount.TypeValue {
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

extension Cloudflare.IamAccount {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LegacyFlags: Hashable, Sendable, JSON.Coded {
        public var enterpriseZoneQuota: Cloudflare.IamAccount.LegacyFlags.EnterpriseZoneQuota?

        public init(enterpriseZoneQuota: Cloudflare.IamAccount.LegacyFlags.EnterpriseZoneQuota? = nil) {
            self.enterpriseZoneQuota = enterpriseZoneQuota
        }
    }
}

extension Cloudflare.IamAccount {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManagedBy: Hashable, Sendable, JSON.Coded {
        public var parentOrgId: String?
        public var parentOrgName: String?
        public var rootOrgId: String?
        public var shouldDisplayParentOrgs: Bool?

        public init(parentOrgId: String? = nil, parentOrgName: String? = nil, rootOrgId: String? = nil, shouldDisplayParentOrgs: Bool? = nil) {
            self.parentOrgId = parentOrgId
            self.parentOrgName = parentOrgName
            self.rootOrgId = rootOrgId
            self.shouldDisplayParentOrgs = shouldDisplayParentOrgs
        }
    }
}

extension Cloudflare.IamAccount {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Settings: Hashable, Sendable, JSON.Coded {
        public var abuseContactEmail: String?
        public var enforceTwofactor: Bool?

        public init(abuseContactEmail: String? = nil, enforceTwofactor: Bool? = nil) {
            self.abuseContactEmail = abuseContactEmail
            self.enforceTwofactor = enforceTwofactor
        }
    }
}

extension Cloudflare.IamAccount {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case enterprise
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CwsCategoryApplication: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var name: String

        public init(key: String, name: String) {
            self.key = key
            self.name = name
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamOauthScope: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var category: String?
        public var scopes: [String]?

        public init(id: String, name: String, category: String? = nil, scopes: [String]? = nil) {
            self.id = id
            self.name = name
            self.category = category
            self.scopes = scopes
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CpsApiResponseMessage: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String

        public init(code: Int64, message: String) {
            self.code = code
            self.message = message
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamOrganization: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var permissions: [String]?
        public var roles: [String]?
        public var status: Cloudflare.IamOrganization.Status?

        public init(id: String? = nil, name: String? = nil, permissions: [String]? = nil, roles: [String]? = nil, status: Cloudflare.IamOrganization.Status? = nil) {
            self.id = id
            self.name = name
            self.permissions = permissions
            self.roles = roles
            self.status = status
        }
    }
}

extension Cloudflare.IamOrganization.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "member": .member
            case "invited": .invited
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .member: "member"
        case .invited: "invited"
        case .other(let value): value
        }
    }
}

extension Cloudflare.IamOrganization {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case member
        case invited
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsRecordsSettings: Hashable, Sendable, JSON.Coded {
        public var ipv4Only: Bool?
        public var ipv6Only: Bool?

        public init(ipv4Only: Bool? = nil, ipv6Only: Bool? = nil) {
            self.ipv4Only = ipv4Only
            self.ipv6Only = ipv6Only
        }
    }
}

extension Cloudflare {
    public enum DnsRecordsTtl: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case integer2(Int64)
        case other(JSON)
    }
}

extension Cloudflare.DnsRecordsTtl {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .integer(try Int64.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber { return .integer2(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .integer2(let value): try Int64.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var priority: Int64?
        public var target: String?
        public var value: String?

        public init(priority: Int64? = nil, target: String? = nil, value: String? = nil) {
            self.priority = priority
            self.target = target
            self.value = value
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data2: Hashable, Sendable, JSON.Coded {
        public var certificate: String?
        public var matchingType: Int64?
        public var selector: Int64?
        public var usage: Int64?

        public init(certificate: String? = nil, matchingType: Int64? = nil, selector: Int64? = nil, usage: Int64? = nil) {
            self.certificate = certificate
            self.matchingType = matchingType
            self.selector = selector
            self.usage = usage
        }
    }
}
