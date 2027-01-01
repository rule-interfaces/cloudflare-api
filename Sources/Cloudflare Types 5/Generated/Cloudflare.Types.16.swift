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
    public struct WorkersBindingKindFederatedCredentialOpenai: Hashable, Sendable, JSON.Coded {
        public var identityProviderId: String
        public var name: String
        public let provider: Cloudflare.WorkersBindingKindFederatedCredentialOpenai.Provider
        public var serviceAccountId: String
        public let type: Cloudflare.WorkersBindingKindFederatedCredentialOpenai.TypeValue
        public var audience: String?

        public init(identityProviderId: String, name: String, serviceAccountId: String, audience: String? = nil) {
            self.identityProviderId = identityProviderId
            self.name = name
            self.serviceAccountId = serviceAccountId
            self.audience = audience
            self.provider = .openai
            self.type = .federatedCredential
        }

        private init(
            identityProviderId: String,
            name: String,
            provider: Cloudflare.WorkersBindingKindFederatedCredentialOpenai.Provider,
            serviceAccountId: String,
            type: Cloudflare.WorkersBindingKindFederatedCredentialOpenai.TypeValue,
            audience: String?
        ) {
            self.identityProviderId = identityProviderId
            self.name = name
            self.provider = provider
            self.serviceAccountId = serviceAccountId
            self.type = type
            self.audience = audience
        }
    }
}

extension Cloudflare.WorkersBindingKindFederatedCredentialOpenai.Provider {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersBindingKindFederatedCredentialOpenai.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersBindingKindFederatedCredentialOpenai {
    public enum Provider: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case openai
    }
}

extension Cloudflare.WorkersBindingKindFederatedCredentialOpenai {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case federatedCredential = "federated_credential"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersBindingKindFederatedCredentialAzure: Hashable, Sendable, JSON.Coded {
        public var clientId: String
        public var name: String
        public let provider: Cloudflare.WorkersBindingKindFederatedCredentialAzure.Provider
        public var tenantId: String
        public let type: Cloudflare.WorkersBindingKindFederatedCredentialAzure.TypeValue
        public var audience: String?

        public init(clientId: String, name: String, tenantId: String, audience: String? = nil) {
            self.clientId = clientId
            self.name = name
            self.tenantId = tenantId
            self.audience = audience
            self.provider = .azure
            self.type = .federatedCredential
        }

        private init(
            clientId: String,
            name: String,
            provider: Cloudflare.WorkersBindingKindFederatedCredentialAzure.Provider,
            tenantId: String,
            type: Cloudflare.WorkersBindingKindFederatedCredentialAzure.TypeValue,
            audience: String?
        ) {
            self.clientId = clientId
            self.name = name
            self.provider = provider
            self.tenantId = tenantId
            self.type = type
            self.audience = audience
        }
    }
}

extension Cloudflare.WorkersBindingKindFederatedCredentialAzure.Provider {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersBindingKindFederatedCredentialAzure.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersBindingKindFederatedCredentialAzure {
    public enum Provider: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case azure
    }
}

extension Cloudflare.WorkersBindingKindFederatedCredentialAzure {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case federatedCredential = "federated_credential"
    }
}

extension Cloudflare {
    public enum WorkersQueryParam: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension Cloudflare.WorkersQueryParam {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersObservabilityDistributionResult: Hashable, Sendable, JSON.Coded {
        public var bins: [String]
        @Named("bucketBoundaries")
        public var bucketBoundaries: [Double]
        @Named("bucketMode")
        public var bucketMode: Cloudflare.WorkersObservabilityDistributionResult.BucketMode
        public var buckets: [String]
        public var matrix: [[Double]]

        public init(bins: [String], bucketBoundaries: [Double], bucketMode: Cloudflare.WorkersObservabilityDistributionResult.BucketMode, buckets: [String], matrix: [[Double]]) {
            self.bins = bins
            self.bucketBoundaries = bucketBoundaries
            self.bucketMode = bucketMode
            self.buckets = buckets
            self.matrix = matrix
        }
    }
}

extension Cloudflare.WorkersObservabilityDistributionResult.BucketMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "log": .log
            case "linear": .linear
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .log: "log"
        case .linear: "linear"
        case .other(let value): value
        }
    }
}

extension Cloudflare.WorkersObservabilityDistributionResult {
    public enum BucketMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case log
        case linear
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersObservabilityPerformanceInformation: Hashable, Sendable, JSON.Coded {
        public var bytesRead: Double
        public var elapsed: Double
        public var rowsRead: Double
        public var abrLevel: Double?

        public init(bytesRead: Double, elapsed: Double, rowsRead: Double, abrLevel: Double? = nil) {
            self.bytesRead = bytesRead
            self.elapsed = elapsed
            self.rowsRead = rowsRead
            self.abrLevel = abrLevel
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersPlacementRegion: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersEntrypointCacheOptions: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersDurableObjectExport: Hashable, Sendable, JSON.Coded {
        @Absent(Cloudflare.WorkersDurableObjectExport.State.created)
        public let state: Cloudflare.WorkersDurableObjectExport.State
        public var storage: Cloudflare.WorkersDurableObjectExport.Storage
        public let type: Cloudflare.WorkersDurableObjectExport.TypeValue
        public var container: String?

        public init(storage: Cloudflare.WorkersDurableObjectExport.Storage, container: String? = nil) {
            self.storage = storage
            self.container = container
            self.state = .created
            self.type = .durableObject
        }

        private init(
            state: Cloudflare.WorkersDurableObjectExport.State,
            storage: Cloudflare.WorkersDurableObjectExport.Storage,
            type: Cloudflare.WorkersDurableObjectExport.TypeValue,
            container: String?
        ) {
            self.state = state
            self.storage = storage
            self.type = type
            self.container = container
        }
    }
}

extension Cloudflare.WorkersDurableObjectExport.State {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersDurableObjectExport.Storage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "sqlite": .sqlite
            case "legacy-kv": .legacyKv
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sqlite: "sqlite"
        case .legacyKv: "legacy-kv"
        case .other(let value): value
        }
    }
}

extension Cloudflare.WorkersDurableObjectExport.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersDurableObjectExport {
    public enum State: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case created
    }
}

extension Cloudflare.WorkersDurableObjectExport {
    public enum Storage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sqlite
        case legacyKv
        case other(String)
    }
}

extension Cloudflare.WorkersDurableObjectExport {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case durableObject = "durable-object"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersDurableObjectDeletedExport: Hashable, Sendable, JSON.Coded {
        public let state: Cloudflare.WorkersDurableObjectDeletedExport.State
        public let type: Cloudflare.WorkersDurableObjectDeletedExport.TypeValue

        public init() {
            self.state = .deleted
            self.type = .durableObject
        }

        private init(state: Cloudflare.WorkersDurableObjectDeletedExport.State, type: Cloudflare.WorkersDurableObjectDeletedExport.TypeValue) {
            self.state = state
            self.type = type
        }
    }
}

extension Cloudflare.WorkersDurableObjectDeletedExport.State {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersDurableObjectDeletedExport.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersDurableObjectDeletedExport {
    public enum State: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deleted
    }
}

extension Cloudflare.WorkersDurableObjectDeletedExport {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case durableObject = "durable-object"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersDurableObjectRenamedExport: Hashable, Sendable, JSON.Coded {
        public var renamedTo: String
        public let state: Cloudflare.WorkersDurableObjectRenamedExport.State
        public let type: Cloudflare.WorkersDurableObjectRenamedExport.TypeValue

        public init(renamedTo: String) {
            self.renamedTo = renamedTo
            self.state = .renamed
            self.type = .durableObject
        }

        private init(renamedTo: String, state: Cloudflare.WorkersDurableObjectRenamedExport.State, type: Cloudflare.WorkersDurableObjectRenamedExport.TypeValue) {
            self.renamedTo = renamedTo
            self.state = state
            self.type = type
        }
    }
}

extension Cloudflare.WorkersDurableObjectRenamedExport.State {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersDurableObjectRenamedExport.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersDurableObjectRenamedExport {
    public enum State: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case renamed
    }
}

extension Cloudflare.WorkersDurableObjectRenamedExport {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case durableObject = "durable-object"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersDurableObjectTransferredExport: Hashable, Sendable, JSON.Coded {
        public let state: Cloudflare.WorkersDurableObjectTransferredExport.State
        public var transferredTo: String
        public let type: Cloudflare.WorkersDurableObjectTransferredExport.TypeValue

        public init(transferredTo: String) {
            self.transferredTo = transferredTo
            self.state = .transferred
            self.type = .durableObject
        }

        private init(state: Cloudflare.WorkersDurableObjectTransferredExport.State, transferredTo: String, type: Cloudflare.WorkersDurableObjectTransferredExport.TypeValue) {
            self.state = state
            self.transferredTo = transferredTo
            self.type = type
        }
    }
}

extension Cloudflare.WorkersDurableObjectTransferredExport.State {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersDurableObjectTransferredExport.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersDurableObjectTransferredExport {
    public enum State: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case transferred
    }
}

extension Cloudflare.WorkersDurableObjectTransferredExport {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case durableObject = "durable-object"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersDurableObjectExpectingTransferExport: Hashable, Sendable, JSON.Coded {
        public let state: Cloudflare.WorkersDurableObjectExpectingTransferExport.State
        public var storage: Cloudflare.WorkersDurableObjectExpectingTransferExport.Storage
        public var transferFrom: String
        public let type: Cloudflare.WorkersDurableObjectExpectingTransferExport.TypeValue
        public var container: String?

        public init(storage: Cloudflare.WorkersDurableObjectExpectingTransferExport.Storage, transferFrom: String, container: String? = nil) {
            self.storage = storage
            self.transferFrom = transferFrom
            self.container = container
            self.state = .expectingTransfer
            self.type = .durableObject
        }

        private init(
            state: Cloudflare.WorkersDurableObjectExpectingTransferExport.State,
            storage: Cloudflare.WorkersDurableObjectExpectingTransferExport.Storage,
            transferFrom: String,
            type: Cloudflare.WorkersDurableObjectExpectingTransferExport.TypeValue,
            container: String?
        ) {
            self.state = state
            self.storage = storage
            self.transferFrom = transferFrom
            self.type = type
            self.container = container
        }
    }
}

extension Cloudflare.WorkersDurableObjectExpectingTransferExport.State {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersDurableObjectExpectingTransferExport.Storage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "sqlite": .sqlite
            case "legacy-kv": .legacyKv
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sqlite: "sqlite"
        case .legacyKv: "legacy-kv"
        case .other(let value): value
        }
    }
}

extension Cloudflare.WorkersDurableObjectExpectingTransferExport.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersDurableObjectExpectingTransferExport {
    public enum State: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case expectingTransfer = "expecting-transfer"
    }
}

extension Cloudflare.WorkersDurableObjectExpectingTransferExport {
    public enum Storage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sqlite
        case legacyKv
        case other(String)
    }
}

extension Cloudflare.WorkersDurableObjectExpectingTransferExport {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case durableObject = "durable-object"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZoneAnalyticsApiPageviews: Hashable, Sendable, JSON.Coded {
        public var all: Int64?
        public var searchEngine: JSON?

        public init(all: Int64? = nil, searchEngine: JSON? = nil) {
            self.all = all
            self.searchEngine = searchEngine
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZoneAnalyticsApiUniques: Hashable, Sendable, JSON.Coded {
        public var all: Int64?

        public init(all: Int64? = nil) {
            self.all = all
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TlsCertificatesAndHostnamesCertificateAuthority4: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?

        public init(id: String? = nil, name: String? = nil) {
            self.id = id
            self.name = name
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TlsCertificatesAndHostnamesCertificatePackCertificate: Hashable, Sendable, JSON.Coded {
        public var hosts: [String]
        public var id: String
        public var status: String
        public var bundleMethod: String?
        public var expiresOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var geoRestrictions: Cloudflare.TlsCertificatesAndHostnamesCertificatePackCertificate.GeoRestrictions?
        public var issuer: String?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var priority: Int64?
        public var signature: String?
        public var uploadedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var zoneId: String?

        public init(
            hosts: [String],
            id: String,
            status: String,
            bundleMethod: String? = nil,
            expiresOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            geoRestrictions: Cloudflare.TlsCertificatesAndHostnamesCertificatePackCertificate.GeoRestrictions? = nil,
            issuer: String? = nil,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            priority: Int64? = nil,
            signature: String? = nil,
            uploadedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            zoneId: String? = nil
        ) {
            self.hosts = hosts
            self.id = id
            self.status = status
            self.bundleMethod = bundleMethod
            self.expiresOn = expiresOn
            self.geoRestrictions = geoRestrictions
            self.issuer = issuer
            self.modifiedOn = modifiedOn
            self.priority = priority
            self.signature = signature
            self.uploadedOn = uploadedOn
            self.zoneId = zoneId
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCertificatePackCertificate.GeoRestrictions.Label {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "us": .us
            case "eu": .eu
            case "highest_security": .highestSecurity
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .us: "us"
        case .eu: "eu"
        case .highestSecurity: "highest_security"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCertificatePackCertificate.GeoRestrictions {
    public enum Label: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case us
        case eu
        case highestSecurity
        case other(String)
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCertificatePackCertificate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GeoRestrictions: Hashable, Sendable, JSON.Coded {
        public var label: Cloudflare.TlsCertificatesAndHostnamesCertificatePackCertificate.GeoRestrictions.Label?

        public init(label: Cloudflare.TlsCertificatesAndHostnamesCertificatePackCertificate.GeoRestrictions.Label? = nil) {
            self.label = label
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TlsCertificatesAndHostnamesVerificationInfo: Hashable, Sendable, JSON.Coded {
        public var recordName: Cloudflare.TlsCertificatesAndHostnamesVerificationInfo.RecordName?
        public var recordTarget: Cloudflare.TlsCertificatesAndHostnamesVerificationInfo.RecordTarget?

        public init(recordName: Cloudflare.TlsCertificatesAndHostnamesVerificationInfo.RecordName? = nil, recordTarget: Cloudflare.TlsCertificatesAndHostnamesVerificationInfo.RecordTarget? = nil) {
            self.recordName = recordName
            self.recordTarget = recordTarget
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesVerificationInfo.RecordName {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "record_name": .recordName
            case "http_url": .httpUrl
            case "cname": .cname
            case "txt_name": .txtName
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .recordName: "record_name"
        case .httpUrl: "http_url"
        case .cname: "cname"
        case .txtName: "txt_name"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesVerificationInfo.RecordTarget {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "record_value": .recordValue
            case "http_body": .httpBody
            case "cname_target": .cnameTarget
            case "txt_value": .txtValue
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .recordValue: "record_value"
        case .httpBody: "http_body"
        case .cnameTarget: "cname_target"
        case .txtValue: "txt_value"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesVerificationInfo {
    public enum RecordName: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case recordName
        case httpUrl
        case cname
        case txtName
        case other(String)
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesVerificationInfo {
    public enum RecordTarget: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case recordValue
        case httpBody
        case cnameTarget
        case txtValue
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct TimeRange: Hashable, Sendable, JSON.Coded {
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.endTime = endTime
            self.startTime = startTime
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VulnScannerBolaTestError: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var errorCode: UInt32?

        public init(description: String, errorCode: UInt32? = nil) {
            self.description = description
            self.errorCode = errorCode
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersBindingKindFederatedCredentialGcpAccessToken: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let provider: Cloudflare.WorkersBindingKindFederatedCredentialGcpAccessToken.Provider
        public let type: Cloudflare.WorkersBindingKindFederatedCredentialGcpAccessToken.TypeValue
        public var workloadIdentityProvider: String
        public var audience: String?
        public var scopes: [String]?
        public var serviceAccount: String?
        public var subject: String?

        public init(name: String, workloadIdentityProvider: String, audience: String? = nil, scopes: [String]? = nil, serviceAccount: String? = nil, subject: String? = nil) {
            self.name = name
            self.workloadIdentityProvider = workloadIdentityProvider
            self.audience = audience
            self.scopes = scopes
            self.serviceAccount = serviceAccount
            self.subject = subject
            self.provider = .gcp
            self.type = .federatedCredential
        }

        private init(
            name: String,
            provider: Cloudflare.WorkersBindingKindFederatedCredentialGcpAccessToken.Provider,
            type: Cloudflare.WorkersBindingKindFederatedCredentialGcpAccessToken.TypeValue,
            workloadIdentityProvider: String,
            audience: String?,
            scopes: [String]?,
            serviceAccount: String?,
            subject: String?
        ) {
            self.name = name
            self.provider = provider
            self.type = type
            self.workloadIdentityProvider = workloadIdentityProvider
            self.audience = audience
            self.scopes = scopes
            self.serviceAccount = serviceAccount
            self.subject = subject
        }
    }
}

extension Cloudflare.WorkersBindingKindFederatedCredentialGcpAccessToken.Provider {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersBindingKindFederatedCredentialGcpAccessToken.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersBindingKindFederatedCredentialGcpAccessToken {
    public enum Provider: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gcp
    }
}

extension Cloudflare.WorkersBindingKindFederatedCredentialGcpAccessToken {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case federatedCredential = "federated_credential"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersBindingKindFederatedCredentialGcpCloudRun: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let provider: Cloudflare.WorkersBindingKindFederatedCredentialGcpCloudRun.Provider
        public var serviceAccount: String
        public var targetUrl: String
        public let type: Cloudflare.WorkersBindingKindFederatedCredentialGcpCloudRun.TypeValue
        public var workloadIdentityProvider: String
        public var audience: String?

        public init(name: String, serviceAccount: String, targetUrl: String, workloadIdentityProvider: String, audience: String? = nil) {
            self.name = name
            self.serviceAccount = serviceAccount
            self.targetUrl = targetUrl
            self.workloadIdentityProvider = workloadIdentityProvider
            self.audience = audience
            self.provider = .gcp
            self.type = .federatedCredential
        }

        private init(
            name: String,
            provider: Cloudflare.WorkersBindingKindFederatedCredentialGcpCloudRun.Provider,
            serviceAccount: String,
            targetUrl: String,
            type: Cloudflare.WorkersBindingKindFederatedCredentialGcpCloudRun.TypeValue,
            workloadIdentityProvider: String,
            audience: String?
        ) {
            self.name = name
            self.provider = provider
            self.serviceAccount = serviceAccount
            self.targetUrl = targetUrl
            self.type = type
            self.workloadIdentityProvider = workloadIdentityProvider
            self.audience = audience
        }
    }
}

extension Cloudflare.WorkersBindingKindFederatedCredentialGcpCloudRun.Provider {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersBindingKindFederatedCredentialGcpCloudRun.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersBindingKindFederatedCredentialGcpCloudRun {
    public enum Provider: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gcp
    }
}

extension Cloudflare.WorkersBindingKindFederatedCredentialGcpCloudRun {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case federatedCredential = "federated_credential"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZoneAnalyticsApiUserPeriodBandwidth: Hashable, Sendable, JSON.Coded {
        public var all: Int64?
        public var cached: Int64?
        public var uncached: Int64?

        public init(all: Int64? = nil, cached: Int64? = nil, uncached: Int64? = nil) {
            self.all = all
            self.cached = cached
            self.uncached = uncached
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZoneAnalyticsApiUserPeriodRequests: Hashable, Sendable, JSON.Coded {
        public var all: Int64?

        public init(all: Int64? = nil) {
            self.all = all
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TopCountriesByMitigatedRequests: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var countryAlpha2: String

        public init(count: Int64, countryAlpha2: String) {
            self.count = count
            self.countryAlpha2 = countryAlpha2
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TotalRequests: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var percentChange: Double?

        public init(count: Int64, percentChange: Double? = nil) {
            self.count = count
            self.percentChange = percentChange
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VulnScannerBolaTestCredentialSet: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var role: Cloudflare.VulnScannerBolaTestCredentialSet.Role

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, role: Cloudflare.VulnScannerBolaTestCredentialSet.Role) {
            self.id = id
            self.role = role
        }
    }
}

extension Cloudflare.VulnScannerBolaTestCredentialSet.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "owner": .owner
            case "attacker": .attacker
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .owner: "owner"
        case .attacker: "attacker"
        case .other(let value): value
        }
    }
}

extension Cloudflare.VulnScannerBolaTestCredentialSet {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case owner
        case attacker
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VulnScannerBolaVariableCapture: Hashable, Sendable, JSON.Coded {
        public var jsonPath: String
        public var name: String

        public init(jsonPath: String, name: String) {
            self.jsonPath = jsonPath
            self.name = name
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VulnScannerBolaHttpStatusRange: Hashable, Sendable, JSON.Coded {
        public var max: Int64
        public var min: Int64

        public init(max: Int64, min: Int64) {
            self.max = max
            self.min = min
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VulnScannerBolaBodyResponseNotFound: Hashable, Sendable, JSON.Coded {
        public let kind: Cloudflare.VulnScannerBolaBodyResponseNotFound.Kind

        public init() {
            self.kind = .notFound
        }

        private init(kind: Cloudflare.VulnScannerBolaBodyResponseNotFound.Kind) {
            self.kind = kind
        }
    }
}

extension Cloudflare.VulnScannerBolaBodyResponseNotFound.Kind {
    public var description: String { rawValue }
}

extension Cloudflare.VulnScannerBolaBodyResponseNotFound {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case notFound = "not_found"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VulnScannerBolaBodyResponseBytes: Hashable, Sendable, JSON.Coded {
        public var contents: String
        public let kind: Cloudflare.VulnScannerBolaBodyResponseBytes.Kind
        public var truncated: Bool

        public init(contents: String, truncated: Bool) {
            self.contents = contents
            self.truncated = truncated
            self.kind = .bytes
        }

        private init(contents: String, kind: Cloudflare.VulnScannerBolaBodyResponseBytes.Kind, truncated: Bool) {
            self.contents = contents
            self.kind = kind
            self.truncated = truncated
        }
    }
}

extension Cloudflare.VulnScannerBolaBodyResponseBytes.Kind {
    public var description: String { rawValue }
}

extension Cloudflare.VulnScannerBolaBodyResponseBytes {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bytes
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VulnScannerBolaBodyResponseText: Hashable, Sendable, JSON.Coded {
        public var contents: String
        public let kind: Cloudflare.VulnScannerBolaBodyResponseText.Kind
        public var truncated: Bool

        public init(contents: String, truncated: Bool) {
            self.contents = contents
            self.truncated = truncated
            self.kind = .text
        }

        private init(contents: String, kind: Cloudflare.VulnScannerBolaBodyResponseText.Kind, truncated: Bool) {
            self.contents = contents
            self.kind = kind
            self.truncated = truncated
        }
    }
}

extension Cloudflare.VulnScannerBolaBodyResponseText.Kind {
    public var description: String { rawValue }
}

extension Cloudflare.VulnScannerBolaBodyResponseText {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case text
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VulnScannerBolaBodyResponseJson: Hashable, Sendable, JSON.Coded {
        public var contents: String
        public let kind: Cloudflare.VulnScannerBolaBodyResponseJson.Kind
        public var truncated: Bool

        public init(contents: String, truncated: Bool) {
            self.contents = contents
            self.truncated = truncated
            self.kind = .json
        }

        private init(contents: String, kind: Cloudflare.VulnScannerBolaBodyResponseJson.Kind, truncated: Bool) {
            self.contents = contents
            self.kind = kind
            self.truncated = truncated
        }
    }
}

extension Cloudflare.VulnScannerBolaBodyResponseJson.Kind {
    public var description: String { rawValue }
}

extension Cloudflare.VulnScannerBolaBodyResponseJson {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case json
    }
}
