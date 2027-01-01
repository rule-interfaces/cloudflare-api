public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VectorizeIndexQueryResponse: Hashable, Sendable, JSON.Coded {
        public var count: Int64?
        public var matches: [Cloudflare.VectorizeIndexQueryResponse.Matches]?

        public init(count: Int64? = nil, matches: [Cloudflare.VectorizeIndexQueryResponse.Matches]? = nil) {
            self.count = count
            self.matches = matches
        }
    }
}

extension Cloudflare.VectorizeIndexQueryResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Matches: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var metadata: JSON?
        public var score: Double?
        public var values: [Double]?

        public init(id: String? = nil, metadata: JSON? = nil, score: Double? = nil, values: [Double]? = nil) {
            self.id = id
            self.metadata = metadata
            self.score = score
            self.values = values
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VectorizeIndexUpsertResponse: Hashable, Sendable, JSON.Coded {
        public var count: Int64?
        public var ids: [String]?

        public init(count: Int64? = nil, ids: [String]? = nil) {
            self.count = count
            self.ids = ids
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VectorizeIndexInfoResponse: Hashable, Sendable, JSON.Coded {
        public var dimensions: Int64?
        @Named("processedUpToDatetime")
        public var processedUpToDatetime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("processedUpToMutation")
        public var processedUpToMutation: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("vectorCount")
        public var vectorCount: Int64?

        public init(
            dimensions: Int64? = nil,
            processedUpToDatetime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            processedUpToMutation: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            vectorCount: Int64? = nil
        ) {
            self.dimensions = dimensions
            self.processedUpToDatetime = processedUpToDatetime
            self.processedUpToMutation = processedUpToMutation
            self.vectorCount = vectorCount
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VectorizeCreateMetadataIndexResponse: Hashable, Sendable, JSON.Coded {
        @Named("mutationId")
        public var mutationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(mutationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.mutationId = mutationId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VectorizeDeleteMetadataIndexResponse: Hashable, Sendable, JSON.Coded {
        @Named("mutationId")
        public var mutationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(mutationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.mutationId = mutationId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VectorizeListMetadataIndexResponse: Hashable, Sendable, JSON.Coded {
        @Named("metadataIndexes")
        public var metadataIndexes: [Cloudflare.VectorizeListMetadataIndexResponse.MetadataIndexes]?

        public init(metadataIndexes: [Cloudflare.VectorizeListMetadataIndexResponse.MetadataIndexes]? = nil) {
            self.metadataIndexes = metadataIndexes
        }
    }
}

extension Cloudflare.VectorizeListMetadataIndexResponse.MetadataIndexes.IndexType {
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

extension Cloudflare.VectorizeListMetadataIndexResponse.MetadataIndexes {
    public enum IndexType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case string
        case number
        case boolean
        case other(String)
    }
}

extension Cloudflare.VectorizeListMetadataIndexResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetadataIndexes: Hashable, Sendable, JSON.Coded {
        @Named("indexType")
        public var indexType: Cloudflare.VectorizeListMetadataIndexResponse.MetadataIndexes.IndexType?
        @Named("propertyName")
        public var propertyName: String?

        public init(indexType: Cloudflare.VectorizeListMetadataIndexResponse.MetadataIndexes.IndexType? = nil, propertyName: String? = nil) {
            self.indexType = indexType
            self.propertyName = propertyName
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VectorizeIndexDeleteVectorsByIdV2Response: Hashable, Sendable, JSON.Coded {
        @Named("mutationId")
        public var mutationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(mutationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.mutationId = mutationId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VectorizeIndexInsertV2Response: Hashable, Sendable, JSON.Coded {
        @Named("mutationId")
        public var mutationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(mutationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.mutationId = mutationId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VectorizeIndexQueryV2Response: Hashable, Sendable, JSON.Coded {
        public var count: Int64?
        public var matches: [Cloudflare.VectorizeIndexQueryV2Response.Matches]?

        public init(count: Int64? = nil, matches: [Cloudflare.VectorizeIndexQueryV2Response.Matches]? = nil) {
            self.count = count
            self.matches = matches
        }
    }
}

extension Cloudflare.VectorizeIndexQueryV2Response {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Matches: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var metadata: JSON?
        public var namespace: String?
        public var score: Double?
        public var values: [Double]?

        public init(id: String? = nil, metadata: JSON? = nil, namespace: String? = nil, score: Double? = nil, values: [Double]? = nil) {
            self.id = id
            self.metadata = metadata
            self.namespace = namespace
            self.score = score
            self.values = values
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VectorizeIndexUpsertV2Response: Hashable, Sendable, JSON.Coded {
        @Named("mutationId")
        public var mutationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(mutationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.mutationId = mutationId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VulnScannerCredential: Hashable, Sendable, JSON.Coded {
        public var credentialSetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var location: Cloudflare.VulnScannerCredential.Location
        public var locationName: String
        public var name: String

        public init(
            credentialSetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            location: Cloudflare.VulnScannerCredential.Location,
            locationName: String,
            name: String
        ) {
            self.credentialSetId = credentialSetId
            self.id = id
            self.location = location
            self.locationName = locationName
            self.name = name
        }
    }
}

extension Cloudflare.VulnScannerCredential.Location {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "header": .header
            case "cookie": .cookie
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .header: "header"
        case .cookie: "cookie"
        case .other(let value): value
        }
    }
}

extension Cloudflare.VulnScannerCredential {
    public enum Location: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case header
        case cookie
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VulnScannerCredentialSet: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, name: String) {
            self.id = id
            self.name = name
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VulnScannerDeleteScanResponse: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VulnScannerZoneTarget: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.VulnScannerZoneTarget.TypeValue
        public var zoneTag: String

        public init(zoneTag: String) {
            self.zoneTag = zoneTag
            self.type = .zone
        }

        private init(type: Cloudflare.VulnScannerZoneTarget.TypeValue, zoneTag: String) {
            self.type = type
            self.zoneTag = zoneTag
        }
    }
}

extension Cloudflare.VulnScannerZoneTarget.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.VulnScannerZoneTarget {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case zone
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TunnelMeshAwsConfig: Hashable, Sendable, JSON.Coded {
        public var fnrId: String

        public init(fnrId: String) {
            self.fnrId = fnrId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersAccountSettings: Hashable, Sendable, JSON.Coded {
        public var defaultUsageModel: String?
        public var greenCompute: Bool?

        public init(defaultUsageModel: String? = nil, greenCompute: Bool? = nil) {
            self.defaultUsageModel = defaultUsageModel
            self.greenCompute = greenCompute
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersBindingKindSecretText: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var text: String
        public let type: Cloudflare.WorkersBindingKindSecretText.TypeValue

        public init(name: String, text: String) {
            self.name = name
            self.text = text
            self.type = .secretText
        }

        private init(name: String, text: String, type: Cloudflare.WorkersBindingKindSecretText.TypeValue) {
            self.name = name
            self.text = text
            self.type = type
        }
    }
}

extension Cloudflare.WorkersBindingKindSecretText.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersBindingKindSecretText {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case secretText = "secret_text"
    }
}

extension Cloudflare.WorkersBindingKindSecretText: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "name": name as Any,
                "text": "hidden",
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersBindingKindSecretKey: Hashable, Sendable, JSON.Coded {
        public var algorithm: JSON
        public var format: Cloudflare.WorkersBindingKindSecretKey.Format
        public var name: String
        public let type: Cloudflare.WorkersBindingKindSecretKey.TypeValue
        public var usages: [Cloudflare.WorkersBindingKindSecretKey.Usages]
        public var keyBase64: String?
        public var keyJwk: JSON?

        public init(
            algorithm: JSON,
            format: Cloudflare.WorkersBindingKindSecretKey.Format,
            name: String,
            usages: [Cloudflare.WorkersBindingKindSecretKey.Usages],
            keyBase64: String? = nil,
            keyJwk: JSON? = nil
        ) {
            self.algorithm = algorithm
            self.format = format
            self.name = name
            self.usages = usages
            self.keyBase64 = keyBase64
            self.keyJwk = keyJwk
            self.type = .secretKey
        }

        private init(
            algorithm: JSON,
            format: Cloudflare.WorkersBindingKindSecretKey.Format,
            name: String,
            type: Cloudflare.WorkersBindingKindSecretKey.TypeValue,
            usages: [Cloudflare.WorkersBindingKindSecretKey.Usages],
            keyBase64: String?,
            keyJwk: JSON?
        ) {
            self.algorithm = algorithm
            self.format = format
            self.name = name
            self.type = type
            self.usages = usages
            self.keyBase64 = keyBase64
            self.keyJwk = keyJwk
        }
    }
}

extension Cloudflare.WorkersBindingKindSecretKey.Format {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "raw": .raw
            case "pkcs8": .pkcs8
            case "spki": .spki
            case "jwk": .jwk
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .raw: "raw"
        case .pkcs8: "pkcs8"
        case .spki: "spki"
        case .jwk: "jwk"
        case .other(let value): value
        }
    }
}

extension Cloudflare.WorkersBindingKindSecretKey.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersBindingKindSecretKey.Usages {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "encrypt": .encrypt
            case "decrypt": .decrypt
            case "sign": .sign
            case "verify": .verify
            case "deriveKey": .deriveKey
            case "deriveBits": .deriveBits
            case "wrapKey": .wrapKey
            case "unwrapKey": .unwrapKey
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .encrypt: "encrypt"
        case .decrypt: "decrypt"
        case .sign: "sign"
        case .verify: "verify"
        case .deriveKey: "deriveKey"
        case .deriveBits: "deriveBits"
        case .wrapKey: "wrapKey"
        case .unwrapKey: "unwrapKey"
        case .other(let value): value
        }
    }
}

extension Cloudflare.WorkersBindingKindSecretKey {
    public enum Format: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case raw
        case pkcs8
        case spki
        case jwk
        case other(String)
    }
}

extension Cloudflare.WorkersBindingKindSecretKey {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case secretKey = "secret_key"
    }
}

extension Cloudflare.WorkersBindingKindSecretKey {
    public enum Usages: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case encrypt
        case decrypt
        case sign
        case verify
        case deriveKey
        case deriveBits
        case wrapKey
        case unwrapKey
        case other(String)
    }
}

extension Cloudflare.WorkersBindingKindSecretKey: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "algorithm": algorithm as Any,
                "format": format as Any,
                "name": name as Any,
                "usages": usages as Any,
                "keyBase64": keyBase64.map { _ in "hidden" } as Any,
                "keyJwk": keyJwk.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersNamespaceScriptDeleteBulkResponse: Hashable, Sendable, JSON.Coded {
        public var deleted: [Cloudflare.WorkersNamespaceScriptDeleteBulkResponse.Deleted]?
        public var deletedCount: Int64?
        public var hasMore: Bool?

        public init(deleted: [Cloudflare.WorkersNamespaceScriptDeleteBulkResponse.Deleted]? = nil, deletedCount: Int64? = nil, hasMore: Bool? = nil) {
            self.deleted = deleted
            self.deletedCount = deletedCount
            self.hasMore = hasMore
        }
    }
}

extension Cloudflare.WorkersNamespaceScriptDeleteBulkResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Deleted: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersManifestValue: Hashable, Sendable, JSON.Coded {
        public var hash: String
        public var size: Int64

        public init(hash: String, size: Int64) {
            self.hash = hash
            self.size = size
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersDomain: Hashable, Sendable, JSON.Coded {
        public var certId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var enabled: Bool
        public var environment: String
        public var hostname: String
        public var id: String
        public var previewsEnabled: Bool
        public var service: String
        public var zoneId: String
        public var zoneName: String

        public init(
            certId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            enabled: Bool,
            environment: String,
            hostname: String,
            id: String,
            previewsEnabled: Bool,
            service: String,
            zoneId: String,
            zoneName: String
        ) {
            self.certId = certId
            self.enabled = enabled
            self.environment = environment
            self.hostname = hostname
            self.id = id
            self.previewsEnabled = previewsEnabled
            self.service = service
            self.zoneId = zoneId
            self.zoneName = zoneName
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersObject: Hashable, Sendable, JSON.Coded {
        @Named("hasStoredData")
        public var hasStoredData: Bool?
        public var id: String?

        public init(hasStoredData: Bool? = nil, id: String? = nil) {
            self.hasStoredData = hasStoredData
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersNamespace: Hashable, Sendable, JSON.Coded {
        public var `class`: String?
        public var id: String?
        public var name: String?
        public var script: String?
        public var useSqlite: Bool?

        public init(class: String? = nil, id: String? = nil, name: String? = nil, script: String? = nil, useSqlite: Bool? = nil) {
            self.`class` = `class`
            self.id = id
            self.name = name
            self.script = script
            self.useSqlite = useSqlite
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersObservabilityIssueOccurrence: Hashable, Sendable, JSON.Coded {
        public var error: Cloudflare.WorkersObservabilityIssueOccurrence.Error
        public var id: String
        public var invocation: Cloudflare.WorkersObservabilityIssueOccurrence.Invocation
        public var timestamp: Double
        public var trail: [Cloudflare.WorkersObservabilityIssueOccurrence.Trail]
        public var worker: Cloudflare.WorkersObservabilityIssueOccurrence.Worker
        public var context: Cloudflare.WorkersObservabilityIssueOccurrence.Context?
        public var request: Cloudflare.WorkersObservabilityIssueOccurrence.Request?

        @inline(never)
        public init(
            error: Cloudflare.WorkersObservabilityIssueOccurrence.Error,
            id: String,
            invocation: Cloudflare.WorkersObservabilityIssueOccurrence.Invocation,
            timestamp: Double,
            trail: [Cloudflare.WorkersObservabilityIssueOccurrence.Trail],
            worker: Cloudflare.WorkersObservabilityIssueOccurrence.Worker,
            context: Cloudflare.WorkersObservabilityIssueOccurrence.Context? = nil,
            request: Cloudflare.WorkersObservabilityIssueOccurrence.Request? = nil
        ) {
            self.error = error
            self.id = id
            self.invocation = invocation
            self.timestamp = timestamp
            self.trail = trail
            self.worker = worker
            self.context = context
            self.request = request
        }
    }
}

extension Cloudflare.WorkersObservabilityIssueOccurrence.Error.Mechanism {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "structured-log": .structuredLog
            case "error-log": .errorLog
            case "stack-log": .stackLog
            case "http-status": .httpStatus
            case "exception": .exception
            case "outcome": .outcome
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .structuredLog: "structured-log"
        case .errorLog: "error-log"
        case .stackLog: "stack-log"
        case .httpStatus: "http-status"
        case .exception: "exception"
        case .outcome: "outcome"
        case .other(let value): value
        }
    }
}

extension Cloudflare.WorkersObservabilityIssueOccurrence.Error {
    public enum Mechanism: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case structuredLog
        case errorLog
        case stackLog
        case httpStatus
        case exception
        case outcome
        case other(String)
    }
}

extension Cloudflare.WorkersObservabilityIssueOccurrence.Trail.Log.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersObservabilityIssueOccurrence.Trail.Log {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case log
    }
}

extension Cloudflare.WorkersObservabilityIssueOccurrence.Trail.Span.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersObservabilityIssueOccurrence.Trail.Span {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case span
    }
}

extension Cloudflare.WorkersObservabilityIssueOccurrence.Trail {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("span") { return .span(try Cloudflare.WorkersObservabilityIssueOccurrence.Trail.Span.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("log") { return .log(try Cloudflare.WorkersObservabilityIssueOccurrence.Trail.Log.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .log(let value): try Cloudflare.WorkersObservabilityIssueOccurrence.Trail.Log.coder.json(value)
                case .span(let value): try Cloudflare.WorkersObservabilityIssueOccurrence.Trail.Span.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.WorkersObservabilityIssueOccurrence.Trail {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Log: Hashable, Sendable, JSON.Coded {
        public var level: String
        public var message: String
        public var timestamp: Double
        public let type: Cloudflare.WorkersObservabilityIssueOccurrence.Trail.Log.TypeValue

        public init(level: String, message: String, timestamp: Double) {
            self.level = level
            self.message = message
            self.timestamp = timestamp
            self.type = .log
        }

        private init(level: String, message: String, timestamp: Double, type: Cloudflare.WorkersObservabilityIssueOccurrence.Trail.Log.TypeValue) {
            self.level = level
            self.message = message
            self.timestamp = timestamp
            self.type = type
        }
    }
}

extension Cloudflare.WorkersObservabilityIssueOccurrence.Trail {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Span: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var ongoing: Bool
        @Named("spanId")
        public var spanId: String
        public var timestamp: Double
        public let type: Cloudflare.WorkersObservabilityIssueOccurrence.Trail.Span.TypeValue
        @Named("parentSpanId")
        public var parentSpanId: String?

        public init(name: String, ongoing: Bool, spanId: String, timestamp: Double, parentSpanId: String? = nil) {
            self.name = name
            self.ongoing = ongoing
            self.spanId = spanId
            self.timestamp = timestamp
            self.parentSpanId = parentSpanId
            self.type = .span
        }

        private init(name: String, ongoing: Bool, spanId: String, timestamp: Double, type: Cloudflare.WorkersObservabilityIssueOccurrence.Trail.Span.TypeValue, parentSpanId: String?) {
            self.name = name
            self.ongoing = ongoing
            self.spanId = spanId
            self.timestamp = timestamp
            self.type = type
            self.parentSpanId = parentSpanId
        }
    }
}

extension Cloudflare.WorkersObservabilityIssueOccurrence.Worker {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScriptVersion: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var tag: String?

        public init(id: String, tag: String? = nil) {
            self.id = id
            self.tag = tag
        }
    }
}

extension Cloudflare.WorkersObservabilityIssueOccurrence {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Context: Hashable, Sendable, JSON.Coded {
        public var account: String?
        public var session: String?
        public var user: String?

        public init(account: String? = nil, session: String? = nil, user: String? = nil) {
            self.account = account
            self.session = session
            self.user = user
        }
    }
}

extension Cloudflare.WorkersObservabilityIssueOccurrence {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Error: Hashable, Sendable, JSON.Coded {
        public var handled: Bool
        public var mechanism: Cloudflare.WorkersObservabilityIssueOccurrence.Error.Mechanism
        public var message: String
        public var name: String
        public var signature: String
        public var stack: String?

        public init(handled: Bool, mechanism: Cloudflare.WorkersObservabilityIssueOccurrence.Error.Mechanism, message: String, name: String, signature: String, stack: String? = nil) {
            self.handled = handled
            self.mechanism = mechanism
            self.message = message
            self.name = name
            self.signature = signature
            self.stack = stack
        }
    }
}

extension Cloudflare.WorkersObservabilityIssueOccurrence {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Invocation: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("traceId")
        public var traceId: String
        public var type: String
        @Named("batchSize")
        public var batchSize: Double?
        public var cron: String?
        @Named("jsrpcMethod")
        public var jsrpcMethod: String?
        @Named("mailFrom")
        public var mailFrom: String?
        public var method: String?
        public var path: String?
        public var queue: String?
        @Named("rawSize")
        public var rawSize: Double?
        @Named("rayId")
        public var rayId: String?
        @Named("rcptTo")
        public var rcptTo: String?
        @Named("scheduledTime")
        public var scheduledTime: Double?
        @Named("spanId")
        public var spanId: String?
        @Named("statusCode")
        public var statusCode: Int64?
        public var url: String?
        @Named("websocketCloseCode")
        public var websocketCloseCode: Double?
        @Named("websocketEvent")
        public var websocketEvent: String?

        public init(
            id: String,
            traceId: String,
            type: String,
            batchSize: Double? = nil,
            cron: String? = nil,
            jsrpcMethod: String? = nil,
            mailFrom: String? = nil,
            method: String? = nil,
            path: String? = nil,
            queue: String? = nil,
            rawSize: Double? = nil,
            rayId: String? = nil,
            rcptTo: String? = nil,
            scheduledTime: Double? = nil,
            spanId: String? = nil,
            statusCode: Int64? = nil,
            url: String? = nil,
            websocketCloseCode: Double? = nil,
            websocketEvent: String? = nil
        ) {
            self.id = id
            self.traceId = traceId
            self.type = type
            self.batchSize = batchSize
            self.cron = cron
            self.jsrpcMethod = jsrpcMethod
            self.mailFrom = mailFrom
            self.method = method
            self.path = path
            self.queue = queue
            self.rawSize = rawSize
            self.rayId = rayId
            self.rcptTo = rcptTo
            self.scheduledTime = scheduledTime
            self.spanId = spanId
            self.statusCode = statusCode
            self.url = url
            self.websocketCloseCode = websocketCloseCode
            self.websocketEvent = websocketEvent
        }
    }
}

extension Cloudflare.WorkersObservabilityIssueOccurrence {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Request: Hashable, Sendable, JSON.Coded {
        public var headers: [String: String]

        public init(headers: [String: String]) {
            self.headers = headers
        }
    }
}

extension Cloudflare.WorkersObservabilityIssueOccurrence {
    public enum Trail: Hashable, Sendable, JSON.Coded {
        indirect case log(Cloudflare.WorkersObservabilityIssueOccurrence.Trail.Log)
        indirect case span(Cloudflare.WorkersObservabilityIssueOccurrence.Trail.Span)
        case other(JSON)
    }
}

extension Cloudflare.WorkersObservabilityIssueOccurrence {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Worker: Hashable, Sendable, JSON.Coded {
        @Named("executionModel")
        public var executionModel: String
        @Named("scriptName")
        public var scriptName: String
        @Named("scriptTags")
        public var scriptTags: [String]
        @Named("dispatchNamespace")
        public var dispatchNamespace: String?
        public var entrypoint: String?
        @Named("scriptVersion")
        public var scriptVersion: Cloudflare.WorkersObservabilityIssueOccurrence.Worker.ScriptVersion?

        public init(
            executionModel: String,
            scriptName: String,
            scriptTags: [String],
            dispatchNamespace: String? = nil,
            entrypoint: String? = nil,
            scriptVersion: Cloudflare.WorkersObservabilityIssueOccurrence.Worker.ScriptVersion? = nil
        ) {
            self.executionModel = executionModel
            self.scriptName = scriptName
            self.scriptTags = scriptTags
            self.dispatchNamespace = dispatchNamespace
            self.entrypoint = entrypoint
            self.scriptVersion = scriptVersion
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Timeframe: Hashable, Sendable, JSON.Coded {
        public var from: Int64
        public var to: Int64

        public init(from: Int64, to: Int64) {
            self.from = from
            self.to = to
        }
    }
}

extension Cloudflare {
    public enum WorkersCodeUpdateStrategy: Hashable, Sendable, JSON.Coded {
        indirect case immediate(Cloudflare.WorkersCodeUpdateStrategy.Immediate)
        indirect case deferred(Cloudflare.WorkersCodeUpdateStrategy.Deferred)
        case other(JSON)
    }
}

extension Cloudflare.WorkersCodeUpdateStrategy.Immediate.Mode {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersCodeUpdateStrategy.Immediate {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case immediate
    }
}

extension Cloudflare.WorkersCodeUpdateStrategy.Deferred.Mode {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersCodeUpdateStrategy.Deferred {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deferred
    }
}

extension Cloudflare.WorkersCodeUpdateStrategy {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["mode"] == .string("immediate") { return .immediate(try Cloudflare.WorkersCodeUpdateStrategy.Immediate.coder.parse(json: json)) }
                if json.isObject && json["mode"] == .string("deferred") { return .deferred(try Cloudflare.WorkersCodeUpdateStrategy.Deferred.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .immediate(let value): try Cloudflare.WorkersCodeUpdateStrategy.Immediate.coder.json(value)
                case .deferred(let value): try Cloudflare.WorkersCodeUpdateStrategy.Deferred.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.WorkersCodeUpdateStrategy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Immediate: Hashable, Sendable, JSON.Coded {
        public let mode: Cloudflare.WorkersCodeUpdateStrategy.Immediate.Mode

        public init() {
            self.mode = .immediate
        }

        private init(mode: Cloudflare.WorkersCodeUpdateStrategy.Immediate.Mode) {
            self.mode = mode
        }
    }
}

extension Cloudflare.WorkersCodeUpdateStrategy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Deferred: Hashable, Sendable, JSON.Coded {
        public let mode: Cloudflare.WorkersCodeUpdateStrategy.Deferred.Mode
        public var maxDelay: Int64?

        public init(maxDelay: Int64? = nil) {
            self.maxDelay = maxDelay
            self.mode = .deferred
        }

        private init(mode: Cloudflare.WorkersCodeUpdateStrategy.Deferred.Mode, maxDelay: Int64?) {
            self.mode = mode
            self.maxDelay = maxDelay
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersSchedule: Hashable, Sendable, JSON.Coded {
        public var cron: String
        public var createdOn: String?
        public var modifiedOn: String?

        public init(cron: String, createdOn: String? = nil, modifiedOn: String? = nil) {
            self.cron = cron
            self.createdOn = createdOn
            self.modifiedOn = modifiedOn
        }
    }
}
