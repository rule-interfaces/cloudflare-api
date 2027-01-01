public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Coder
public import Domain
public import IETF_RFC_3339
public import IETF_RFC_3986
public import IETF_RFC_6570
public import JSON
import JSON_Domain
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
import JSON_IETF_RFC_6570
public import JSON_Macros

extension Cloudflare {
    public enum CloudflarePipelinesSinkFormat: Hashable, Sendable, JSON.Coded {
        indirect case cloudflarePipelinesSinkJsonFormat(Cloudflare.CloudflarePipelinesSinkJsonFormat)
        indirect case cloudflarePipelinesSinkParquetFormat(Cloudflare.CloudflarePipelinesSinkParquetFormat)
        case other(JSON)
    }
}

extension Cloudflare.CloudflarePipelinesSinkFormat {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("json") { return .cloudflarePipelinesSinkJsonFormat(try Cloudflare.CloudflarePipelinesSinkJsonFormat.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("parquet") { return .cloudflarePipelinesSinkParquetFormat(try Cloudflare.CloudflarePipelinesSinkParquetFormat.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .cloudflarePipelinesSinkJsonFormat(let value): try Cloudflare.CloudflarePipelinesSinkJsonFormat.coder.json(value)
                case .cloudflarePipelinesSinkParquetFormat(let value): try Cloudflare.CloudflarePipelinesSinkParquetFormat.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudflarePipelinesConnectionSchema: Hashable, Sendable, JSON.Coded {
        public var fields: [Cloudflare.CloudflarePipelinesSourceField]?
        public var inferred: Bool?

        public init(fields: [Cloudflare.CloudflarePipelinesSourceField]? = nil, inferred: Bool? = nil) {
            self.fields = fields
            self.inferred = inferred
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudflarePipelinesR2Table: Hashable, Sendable, JSON.Coded {
        public var accountId: String
        public var bucket: String
        public var credentials: Cloudflare.CloudflarePipelinesR2Table.Credentials
        public var fileNaming: Cloudflare.FileNaming?
        public var jurisdiction: String?
        public var partitioning: Cloudflare.Partitioning?
        public var path: String?
        public var rollingPolicy: Cloudflare.CloudflarePipelinesSinkRollingPolicy?

        public init(
            accountId: String,
            bucket: String,
            credentials: Cloudflare.CloudflarePipelinesR2Table.Credentials,
            fileNaming: Cloudflare.FileNaming? = nil,
            jurisdiction: String? = nil,
            partitioning: Cloudflare.Partitioning? = nil,
            path: String? = nil,
            rollingPolicy: Cloudflare.CloudflarePipelinesSinkRollingPolicy? = nil
        ) {
            self.accountId = accountId
            self.bucket = bucket
            self.credentials = credentials
            self.fileNaming = fileNaming
            self.jurisdiction = jurisdiction
            self.partitioning = partitioning
            self.path = path
            self.rollingPolicy = rollingPolicy
        }
    }
}

extension Cloudflare.CloudflarePipelinesR2Table.Credentials: Swift.CustomReflectable {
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

extension Cloudflare.CloudflarePipelinesR2Table {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Credentials: Hashable, Sendable, JSON.Coded {
        public var accessKeyId: String
        public var secretAccessKey: String

        public init(accessKeyId: String, secretAccessKey: String) {
            self.accessKeyId = accessKeyId
            self.secretAccessKey = secretAccessKey
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudflarePipelinesR2DataCatalogTable: Hashable, Sendable, JSON.Coded {
        public var accountId: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var bucket: String
        public var tableName: String
        public var token: String
        public var namespace: String?
        public var rollingPolicy: Cloudflare.CloudflarePipelinesSinkRollingPolicy?

        public init(
            accountId: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            bucket: String,
            tableName: String,
            token: String,
            namespace: String? = nil,
            rollingPolicy: Cloudflare.CloudflarePipelinesSinkRollingPolicy? = nil
        ) {
            self.accountId = accountId
            self.bucket = bucket
            self.tableName = tableName
            self.token = token
            self.namespace = namespace
            self.rollingPolicy = rollingPolicy
        }
    }
}

extension Cloudflare.CloudflarePipelinesR2DataCatalogTable: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "accountId": accountId as Any,
                "bucket": bucket as Any,
                "tableName": tableName as Any,
                "token": "hidden",
                "namespace": namespace as Any,
                "rollingPolicy": rollingPolicy as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudflarePipelinesR2TableUpdate: Hashable, Sendable, JSON.Coded {
        public var credentials: Cloudflare.CloudflarePipelinesR2TableUpdate.Credentials?
        public var rollingPolicy: Cloudflare.CloudflarePipelinesSinkRollingPolicy?

        public init(credentials: Cloudflare.CloudflarePipelinesR2TableUpdate.Credentials? = nil, rollingPolicy: Cloudflare.CloudflarePipelinesSinkRollingPolicy? = nil) {
            self.credentials = credentials
            self.rollingPolicy = rollingPolicy
        }
    }
}

extension Cloudflare.CloudflarePipelinesR2TableUpdate.Credentials: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "accessKeyId": accessKeyId as Any,
                "secretAccessKey": secretAccessKey.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare.CloudflarePipelinesR2TableUpdate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Credentials: Hashable, Sendable, JSON.Coded {
        public var accessKeyId: String?
        public var secretAccessKey: String?

        public init(accessKeyId: String? = nil, secretAccessKey: String? = nil) {
            self.accessKeyId = accessKeyId
            self.secretAccessKey = secretAccessKey
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudflarePipelinesBasinCatalogTableUpdate: Hashable, Sendable, JSON.Coded {
        public var rollingPolicy: Cloudflare.CloudflarePipelinesSinkRollingPolicy?
        public var token: String?

        public init(rollingPolicy: Cloudflare.CloudflarePipelinesSinkRollingPolicy? = nil, token: String? = nil) {
            self.rollingPolicy = rollingPolicy
            self.token = token
        }
    }
}

extension Cloudflare.CloudflarePipelinesBasinCatalogTableUpdate: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "rollingPolicy": rollingPolicy as Any,
                "token": token.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudflarePipelinesPipelineGraph: Hashable, Sendable, JSON.Coded {
        public var edges: [Cloudflare.CloudflarePipelinesPipelineEdge]
        public var nodes: [Cloudflare.CloudflarePipelinesPipelineNode]

        public init(edges: [Cloudflare.CloudflarePipelinesPipelineEdge], nodes: [Cloudflare.CloudflarePipelinesPipelineNode]) {
            self.edges = edges
            self.nodes = nodes
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudflarePipelinesWorkersPipelinesHttpSource: Hashable, Sendable, JSON.Coded {
        public let format: Cloudflare.CloudflarePipelinesWorkersPipelinesHttpSource.Format
        public var type: String
        public var authentication: Bool?
        public var cors: Cloudflare.Cors?

        public init(type: String, authentication: Bool? = nil, cors: Cloudflare.Cors? = nil) {
            self.type = type
            self.authentication = authentication
            self.cors = cors
            self.format = .json
        }

        private init(format: Cloudflare.CloudflarePipelinesWorkersPipelinesHttpSource.Format, type: String, authentication: Bool?, cors: Cloudflare.Cors?) {
            self.format = format
            self.type = type
            self.authentication = authentication
            self.cors = cors
        }
    }
}

extension Cloudflare.CloudflarePipelinesWorkersPipelinesHttpSource.Format {
    public var description: String { rawValue }
}

extension Cloudflare.CloudflarePipelinesWorkersPipelinesHttpSource {
    public enum Format: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case json
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data6: Hashable, Sendable, JSON.Coded {
        public var livestream: Cloudflare.RealtimekitLivestream
        public var sessions: [Cloudflare.RealtimekitLivestreamSession]

        public init(livestream: Cloudflare.RealtimekitLivestream, sessions: [Cloudflare.RealtimekitLivestreamSession]) {
            self.livestream = livestream
            self.sessions = sessions
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillSubsCancelReasonResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.BillSubsCancelReason
        public let success: Cloudflare.BillSubsCancelReasonResponseSingle.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.BillSubsCancelReason) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.BillSubsCancelReason, success: Cloudflare.BillSubsCancelReasonResponseSingle.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.BillSubsCancelReasonResponseSingle.Success {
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

extension Cloudflare.BillSubsCancelReasonResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DestinationGetReply: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors5]
        public var messages: [Cloudflare.Messages4]
        public var result: Cloudflare.Result44
        public let success: Cloudflare.DestinationGetReply.Success

        public init(errors: [Cloudflare.Errors5], messages: [Cloudflare.Messages4], result: Cloudflare.Result44) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Errors5], messages: [Cloudflare.Messages4], result: Cloudflare.Result44, success: Cloudflare.DestinationGetReply.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.DestinationGetReply.Success {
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

extension Cloudflare.DestinationGetReply {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillSubsClientSecretResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.BillSubsClientSecretResponseSingle.Result
        public let success: Cloudflare.BillSubsClientSecretResponseSingle.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.BillSubsClientSecretResponseSingle.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.BillSubsClientSecretResponseSingle.Result,
            success: Cloudflare.BillSubsClientSecretResponseSingle.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.BillSubsClientSecretResponseSingle.Success {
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

extension Cloudflare.BillSubsClientSecretResponseSingle {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var clientSecret: String?

        public init(clientSecret: String? = nil) {
            self.clientSecret = clientSecret
        }
    }
}

extension Cloudflare.BillSubsClientSecretResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillSubsAddressValidationResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.BillSubsAddressValidationResponseSingle.Result
        public let success: Cloudflare.BillSubsAddressValidationResponseSingle.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.BillSubsAddressValidationResponseSingle.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.BillSubsAddressValidationResponseSingle.Result,
            success: Cloudflare.BillSubsAddressValidationResponseSingle.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.BillSubsAddressValidationResponseSingle.Success {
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

extension Cloudflare.BillSubsAddressValidationResponseSingle {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var validatedAddresses: [Cloudflare.BillSubsValidatedAddress]?

        public init(validatedAddresses: [Cloudflare.BillSubsValidatedAddress]? = nil) {
            self.validatedAddresses = validatedAddresses
        }
    }
}

extension Cloudflare.BillSubsAddressValidationResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillSubsRatePlanSimpleResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.BillSubsRatePlanSimpleResponse.Result
        public let success: Cloudflare.BillSubsRatePlanSimpleResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.BillSubsRatePlanSimpleResponse.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.BillSubsRatePlanSimpleResponse.Result,
            success: Cloudflare.BillSubsRatePlanSimpleResponse.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.BillSubsRatePlanSimpleResponse.Success {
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

extension Cloudflare.BillSubsRatePlanSimpleResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var components: [JSON]?
        public var currency: String?
        public var id: String?
        public var publicName: String?

        public init(components: [JSON]? = nil, currency: String? = nil, id: String? = nil, publicName: String? = nil) {
            self.components = components
            self.currency = currency
            self.id = id
            self.publicName = publicName
        }
    }
}

extension Cloudflare.BillSubsRatePlanSimpleResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct AsnsDetails: Hashable, Sendable, JSON.Coded {
        public var asn: String
        public var location: Cloudflare.Location?
        public var name: String?

        public init(asn: String, location: Cloudflare.Location? = nil, name: String? = nil) {
            self.asn = asn
            self.location = location
            self.name = name
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConfidenceInfo: Hashable, Sendable, JSON.Coded {
        public var annotations: [Cloudflare.Annotations]
        public var level: Int64

        public init(annotations: [Cloudflare.Annotations], level: Int64) {
            self.annotations = annotations
            self.level = level
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConfidenceInfo2: Hashable, Sendable, JSON.Coded {
        public var annotations: [Cloudflare.Annotations]
        public var level: Int64

        public init(annotations: [Cloudflare.Annotations], level: Int64) {
            self.annotations = annotations
            self.level = level
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudflareK2K2ConsumeResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CloudflareK2K2ConsumeResponse.Errors]
        public var messages: [Cloudflare.CloudflareK2K2ConsumeResponse.Messages]
        public var result: Cloudflare.CloudflareK2K2ConsumeResponse.Result
        public var success: Bool

        public init(
            errors: [Cloudflare.CloudflareK2K2ConsumeResponse.Errors],
            messages: [Cloudflare.CloudflareK2K2ConsumeResponse.Messages],
            result: Cloudflare.CloudflareK2K2ConsumeResponse.Result,
            success: Bool
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.CloudflareK2K2ConsumeResponse {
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

extension Cloudflare.CloudflareK2K2ConsumeResponse {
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

extension Cloudflare.CloudflareK2K2ConsumeResponse {
    @Coded(keys: .snake)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var records: [Cloudflare.CloudflareK2K2ConsumedRecord]
        public var batchId: String?
        public var leasedUntilMs: Int64?

        public init(records: [Cloudflare.CloudflareK2K2ConsumedRecord], batchId: String? = nil, leasedUntilMs: Int64? = nil) {
            self.records = records
            self.batchId = batchId
            self.leasedUntilMs = leasedUntilMs
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillSubsUserSubscriptionResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: JSON
        public let success: Cloudflare.BillSubsUserSubscriptionResponseSingle.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: JSON) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: JSON, success: Cloudflare.BillSubsUserSubscriptionResponseSingle.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.BillSubsUserSubscriptionResponseSingle.Success {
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

extension Cloudflare.BillSubsUserSubscriptionResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArgoAnalyticsResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: JSON
        public let success: Cloudflare.ArgoAnalyticsResponseSingle.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: JSON) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: JSON, success: Cloudflare.ArgoAnalyticsResponseSingle.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.ArgoAnalyticsResponseSingle.Success {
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

extension Cloudflare.ArgoAnalyticsResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiShieldDiscoveryOperation: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var origin: [Cloudflare.ApiShieldDiscoveryOperation.Origin]
        public var state: Cloudflare.ApiShieldDiscoveryOperation.State
        public var endpoint: Coder::Coder.Text<IETF.RFC.`6570`.Template>
        public var host: Coder::Coder.Text<Domain::Domain>
        public var method: Cloudflare.ApiShieldDiscoveryOperation.Method
        public var features: Cloudflare.ApiShieldTrafficStats?

        public init(
            id: String,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            origin: [Cloudflare.ApiShieldDiscoveryOperation.Origin],
            state: Cloudflare.ApiShieldDiscoveryOperation.State,
            endpoint: Coder::Coder.Text<IETF.RFC.`6570`.Template>,
            host: Coder::Coder.Text<Domain::Domain>,
            method: Cloudflare.ApiShieldDiscoveryOperation.Method,
            features: Cloudflare.ApiShieldTrafficStats? = nil
        ) {
            self.id = id
            self.lastUpdated = lastUpdated
            self.origin = origin
            self.state = state
            self.endpoint = endpoint
            self.host = host
            self.method = method
            self.features = features
        }
    }
}

extension Cloudflare.ApiShieldDiscoveryOperation.Origin {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ML": .ml
            case "SessionIdentifier": .sessionIdentifier
            case "LabelDiscovery": .labelDiscovery
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ml: "ML"
        case .sessionIdentifier: "SessionIdentifier"
        case .labelDiscovery: "LabelDiscovery"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ApiShieldDiscoveryOperation.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "review": .review
            case "saved": .saved
            case "ignored": .ignored
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .review: "review"
        case .saved: "saved"
        case .ignored: "ignored"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ApiShieldDiscoveryOperation.Method {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GET": .get
            case "POST": .post
            case "HEAD": .head
            case "OPTIONS": .options
            case "PUT": .put
            case "DELETE": .delete
            case "CONNECT": .connect
            case "PATCH": .patch
            case "TRACE": .trace
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .get: "GET"
        case .post: "POST"
        case .head: "HEAD"
        case .options: "OPTIONS"
        case .put: "PUT"
        case .delete: "DELETE"
        case .connect: "CONNECT"
        case .patch: "PATCH"
        case .trace: "TRACE"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ApiShieldDiscoveryOperation {
    public enum Origin: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ml
        case sessionIdentifier
        case labelDiscovery
        case other(String)
    }
}

extension Cloudflare.ApiShieldDiscoveryOperation {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case review
        case saved
        case ignored
        case other(String)
    }
}

extension Cloudflare.ApiShieldDiscoveryOperation {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case head
        case options
        case put
        case delete
        case connect
        case patch
        case trace
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiShieldOperationWithLabelsOnly: Hashable, Sendable, JSON.Coded {
        public var endpoint: Coder::Coder.Text<IETF.RFC.`6570`.Template>
        public var host: Coder::Coder.Text<Domain::Domain>
        public var method: Cloudflare.ApiShieldOperationWithLabelsOnly.Method
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var operationId: String
        public var labels: [Cloudflare.ApiShieldLabel]?

        public init(
            endpoint: Coder::Coder.Text<IETF.RFC.`6570`.Template>,
            host: Coder::Coder.Text<Domain::Domain>,
            method: Cloudflare.ApiShieldOperationWithLabelsOnly.Method,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            operationId: String,
            labels: [Cloudflare.ApiShieldLabel]? = nil
        ) {
            self.endpoint = endpoint
            self.host = host
            self.method = method
            self.lastUpdated = lastUpdated
            self.operationId = operationId
            self.labels = labels
        }
    }
}

extension Cloudflare.ApiShieldOperationWithLabelsOnly.Method {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GET": .get
            case "POST": .post
            case "HEAD": .head
            case "OPTIONS": .options
            case "PUT": .put
            case "DELETE": .delete
            case "CONNECT": .connect
            case "PATCH": .patch
            case "TRACE": .trace
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .get: "GET"
        case .post: "POST"
        case .head: "HEAD"
        case .options: "OPTIONS"
        case .put: "PUT"
        case .delete: "DELETE"
        case .connect: "CONNECT"
        case .patch: "PATCH"
        case .trace: "TRACE"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ApiShieldOperationWithLabelsOnly {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case head
        case options
        case put
        case delete
        case connect
        case patch
        case trace
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArgoConfigApiResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.ArgoConfigResultObject
        public let success: Cloudflare.ArgoConfigApiResponseSingle.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.ArgoConfigResultObject) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.ArgoConfigResultObject, success: Cloudflare.ArgoConfigApiResponseSingle.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.ArgoConfigApiResponseSingle.Success {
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

extension Cloudflare.ArgoConfigApiResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BotManagementFeedbackReport: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var expression: String
        public var firstRequestSeenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var lastRequestSeenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var requests: Int64
        public var requestsByAttribute: [String: [Cloudflare.BotManagementMetricRequests]]
        public var requestsByScore: [String: Int64]
        public var requestsByScoreSrc: [String: Int64]
        public var type: Cloudflare.BotManagementFeedbackReport.TypeValue
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var subtype: String?

        public init(
            description: String,
            expression: String,
            firstRequestSeenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            lastRequestSeenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            requests: Int64,
            requestsByAttribute: [String: [Cloudflare.BotManagementMetricRequests]],
            requestsByScore: [String: Int64],
            requestsByScoreSrc: [String: Int64],
            type: Cloudflare.BotManagementFeedbackReport.TypeValue,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            subtype: String? = nil
        ) {
            self.description = description
            self.expression = expression
            self.firstRequestSeenAt = firstRequestSeenAt
            self.lastRequestSeenAt = lastRequestSeenAt
            self.requests = requests
            self.requestsByAttribute = requestsByAttribute
            self.requestsByScore = requestsByScore
            self.requestsByScoreSrc = requestsByScoreSrc
            self.type = type
            self.createdAt = createdAt
            self.subtype = subtype
        }
    }
}

extension Cloudflare.BotManagementFeedbackReport.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "false_positive": .falsePositive
            case "false_negative": .falseNegative
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .falsePositive: "false_positive"
        case .falseNegative: "false_negative"
        case .other(let value): value
        }
    }
}

extension Cloudflare.BotManagementFeedbackReport {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case falsePositive
        case falseNegative
        case other(String)
    }
}
