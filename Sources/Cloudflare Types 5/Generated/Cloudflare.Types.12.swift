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
    public struct WorkersBindingKindPlainText: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var text: String
        public let type: Cloudflare.WorkersBindingKindPlainText.TypeValue

        public init(name: String, text: String) {
            self.name = name
            self.text = text
            self.type = .plainText
        }

        private init(name: String, text: String, type: Cloudflare.WorkersBindingKindPlainText.TypeValue) {
            self.name = name
            self.text = text
            self.type = type
        }
    }
}

extension Cloudflare.WorkersBindingKindPlainText.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersBindingKindPlainText {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case plainText = "plain_text"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersBindingKindPipelines: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var pipeline: String
        public let type: Cloudflare.WorkersBindingKindPipelines.TypeValue

        public init(name: String, pipeline: String) {
            self.name = name
            self.pipeline = pipeline
            self.type = .pipelines
        }

        private init(name: String, pipeline: String, type: Cloudflare.WorkersBindingKindPipelines.TypeValue) {
            self.name = name
            self.pipeline = pipeline
            self.type = type
        }
    }
}

extension Cloudflare.WorkersBindingKindPipelines.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersBindingKindPipelines {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case pipelines
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersBindingKindK2: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var stream: String
        public let type: Cloudflare.WorkersBindingKindK2.TypeValue

        public init(name: String, stream: String) {
            self.name = name
            self.stream = stream
            self.type = .k2
        }

        private init(name: String, stream: String, type: Cloudflare.WorkersBindingKindK2.TypeValue) {
            self.name = name
            self.stream = stream
            self.type = type
        }
    }
}

extension Cloudflare.WorkersBindingKindK2.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersBindingKindK2 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case k2
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersBindingKindQueue: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var queueName: String
        public let type: Cloudflare.WorkersBindingKindQueue.TypeValue

        public init(name: String, queueName: String) {
            self.name = name
            self.queueName = queueName
            self.type = .queue
        }

        private init(name: String, queueName: String, type: Cloudflare.WorkersBindingKindQueue.TypeValue) {
            self.name = name
            self.queueName = queueName
            self.type = type
        }
    }
}

extension Cloudflare.WorkersBindingKindQueue.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersBindingKindQueue {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case queue
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersBindingKindRatelimit: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var namespaceId: String
        public var simple: Cloudflare.WorkersBindingKindRatelimit.Simple
        public let type: Cloudflare.WorkersBindingKindRatelimit.TypeValue

        public init(name: String, namespaceId: String, simple: Cloudflare.WorkersBindingKindRatelimit.Simple) {
            self.name = name
            self.namespaceId = namespaceId
            self.simple = simple
            self.type = .ratelimit
        }

        private init(name: String, namespaceId: String, simple: Cloudflare.WorkersBindingKindRatelimit.Simple, type: Cloudflare.WorkersBindingKindRatelimit.TypeValue) {
            self.name = name
            self.namespaceId = namespaceId
            self.simple = simple
            self.type = type
        }
    }
}

extension Cloudflare.WorkersBindingKindRatelimit.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersBindingKindRatelimit {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Simple: Hashable, Sendable, JSON.Coded {
        public var limit: Int64
        public var period: Int64
        public var mitigationTimeout: Int64?

        public init(limit: Int64, period: Int64, mitigationTimeout: Int64? = nil) {
            self.limit = limit
            self.period = period
            self.mitigationTimeout = mitigationTimeout
        }
    }
}

extension Cloudflare.WorkersBindingKindRatelimit {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ratelimit
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersBindingKindR2Bucket: Hashable, Sendable, JSON.Coded {
        public var bucketName: String
        public var name: String
        public let type: Cloudflare.WorkersBindingKindR2Bucket.TypeValue
        public var jurisdiction: Cloudflare.WorkersBindingKindR2Bucket.Jurisdiction?

        public init(bucketName: String, name: String, jurisdiction: Cloudflare.WorkersBindingKindR2Bucket.Jurisdiction? = nil) {
            self.bucketName = bucketName
            self.name = name
            self.jurisdiction = jurisdiction
            self.type = .r2Bucket
        }

        private init(bucketName: String, name: String, type: Cloudflare.WorkersBindingKindR2Bucket.TypeValue, jurisdiction: Cloudflare.WorkersBindingKindR2Bucket.Jurisdiction?) {
            self.bucketName = bucketName
            self.name = name
            self.type = type
            self.jurisdiction = jurisdiction
        }
    }
}

extension Cloudflare.WorkersBindingKindR2Bucket.Jurisdiction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eu": .eu
            case "fedramp": .fedramp
            case "fedramp-high": .fedrampHigh
            case "us": .us
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eu: "eu"
        case .fedramp: "fedramp"
        case .fedrampHigh: "fedramp-high"
        case .us: "us"
        case .other(let value): value
        }
    }
}

extension Cloudflare.WorkersBindingKindR2Bucket.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersBindingKindR2Bucket {
    public enum Jurisdiction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eu
        case fedramp
        case fedrampHigh
        case us
        case other(String)
    }
}

extension Cloudflare.WorkersBindingKindR2Bucket {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case r2Bucket = "r2_bucket"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersBindingKindSendEmail: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let type: Cloudflare.WorkersBindingKindSendEmail.TypeValue
        public var allowedDestinationAddresses: [Coder::Coder.Text<Email::Email.Address>]?
        public var allowedSenderAddresses: [Coder::Coder.Text<Email::Email.Address>]?
        public var destinationAddress: Coder::Coder.Text<Email::Email.Address>?

        public init(
            name: String,
            allowedDestinationAddresses: [Coder::Coder.Text<Email::Email.Address>]? = nil,
            allowedSenderAddresses: [Coder::Coder.Text<Email::Email.Address>]? = nil,
            destinationAddress: Coder::Coder.Text<Email::Email.Address>? = nil
        ) {
            self.name = name
            self.allowedDestinationAddresses = allowedDestinationAddresses
            self.allowedSenderAddresses = allowedSenderAddresses
            self.destinationAddress = destinationAddress
            self.type = .sendEmail
        }

        private init(
            name: String,
            type: Cloudflare.WorkersBindingKindSendEmail.TypeValue,
            allowedDestinationAddresses: [Coder::Coder.Text<Email::Email.Address>]?,
            allowedSenderAddresses: [Coder::Coder.Text<Email::Email.Address>]?,
            destinationAddress: Coder::Coder.Text<Email::Email.Address>?
        ) {
            self.name = name
            self.type = type
            self.allowedDestinationAddresses = allowedDestinationAddresses
            self.allowedSenderAddresses = allowedSenderAddresses
            self.destinationAddress = destinationAddress
        }
    }
}

extension Cloudflare.WorkersBindingKindSendEmail.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersBindingKindSendEmail {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sendEmail = "send_email"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersBindingKindService: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var service: String
        public let type: Cloudflare.WorkersBindingKindService.TypeValue
        public var entrypoint: String?
        public var environment: String?

        public init(name: String, service: String, entrypoint: String? = nil, environment: String? = nil) {
            self.name = name
            self.service = service
            self.entrypoint = entrypoint
            self.environment = environment
            self.type = .service
        }

        private init(name: String, service: String, type: Cloudflare.WorkersBindingKindService.TypeValue, entrypoint: String?, environment: String?) {
            self.name = name
            self.service = service
            self.type = type
            self.entrypoint = entrypoint
            self.environment = environment
        }
    }
}

extension Cloudflare.WorkersBindingKindService.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersBindingKindService {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case service
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersBindingKindTextBlob: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var part: String
        public let type: Cloudflare.WorkersBindingKindTextBlob.TypeValue

        public init(name: String, part: String) {
            self.name = name
            self.part = part
            self.type = .textBlob
        }

        private init(name: String, part: String, type: Cloudflare.WorkersBindingKindTextBlob.TypeValue) {
            self.name = name
            self.part = part
            self.type = type
        }
    }
}

extension Cloudflare.WorkersBindingKindTextBlob.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersBindingKindTextBlob {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case textBlob = "text_blob"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersBindingKindVectorize: Hashable, Sendable, JSON.Coded {
        public var indexName: String
        public var name: String
        public let type: Cloudflare.WorkersBindingKindVectorize.TypeValue

        public init(indexName: String, name: String) {
            self.indexName = indexName
            self.name = name
            self.type = .vectorize
        }

        private init(indexName: String, name: String, type: Cloudflare.WorkersBindingKindVectorize.TypeValue) {
            self.indexName = indexName
            self.name = name
            self.type = type
        }
    }
}

extension Cloudflare.WorkersBindingKindVectorize.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersBindingKindVectorize {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vectorize
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersBindingKindVersionMetadata: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let type: Cloudflare.WorkersBindingKindVersionMetadata.TypeValue

        public init(name: String) {
            self.name = name
            self.type = .versionMetadata
        }

        private init(name: String, type: Cloudflare.WorkersBindingKindVersionMetadata.TypeValue) {
            self.name = name
            self.type = type
        }
    }
}

extension Cloudflare.WorkersBindingKindVersionMetadata.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersBindingKindVersionMetadata {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case versionMetadata = "version_metadata"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersBindingKindSecretsStoreSecret: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var secretName: String
        public var storeId: String
        public let type: Cloudflare.WorkersBindingKindSecretsStoreSecret.TypeValue

        public init(name: String, secretName: String, storeId: String) {
            self.name = name
            self.secretName = secretName
            self.storeId = storeId
            self.type = .secretsStoreSecret
        }

        private init(name: String, secretName: String, storeId: String, type: Cloudflare.WorkersBindingKindSecretsStoreSecret.TypeValue) {
            self.name = name
            self.secretName = secretName
            self.storeId = storeId
            self.type = type
        }
    }
}

extension Cloudflare.WorkersBindingKindSecretsStoreSecret.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersBindingKindSecretsStoreSecret {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case secretsStoreSecret = "secrets_store_secret"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersBindingKindFlagship: Hashable, Sendable, JSON.Coded {
        public var appId: String
        public var name: String
        public let type: Cloudflare.WorkersBindingKindFlagship.TypeValue

        public init(appId: String, name: String) {
            self.appId = appId
            self.name = name
            self.type = .flagship
        }

        private init(appId: String, name: String, type: Cloudflare.WorkersBindingKindFlagship.TypeValue) {
            self.appId = appId
            self.name = name
            self.type = type
        }
    }
}

extension Cloudflare.WorkersBindingKindFlagship.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersBindingKindFlagship {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case flagship
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersBindingKindWorkflow: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let type: Cloudflare.WorkersBindingKindWorkflow.TypeValue
        public var workflowName: String
        public var className: String?
        public var scriptName: String?

        public init(name: String, workflowName: String, className: String? = nil, scriptName: String? = nil) {
            self.name = name
            self.workflowName = workflowName
            self.className = className
            self.scriptName = scriptName
            self.type = .workflow
        }

        private init(name: String, type: Cloudflare.WorkersBindingKindWorkflow.TypeValue, workflowName: String, className: String?, scriptName: String?) {
            self.name = name
            self.type = type
            self.workflowName = workflowName
            self.className = className
            self.scriptName = scriptName
        }
    }
}

extension Cloudflare.WorkersBindingKindWorkflow.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersBindingKindWorkflow {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case workflow
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersBindingKindWasmModule: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var part: String
        public let type: Cloudflare.WorkersBindingKindWasmModule.TypeValue

        public init(name: String, part: String) {
            self.name = name
            self.part = part
            self.type = .wasmModule
        }

        private init(name: String, part: String, type: Cloudflare.WorkersBindingKindWasmModule.TypeValue) {
            self.name = name
            self.part = part
            self.type = type
        }
    }
}

extension Cloudflare.WorkersBindingKindWasmModule.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersBindingKindWasmModule {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case wasmModule = "wasm_module"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersBindingKindVpcService: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var serviceId: String
        public let type: Cloudflare.WorkersBindingKindVpcService.TypeValue

        public init(name: String, serviceId: String) {
            self.name = name
            self.serviceId = serviceId
            self.type = .vpcService
        }

        private init(name: String, serviceId: String, type: Cloudflare.WorkersBindingKindVpcService.TypeValue) {
            self.name = name
            self.serviceId = serviceId
            self.type = type
        }
    }
}

extension Cloudflare.WorkersBindingKindVpcService.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersBindingKindVpcService {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vpcService = "vpc_service"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersBindingKindVpcNetwork: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let type: Cloudflare.WorkersBindingKindVpcNetwork.TypeValue
        public var identity: String?
        public var networkId: String?
        public var tunnelId: String?

        public init(name: String, identity: String? = nil, networkId: String? = nil, tunnelId: String? = nil) {
            self.name = name
            self.identity = identity
            self.networkId = networkId
            self.tunnelId = tunnelId
            self.type = .vpcNetwork
        }

        private init(name: String, type: Cloudflare.WorkersBindingKindVpcNetwork.TypeValue, identity: String?, networkId: String?, tunnelId: String?) {
            self.name = name
            self.type = type
            self.identity = identity
            self.networkId = networkId
            self.tunnelId = tunnelId
        }
    }
}

extension Cloudflare.WorkersBindingKindVpcNetwork.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersBindingKindVpcNetwork {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vpcNetwork = "vpc_network"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersBindingKindWorkerLoader: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let type: Cloudflare.WorkersBindingKindWorkerLoader.TypeValue

        public init(name: String) {
            self.name = name
            self.type = .workerLoader
        }

        private init(name: String, type: Cloudflare.WorkersBindingKindWorkerLoader.TypeValue) {
            self.name = name
            self.type = type
        }
    }
}

extension Cloudflare.WorkersBindingKindWorkerLoader.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersBindingKindWorkerLoader {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case workerLoader = "worker_loader"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersBindingKindOidcToken: Hashable, Sendable, JSON.Coded {
        public var audience: String
        public var name: String
        public let type: Cloudflare.WorkersBindingKindOidcToken.TypeValue
        public var alg: Cloudflare.WorkersBindingKindOidcToken.Alg?
        public var typ: Cloudflare.WorkersBindingKindOidcToken.Typ?

        public init(audience: String, name: String, alg: Cloudflare.WorkersBindingKindOidcToken.Alg? = nil, typ: Cloudflare.WorkersBindingKindOidcToken.Typ? = nil) {
            self.audience = audience
            self.name = name
            self.alg = alg
            self.typ = typ
            self.type = .oidcToken
        }

        private init(
            audience: String,
            name: String,
            type: Cloudflare.WorkersBindingKindOidcToken.TypeValue,
            alg: Cloudflare.WorkersBindingKindOidcToken.Alg?,
            typ: Cloudflare.WorkersBindingKindOidcToken.Typ?
        ) {
            self.audience = audience
            self.name = name
            self.type = type
            self.alg = alg
            self.typ = typ
        }
    }
}

extension Cloudflare.WorkersBindingKindOidcToken.Alg {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ES256": .es256
            case "RS256": .rs256
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .es256: "ES256"
        case .rs256: "RS256"
        case .other(let value): value
        }
    }
}

extension Cloudflare.WorkersBindingKindOidcToken.Typ {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "JWT": .jwt
            case "oauth-wag+jwt": .oauthWagJwt
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .jwt: "JWT"
        case .oauthWagJwt: "oauth-wag+jwt"
        case .other(let value): value
        }
    }
}

extension Cloudflare.WorkersBindingKindOidcToken.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersBindingKindOidcToken {
    public enum Alg: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case es256
        case rs256
        case other(String)
    }
}

extension Cloudflare.WorkersBindingKindOidcToken {
    public enum Typ: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case jwt
        case oauthWagJwt
        case other(String)
    }
}

extension Cloudflare.WorkersBindingKindOidcToken {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oidcToken = "oidc_token"
    }
}

extension Cloudflare {
    public enum WorkersPlacementTarget: Hashable, Sendable, JSON.Coded {
        indirect case region(String)
        indirect case hostname(String)
        indirect case host(String)
        case other(JSON)
    }
}

extension Cloudflare.WorkersPlacementTarget {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if Cloudflare.has(json, ["region"]) { return .region(try String.coder.parse(json: json["region"])) }
                if Cloudflare.has(json, ["hostname"]) { return .hostname(try String.coder.parse(json: json["hostname"])) }
                if Cloudflare.has(json, ["host"]) { return .host(try String.coder.parse(json: json["host"])) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .region(let value): .object([("region", try String.coder.json(value))])
                case .hostname(let value): .object([("hostname", try String.coder.json(value))])
                case .host(let value): .object([("host", try String.coder.json(value))])
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersNamespaceResponse: Hashable, Sendable, JSON.Coded {
        public var createdBy: String?
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedBy: String?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var namespaceId: String?
        public var namespaceName: String?
        public var scriptCount: Int64?
        public var trustedWorkers: Bool?

        public init(
            createdBy: String? = nil,
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedBy: String? = nil,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            namespaceId: String? = nil,
            namespaceName: String? = nil,
            scriptCount: Int64? = nil,
            trustedWorkers: Bool? = nil
        ) {
            self.createdBy = createdBy
            self.createdOn = createdOn
            self.modifiedBy = modifiedBy
            self.modifiedOn = modifiedOn
            self.namespaceId = namespaceId
            self.namespaceName = namespaceName
            self.scriptCount = scriptCount
            self.trustedWorkers = trustedWorkers
        }
    }
}

extension Cloudflare {
    public enum WorkersQueryValue: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case list([Int64])
        case other(JSON)
    }
}

extension Cloudflare.WorkersQueryValue {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Int64.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .list(let value): try JSON.Array(Int64.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersObservabilityFilterLeaf: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var operation: String
        public var type: Cloudflare.WorkersObservabilityFilterLeaf.TypeValue
        public var kind: String?
        public var value: Cloudflare.WorkersObservabilityFilterLeaf.Value?

        public init(key: String, operation: String, type: Cloudflare.WorkersObservabilityFilterLeaf.TypeValue, kind: String? = nil, value: Cloudflare.WorkersObservabilityFilterLeaf.Value? = nil) {
            self.key = key
            self.operation = operation
            self.type = type
            self.kind = kind
            self.value = value
        }
    }
}

extension Cloudflare.WorkersObservabilityFilterLeaf.TypeValue {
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

extension Cloudflare.WorkersObservabilityFilterLeaf.Value {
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

extension Cloudflare.WorkersObservabilityFilterLeaf {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case string
        case number
        case boolean
        case other(String)
    }
}

extension Cloudflare.WorkersObservabilityFilterLeaf {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersVersionItemShort: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var metadata: Cloudflare.WorkersVersionItemShort.Metadata?
        public var number: Double?

        public init(id: String? = nil, metadata: Cloudflare.WorkersVersionItemShort.Metadata? = nil, number: Double? = nil) {
            self.id = id
            self.metadata = metadata
            self.number = number
        }
    }
}

extension Cloudflare.WorkersVersionItemShort.Metadata.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unknown": .unknown
            case "api": .api
            case "wrangler": .wrangler
            case "terraform": .terraform
            case "dash": .dash
            case "cf_cli": .cfCli
            case "dash_template": .dashTemplate
            case "integration": .integration
            case "quick_editor": .quickEditor
            case "playground": .playground
            case "workersci": .workersci
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unknown: "unknown"
        case .api: "api"
        case .wrangler: "wrangler"
        case .terraform: "terraform"
        case .dash: "dash"
        case .cfCli: "cf_cli"
        case .dashTemplate: "dash_template"
        case .integration: "integration"
        case .quickEditor: "quick_editor"
        case .playground: "playground"
        case .workersci: "workersci"
        case .other(let value): value
        }
    }
}

extension Cloudflare.WorkersVersionItemShort.Metadata {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknown
        case api
        case wrangler
        case terraform
        case dash
        case cfCli
        case dashTemplate
        case integration
        case quickEditor
        case playground
        case workersci
        case other(String)
    }
}

extension Cloudflare.WorkersVersionItemShort {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        public var authorEmail: String?
        public var authorId: String?
        public var createdOn: String?
        @Named("hasPreview")
        public var hasPreview: Bool?
        public var modifiedOn: String?
        public var source: Cloudflare.WorkersVersionItemShort.Metadata.Source?

        public init(
            authorEmail: String? = nil,
            authorId: String? = nil,
            createdOn: String? = nil,
            hasPreview: Bool? = nil,
            modifiedOn: String? = nil,
            source: Cloudflare.WorkersVersionItemShort.Metadata.Source? = nil
        ) {
            self.authorEmail = authorEmail
            self.authorId = authorId
            self.createdOn = createdOn
            self.hasPreview = hasPreview
            self.modifiedOn = modifiedOn
            self.source = source
        }
    }
}
