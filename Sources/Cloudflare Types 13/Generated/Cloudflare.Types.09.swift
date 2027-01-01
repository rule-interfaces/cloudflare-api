public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_11
public import Cloudflare_Types_12
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_5
public import Cloudflare_Types_7
public import Cloudflare_Types_9
public import JSON
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceTaggingTaggedResourceResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.ResourceTaggingTaggedResourceResponseCollection.Success
        public var result: [Cloudflare.ResourceTaggingTaggedResourceObject]?
        public var resultInfo: Cloudflare.ResourceTaggingCursorResultInfo?

        public init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            result: [Cloudflare.ResourceTaggingTaggedResourceObject]? = nil,
            resultInfo: Cloudflare.ResourceTaggingCursorResultInfo? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.ResourceTaggingTaggedResourceResponseCollection.Success,
            result: [Cloudflare.ResourceTaggingTaggedResourceObject]?,
            resultInfo: Cloudflare.ResourceTaggingCursorResultInfo?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.ResourceTaggingTaggedResourceResponseCollection.Success {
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

extension Cloudflare.ResourceTaggingTaggedResourceResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceTaggingTaggedResourceResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.ResourceTaggingTaggedResourceResponseSingle.Success
        public var result: Cloudflare.ResourceTaggingTaggedResourceObject?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.ResourceTaggingTaggedResourceObject? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.ResourceTaggingTaggedResourceResponseSingle.Success,
            result: Cloudflare.ResourceTaggingTaggedResourceObject?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.ResourceTaggingTaggedResourceResponseSingle.Success {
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

extension Cloudflare.ResourceTaggingTaggedResourceResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamCollectionTokensResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.IamCollectionTokensResponse.Success
        public var resultInfo: Cloudflare.IamResultInfo?
        public var result: [Cloudflare.IamTokenBase]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.IamResultInfo? = nil, result: [Cloudflare.IamTokenBase]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.IamCollectionTokensResponse.Success,
            resultInfo: Cloudflare.IamResultInfo?,
            result: [Cloudflare.IamTokenBase]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.IamCollectionTokensResponse.Success {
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

extension Cloudflare.IamCollectionTokensResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamSingleTokenCreateResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.IamSingleTokenCreateResponse.Success
        public var result: Cloudflare.IamTokenWithValue?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.IamTokenWithValue? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.IamSingleTokenCreateResponse.Success, result: Cloudflare.IamTokenWithValue?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.IamSingleTokenCreateResponse.Success {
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

extension Cloudflare.IamSingleTokenCreateResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamSingleTokenResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.IamSingleTokenResponse.Success
        public var result: Cloudflare.IamTokenBase?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.IamTokenBase? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.IamSingleTokenResponse.Success, result: Cloudflare.IamTokenBase?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.IamSingleTokenResponse.Success {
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

extension Cloudflare.IamSingleTokenResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TunnelMeshConfigurationResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.TunnelMeshConfigurationResponseSingle.Success
        public var result: Cloudflare.TunnelMeshConfigurationResponse?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.TunnelMeshConfigurationResponse? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.TunnelMeshConfigurationResponseSingle.Success,
            result: Cloudflare.TunnelMeshConfigurationResponse?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.TunnelMeshConfigurationResponseSingle.Success {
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

extension Cloudflare.TunnelMeshConfigurationResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    public enum WorkersBindingItem: Hashable, Sendable, JSON.Coded {
        indirect case workersBindingKindAi(Cloudflare.WorkersBindingKindAi)
        indirect case workersBindingKindAiSearch(Cloudflare.WorkersBindingKindAiSearch)
        indirect case workersBindingKindAiSearchNamespace(Cloudflare.WorkersBindingKindAiSearchNamespace)
        indirect case workersBindingKindMessaging(Cloudflare.WorkersBindingKindMessaging)
        indirect case workersBindingKindAnalyticsEngine(Cloudflare.WorkersBindingKindAnalyticsEngine)
        indirect case workersBindingKindArtifacts(Cloudflare.WorkersBindingKindArtifacts)
        indirect case workersBindingKindAssets(Cloudflare.WorkersBindingKindAssets)
        indirect case workersBindingKindBrowser(Cloudflare.WorkersBindingKindBrowser)
        indirect case workersBindingKindD1(Cloudflare.WorkersBindingKindD1)
        indirect case workersBindingKindDataBlob(Cloudflare.WorkersBindingKindDataBlob)
        indirect case workersBindingKindDispatchNamespace(Cloudflare.WorkersBindingKindDispatchNamespace)
        indirect case workersBindingKindDurableObjectNamespace(Cloudflare.WorkersBindingKindDurableObjectNamespace)
        indirect case workersBindingKindHyperdrive(Cloudflare.WorkersBindingKindHyperdrive)
        indirect case workersBindingKindInherit(Cloudflare.WorkersBindingKindInherit)
        indirect case workersBindingKindImages(Cloudflare.WorkersBindingKindImages)
        indirect case workersBindingKindJson(Cloudflare.WorkersBindingKindJson)
        indirect case workersBindingKindKvNamespace(Cloudflare.WorkersBindingKindKvNamespace)
        indirect case workersBindingKindMedia(Cloudflare.WorkersBindingKindMedia)
        indirect case workersBindingKindMtlsCertificate(Cloudflare.WorkersBindingKindMtlsCertificate)
        indirect case workersBindingKindPlainText(Cloudflare.WorkersBindingKindPlainText)
        indirect case workersBindingKindPipelines(Cloudflare.WorkersBindingKindPipelines)
        indirect case workersBindingKindK2(Cloudflare.WorkersBindingKindK2)
        indirect case workersBindingKindQueue(Cloudflare.WorkersBindingKindQueue)
        indirect case workersBindingKindRatelimit(Cloudflare.WorkersBindingKindRatelimit)
        indirect case workersBindingKindR2Bucket(Cloudflare.WorkersBindingKindR2Bucket)
        indirect case workersBindingKindSecretText(Cloudflare.WorkersBindingKindSecretText)
        indirect case workersBindingKindSendEmail(Cloudflare.WorkersBindingKindSendEmail)
        indirect case workersBindingKindService(Cloudflare.WorkersBindingKindService)
        indirect case workersBindingKindTextBlob(Cloudflare.WorkersBindingKindTextBlob)
        indirect case workersBindingKindVectorize(Cloudflare.WorkersBindingKindVectorize)
        indirect case workersBindingKindVersionMetadata(Cloudflare.WorkersBindingKindVersionMetadata)
        indirect case workersBindingKindSecretsStoreSecret(Cloudflare.WorkersBindingKindSecretsStoreSecret)
        indirect case workersBindingKindFlagship(Cloudflare.WorkersBindingKindFlagship)
        indirect case workersBindingKindSecretKey(Cloudflare.WorkersBindingKindSecretKey)
        indirect case workersBindingKindWorkflow(Cloudflare.WorkersBindingKindWorkflow)
        indirect case workersBindingKindWasmModule(Cloudflare.WorkersBindingKindWasmModule)
        indirect case workersBindingKindVpcService(Cloudflare.WorkersBindingKindVpcService)
        indirect case workersBindingKindVpcNetwork(Cloudflare.WorkersBindingKindVpcNetwork)
        indirect case workersBindingKindWorkerLoader(Cloudflare.WorkersBindingKindWorkerLoader)
        indirect case workersBindingKindOidcToken(Cloudflare.WorkersBindingKindOidcToken)
        indirect case workersBindingKindFederatedCredential(Cloudflare.WorkersBindingKindFederatedCredential)
        case other(JSON)
    }
}

extension Cloudflare.WorkersBindingItem {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("secret_key") { return .workersBindingKindSecretKey(try Cloudflare.WorkersBindingKindSecretKey.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("ratelimit") { return .workersBindingKindRatelimit(try Cloudflare.WorkersBindingKindRatelimit.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("secrets_store_secret") {
                    return .workersBindingKindSecretsStoreSecret(try Cloudflare.WorkersBindingKindSecretsStoreSecret.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("ai_search") { return .workersBindingKindAiSearch(try Cloudflare.WorkersBindingKindAiSearch.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("ai_search_namespace") {
                    return .workersBindingKindAiSearchNamespace(try Cloudflare.WorkersBindingKindAiSearchNamespace.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("messaging") { return .workersBindingKindMessaging(try Cloudflare.WorkersBindingKindMessaging.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("analytics_engine") { return .workersBindingKindAnalyticsEngine(try Cloudflare.WorkersBindingKindAnalyticsEngine.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("artifacts") { return .workersBindingKindArtifacts(try Cloudflare.WorkersBindingKindArtifacts.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("d1") { return .workersBindingKindD1(try Cloudflare.WorkersBindingKindD1.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("data_blob") { return .workersBindingKindDataBlob(try Cloudflare.WorkersBindingKindDataBlob.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("dispatch_namespace") {
                    return .workersBindingKindDispatchNamespace(try Cloudflare.WorkersBindingKindDispatchNamespace.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("hyperdrive") { return .workersBindingKindHyperdrive(try Cloudflare.WorkersBindingKindHyperdrive.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("json") { return .workersBindingKindJson(try Cloudflare.WorkersBindingKindJson.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("kv_namespace") { return .workersBindingKindKvNamespace(try Cloudflare.WorkersBindingKindKvNamespace.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("mtls_certificate") { return .workersBindingKindMtlsCertificate(try Cloudflare.WorkersBindingKindMtlsCertificate.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("plain_text") { return .workersBindingKindPlainText(try Cloudflare.WorkersBindingKindPlainText.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("pipelines") { return .workersBindingKindPipelines(try Cloudflare.WorkersBindingKindPipelines.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("k2") { return .workersBindingKindK2(try Cloudflare.WorkersBindingKindK2.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("queue") { return .workersBindingKindQueue(try Cloudflare.WorkersBindingKindQueue.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("r2_bucket") { return .workersBindingKindR2Bucket(try Cloudflare.WorkersBindingKindR2Bucket.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("secret_text") { return .workersBindingKindSecretText(try Cloudflare.WorkersBindingKindSecretText.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("service") { return .workersBindingKindService(try Cloudflare.WorkersBindingKindService.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("text_blob") { return .workersBindingKindTextBlob(try Cloudflare.WorkersBindingKindTextBlob.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("vectorize") { return .workersBindingKindVectorize(try Cloudflare.WorkersBindingKindVectorize.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("flagship") { return .workersBindingKindFlagship(try Cloudflare.WorkersBindingKindFlagship.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("workflow") { return .workersBindingKindWorkflow(try Cloudflare.WorkersBindingKindWorkflow.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("wasm_module") { return .workersBindingKindWasmModule(try Cloudflare.WorkersBindingKindWasmModule.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("vpc_service") { return .workersBindingKindVpcService(try Cloudflare.WorkersBindingKindVpcService.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("oidc_token") { return .workersBindingKindOidcToken(try Cloudflare.WorkersBindingKindOidcToken.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("ai") { return .workersBindingKindAi(try Cloudflare.WorkersBindingKindAi.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("assets") { return .workersBindingKindAssets(try Cloudflare.WorkersBindingKindAssets.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("browser") { return .workersBindingKindBrowser(try Cloudflare.WorkersBindingKindBrowser.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("durable_object_namespace") {
                    return .workersBindingKindDurableObjectNamespace(try Cloudflare.WorkersBindingKindDurableObjectNamespace.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("inherit") { return .workersBindingKindInherit(try Cloudflare.WorkersBindingKindInherit.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("images") { return .workersBindingKindImages(try Cloudflare.WorkersBindingKindImages.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("media") { return .workersBindingKindMedia(try Cloudflare.WorkersBindingKindMedia.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("send_email") { return .workersBindingKindSendEmail(try Cloudflare.WorkersBindingKindSendEmail.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("version_metadata") { return .workersBindingKindVersionMetadata(try Cloudflare.WorkersBindingKindVersionMetadata.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("vpc_network") { return .workersBindingKindVpcNetwork(try Cloudflare.WorkersBindingKindVpcNetwork.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("worker_loader") { return .workersBindingKindWorkerLoader(try Cloudflare.WorkersBindingKindWorkerLoader.coder.parse(json: json)) }
                if json.isObject { return .workersBindingKindFederatedCredential(try Cloudflare.WorkersBindingKindFederatedCredential.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .workersBindingKindAi(let value): try Cloudflare.WorkersBindingKindAi.coder.json(value)
                case .workersBindingKindAiSearch(let value): try Cloudflare.WorkersBindingKindAiSearch.coder.json(value)
                case .workersBindingKindAiSearchNamespace(let value): try Cloudflare.WorkersBindingKindAiSearchNamespace.coder.json(value)
                case .workersBindingKindMessaging(let value): try Cloudflare.WorkersBindingKindMessaging.coder.json(value)
                case .workersBindingKindAnalyticsEngine(let value): try Cloudflare.WorkersBindingKindAnalyticsEngine.coder.json(value)
                case .workersBindingKindArtifacts(let value): try Cloudflare.WorkersBindingKindArtifacts.coder.json(value)
                case .workersBindingKindAssets(let value): try Cloudflare.WorkersBindingKindAssets.coder.json(value)
                case .workersBindingKindBrowser(let value): try Cloudflare.WorkersBindingKindBrowser.coder.json(value)
                case .workersBindingKindD1(let value): try Cloudflare.WorkersBindingKindD1.coder.json(value)
                case .workersBindingKindDataBlob(let value): try Cloudflare.WorkersBindingKindDataBlob.coder.json(value)
                case .workersBindingKindDispatchNamespace(let value): try Cloudflare.WorkersBindingKindDispatchNamespace.coder.json(value)
                case .workersBindingKindDurableObjectNamespace(let value): try Cloudflare.WorkersBindingKindDurableObjectNamespace.coder.json(value)
                case .workersBindingKindHyperdrive(let value): try Cloudflare.WorkersBindingKindHyperdrive.coder.json(value)
                case .workersBindingKindInherit(let value): try Cloudflare.WorkersBindingKindInherit.coder.json(value)
                case .workersBindingKindImages(let value): try Cloudflare.WorkersBindingKindImages.coder.json(value)
                case .workersBindingKindJson(let value): try Cloudflare.WorkersBindingKindJson.coder.json(value)
                case .workersBindingKindKvNamespace(let value): try Cloudflare.WorkersBindingKindKvNamespace.coder.json(value)
                case .workersBindingKindMedia(let value): try Cloudflare.WorkersBindingKindMedia.coder.json(value)
                case .workersBindingKindMtlsCertificate(let value): try Cloudflare.WorkersBindingKindMtlsCertificate.coder.json(value)
                case .workersBindingKindPlainText(let value): try Cloudflare.WorkersBindingKindPlainText.coder.json(value)
                case .workersBindingKindPipelines(let value): try Cloudflare.WorkersBindingKindPipelines.coder.json(value)
                case .workersBindingKindK2(let value): try Cloudflare.WorkersBindingKindK2.coder.json(value)
                case .workersBindingKindQueue(let value): try Cloudflare.WorkersBindingKindQueue.coder.json(value)
                case .workersBindingKindRatelimit(let value): try Cloudflare.WorkersBindingKindRatelimit.coder.json(value)
                case .workersBindingKindR2Bucket(let value): try Cloudflare.WorkersBindingKindR2Bucket.coder.json(value)
                case .workersBindingKindSecretText(let value): try Cloudflare.WorkersBindingKindSecretText.coder.json(value)
                case .workersBindingKindSendEmail(let value): try Cloudflare.WorkersBindingKindSendEmail.coder.json(value)
                case .workersBindingKindService(let value): try Cloudflare.WorkersBindingKindService.coder.json(value)
                case .workersBindingKindTextBlob(let value): try Cloudflare.WorkersBindingKindTextBlob.coder.json(value)
                case .workersBindingKindVectorize(let value): try Cloudflare.WorkersBindingKindVectorize.coder.json(value)
                case .workersBindingKindVersionMetadata(let value): try Cloudflare.WorkersBindingKindVersionMetadata.coder.json(value)
                case .workersBindingKindSecretsStoreSecret(let value): try Cloudflare.WorkersBindingKindSecretsStoreSecret.coder.json(value)
                case .workersBindingKindFlagship(let value): try Cloudflare.WorkersBindingKindFlagship.coder.json(value)
                case .workersBindingKindSecretKey(let value): try Cloudflare.WorkersBindingKindSecretKey.coder.json(value)
                case .workersBindingKindWorkflow(let value): try Cloudflare.WorkersBindingKindWorkflow.coder.json(value)
                case .workersBindingKindWasmModule(let value): try Cloudflare.WorkersBindingKindWasmModule.coder.json(value)
                case .workersBindingKindVpcService(let value): try Cloudflare.WorkersBindingKindVpcService.coder.json(value)
                case .workersBindingKindVpcNetwork(let value): try Cloudflare.WorkersBindingKindVpcNetwork.coder.json(value)
                case .workersBindingKindWorkerLoader(let value): try Cloudflare.WorkersBindingKindWorkerLoader.coder.json(value)
                case .workersBindingKindOidcToken(let value): try Cloudflare.WorkersBindingKindOidcToken.coder.json(value)
                case .workersBindingKindFederatedCredential(let value): try Cloudflare.WorkersBindingKindFederatedCredential.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
