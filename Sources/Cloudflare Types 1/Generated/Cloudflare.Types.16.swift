public import Cloudflare_Namespace
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AaaAuditLogAction: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var result: String?
        public var time: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var type: String?

        public init(description: String? = nil, result: String? = nil, time: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, type: String? = nil) {
            self.description = description
            self.result = result
            self.time = time
            self.type = type
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AaaAuditLogRaw: Hashable, Sendable, JSON.Coded {
        public var cfRayId: String?
        public var method: String?
        public var statusCode: Int64?
        public var uri: String?
        public var userAgent: String?

        public init(cfRayId: String? = nil, method: String? = nil, statusCode: Int64? = nil, uri: String? = nil, userAgent: String? = nil) {
            self.cfRayId = cfRayId
            self.method = method
            self.statusCode = statusCode
            self.uri = uri
            self.userAgent = userAgent
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillSubsSchemasZone: Hashable, Sendable, JSON.Coded {
        public var name: String?

        public init(name: String? = nil) {
            self.name = name
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessGenericOauthConfig2: Hashable, Sendable, JSON.Coded {
        public var clientId: String?
        public var clientSecret: String?

        public init(clientId: String? = nil, clientSecret: String? = nil) {
            self.clientId = clientId
            self.clientSecret = clientSecret
        }
    }
}

extension Cloudflare.AccessGenericOauthConfig2: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "clientId": clientId as Any,
                "clientSecret": clientSecret.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiAuditContentSignal: Hashable, Sendable, JSON.Coded {
        @Named("ai-input")
        public var aiInput: Cloudflare.AiAuditContentSignal.AiInput?
        @Named("ai-train")
        public var aiTrain: Cloudflare.AiAuditContentSignal.AiTrain?
        public var search: Cloudflare.AiAuditContentSignal.Search?

        public init(aiInput: Cloudflare.AiAuditContentSignal.AiInput? = nil, aiTrain: Cloudflare.AiAuditContentSignal.AiTrain? = nil, search: Cloudflare.AiAuditContentSignal.Search? = nil) {
            self.aiInput = aiInput
            self.aiTrain = aiTrain
            self.search = search
        }
    }
}

extension Cloudflare.AiAuditContentSignal.AiInput {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "yes": .yes
            case "no": .no
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .yes: "yes"
        case .no: "no"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AiAuditContentSignal.AiTrain {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "yes": .yes
            case "no": .no
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .yes: "yes"
        case .no: "no"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AiAuditContentSignal.Search {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "yes": .yes
            case "no": .no
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .yes: "yes"
        case .no: "no"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AiAuditContentSignal {
    public enum AiInput: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case yes
        case no
        case other(String)
    }
}

extension Cloudflare.AiAuditContentSignal {
    public enum AiTrain: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case yes
        case no
        case other(String)
    }
}

extension Cloudflare.AiAuditContentSignal {
    public enum Search: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case yes
        case no
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiShieldOperationFeatureThresholds: Hashable, Sendable, JSON.Coded {
        public var thresholds: Cloudflare.ApiShieldOperationFeatureThresholds.Thresholds?

        public init(thresholds: Cloudflare.ApiShieldOperationFeatureThresholds.Thresholds? = nil) {
            self.thresholds = thresholds
        }
    }
}

extension Cloudflare.ApiShieldOperationFeatureThresholds {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Thresholds: Hashable, Sendable, JSON.Coded {
        public var authIdTokens: Int64?
        public var dataPoints: Int64?
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var p50: Int64?
        public var p90: Int64?
        public var p99: Int64?
        public var periodSeconds: Int64?
        public var requests: Int64?
        public var suggestedThreshold: Int64?

        public init(
            authIdTokens: Int64? = nil,
            dataPoints: Int64? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            p50: Int64? = nil,
            p90: Int64? = nil,
            p99: Int64? = nil,
            periodSeconds: Int64? = nil,
            requests: Int64? = nil,
            suggestedThreshold: Int64? = nil
        ) {
            self.authIdTokens = authIdTokens
            self.dataPoints = dataPoints
            self.lastUpdated = lastUpdated
            self.p50 = p50
            self.p90 = p90
            self.p99 = p99
            self.periodSeconds = periodSeconds
            self.requests = requests
            self.suggestedThreshold = suggestedThreshold
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiShieldOperationFeatureApiRouting: Hashable, Sendable, JSON.Coded {
        public var apiRouting: Cloudflare.ApiShieldOperationFeatureApiRouting.ApiRouting?

        public init(apiRouting: Cloudflare.ApiShieldOperationFeatureApiRouting.ApiRouting? = nil) {
            self.apiRouting = apiRouting
        }
    }
}

extension Cloudflare.ApiShieldOperationFeatureApiRouting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiRouting: Hashable, Sendable, JSON.Coded {
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var route: String?

        public init(lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, route: String? = nil) {
            self.lastUpdated = lastUpdated
            self.route = route
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiShieldOperationFeatureSchemaInfo: Hashable, Sendable, JSON.Coded {
        public var schemaInfo: Cloudflare.ApiShieldOperationFeatureSchemaInfo.SchemaInfo?

        public init(schemaInfo: Cloudflare.ApiShieldOperationFeatureSchemaInfo.SchemaInfo? = nil) {
            self.schemaInfo = schemaInfo
        }
    }
}

extension Cloudflare.ApiShieldOperationFeatureSchemaInfo.SchemaInfo.MitigationAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "log": .log
            case "block": .block
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .log: "log"
        case .block: "block"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ApiShieldOperationFeatureSchemaInfo.SchemaInfo {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActiveSchema: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var name: String?

        public init(createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, id: String? = nil, name: String? = nil) {
            self.createdAt = createdAt
            self.id = id
            self.name = name
        }
    }
}

extension Cloudflare.ApiShieldOperationFeatureSchemaInfo.SchemaInfo {
    public enum MitigationAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case log
        case block
        case other(String)
    }
}

extension Cloudflare.ApiShieldOperationFeatureSchemaInfo {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SchemaInfo: Hashable, Sendable, JSON.Coded {
        public var activeSchema: Cloudflare.ApiShieldOperationFeatureSchemaInfo.SchemaInfo.ActiveSchema?
        public var mitigationAction: Cloudflare.ApiShieldOperationFeatureSchemaInfo.SchemaInfo.MitigationAction?

        public init(
            activeSchema: Cloudflare.ApiShieldOperationFeatureSchemaInfo.SchemaInfo.ActiveSchema? = nil,
            mitigationAction: Cloudflare.ApiShieldOperationFeatureSchemaInfo.SchemaInfo.MitigationAction? = nil
        ) {
            self.activeSchema = activeSchema
            self.mitigationAction = mitigationAction
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiShieldOperationSchemaFragment: Hashable, Sendable, JSON.Coded {
        public var parameters: [JSON]?
        @Named("requestBody")
        public var requestBody: JSON?

        public init(parameters: [JSON]? = nil, requestBody: JSON? = nil) {
            self.parameters = parameters
            self.requestBody = requestBody
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiShieldOldSchemaUploadLogEvent: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var locations: [String]?
        public var message: String?

        public init(code: Int64, locations: [String]? = nil, message: String? = nil) {
            self.code = code
            self.locations = locations
            self.message = message
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillSubsPlanComponentValue: Hashable, Sendable, JSON.Coded {
        public var `default`: Double?
        public var name: Cloudflare.BillSubsPlanComponentValue.Name?
        public var unitPrice: Double?

        public init(default: Double? = nil, name: Cloudflare.BillSubsPlanComponentValue.Name? = nil, unitPrice: Double? = nil) {
            self.`default` = `default`
            self.name = name
            self.unitPrice = unitPrice
        }
    }
}

extension Cloudflare.BillSubsPlanComponentValue.Name {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "zones": .zones
            case "page_rules": .pageRules
            case "dedicated_certificates": .dedicatedCertificates
            case "dedicated_certificates_custom": .dedicatedCertificatesCustom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .zones: "zones"
        case .pageRules: "page_rules"
        case .dedicatedCertificates: "dedicated_certificates"
        case .dedicatedCertificatesCustom: "dedicated_certificates_custom"
        case .other(let value): value
        }
    }
}

extension Cloudflare.BillSubsPlanComponentValue {
    public enum Name: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case zones
        case pageRules
        case dedicatedCertificates
        case dedicatedCertificatesCustom
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BotManagementAiAgents: Hashable, Sendable, JSON.Coded {
        public var anthropicAgent: Cloudflare.BotManagementAiAgents.AnthropicAgent?
        public var googleAgent: Cloudflare.BotManagementAiAgents.GoogleAgent?
        public var instinct: Cloudflare.BotManagementAiAgents.Instinct?
        public var muse: Cloudflare.BotManagementAiAgents.Muse?
        public var openaiAgent: Cloudflare.BotManagementAiAgents.OpenaiAgent?

        public init(
            anthropicAgent: Cloudflare.BotManagementAiAgents.AnthropicAgent? = nil,
            googleAgent: Cloudflare.BotManagementAiAgents.GoogleAgent? = nil,
            instinct: Cloudflare.BotManagementAiAgents.Instinct? = nil,
            muse: Cloudflare.BotManagementAiAgents.Muse? = nil,
            openaiAgent: Cloudflare.BotManagementAiAgents.OpenaiAgent? = nil
        ) {
            self.anthropicAgent = anthropicAgent
            self.googleAgent = googleAgent
            self.instinct = instinct
            self.muse = muse
            self.openaiAgent = openaiAgent
        }
    }
}

extension Cloudflare.BotManagementAiAgents.AnthropicAgent {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "disabled": .disabled
            case "block": .block
            case "only_on_ad_pages": .onlyOnAdPages
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "disabled"
        case .block: "block"
        case .onlyOnAdPages: "only_on_ad_pages"
        case .other(let value): value
        }
    }
}

extension Cloudflare.BotManagementAiAgents.GoogleAgent {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "disabled": .disabled
            case "block": .block
            case "only_on_ad_pages": .onlyOnAdPages
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "disabled"
        case .block: "block"
        case .onlyOnAdPages: "only_on_ad_pages"
        case .other(let value): value
        }
    }
}

extension Cloudflare.BotManagementAiAgents.Instinct {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "disabled": .disabled
            case "block": .block
            case "only_on_ad_pages": .onlyOnAdPages
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "disabled"
        case .block: "block"
        case .onlyOnAdPages: "only_on_ad_pages"
        case .other(let value): value
        }
    }
}

extension Cloudflare.BotManagementAiAgents.Muse {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "disabled": .disabled
            case "block": .block
            case "only_on_ad_pages": .onlyOnAdPages
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "disabled"
        case .block: "block"
        case .onlyOnAdPages: "only_on_ad_pages"
        case .other(let value): value
        }
    }
}

extension Cloudflare.BotManagementAiAgents.OpenaiAgent {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "disabled": .disabled
            case "block": .block
            case "only_on_ad_pages": .onlyOnAdPages
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "disabled"
        case .block: "block"
        case .onlyOnAdPages: "only_on_ad_pages"
        case .other(let value): value
        }
    }
}

extension Cloudflare.BotManagementAiAgents {
    public enum AnthropicAgent: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case block
        case onlyOnAdPages
        case other(String)
    }
}

extension Cloudflare.BotManagementAiAgents {
    public enum GoogleAgent: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case block
        case onlyOnAdPages
        case other(String)
    }
}

extension Cloudflare.BotManagementAiAgents {
    public enum Instinct: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case block
        case onlyOnAdPages
        case other(String)
    }
}

extension Cloudflare.BotManagementAiAgents {
    public enum Muse: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case block
        case onlyOnAdPages
        case other(String)
    }
}

extension Cloudflare.BotManagementAiAgents {
    public enum OpenaiAgent: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case block
        case onlyOnAdPages
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiShieldSessionIdentifierSource: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: Cloudflare.ApiShieldSessionIdentifierSource.TypeValue

        public init(name: String, type: Cloudflare.ApiShieldSessionIdentifierSource.TypeValue) {
            self.name = name
            self.type = type
        }
    }
}

extension Cloudflare.ApiShieldSessionIdentifierSource.TypeValue {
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

extension Cloudflare.ApiShieldSessionIdentifierSource {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case header
        case cookie
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiShieldCredentialsJWTKeyOctResponse: Hashable, Sendable, JSON.Coded {
        public var kid: String
        public var alg: Cloudflare.ApiShieldCredentialsJWTKeyOctResponse.Alg
        public let kty: Cloudflare.ApiShieldCredentialsJWTKeyOctResponse.Kty

        public init(kid: String, alg: Cloudflare.ApiShieldCredentialsJWTKeyOctResponse.Alg) {
            self.kid = kid
            self.alg = alg
            self.kty = .oct
        }

        private init(kid: String, alg: Cloudflare.ApiShieldCredentialsJWTKeyOctResponse.Alg, kty: Cloudflare.ApiShieldCredentialsJWTKeyOctResponse.Kty) {
            self.kid = kid
            self.alg = alg
            self.kty = kty
        }
    }
}

extension Cloudflare.ApiShieldCredentialsJWTKeyOctResponse.Alg {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "HS256": .hs256
            case "HS384": .hs384
            case "HS512": .hs512
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .hs256: "HS256"
        case .hs384: "HS384"
        case .hs512: "HS512"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ApiShieldCredentialsJWTKeyOctResponse.Kty {
    public var description: String { rawValue }
}

extension Cloudflare.ApiShieldCredentialsJWTKeyOctResponse {
    public enum Alg: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hs256
        case hs384
        case hs512
        case other(String)
    }
}

extension Cloudflare.ApiShieldCredentialsJWTKeyOctResponse {
    public enum Kty: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oct
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessScimConfigAuthenticationHttpBasic: Hashable, Sendable, JSON.Coded {
        public var password: String
        public let scheme: Cloudflare.AccessScimConfigAuthenticationHttpBasic.Scheme
        public var user: String

        public init(password: String, user: String) {
            self.password = password
            self.user = user
            self.scheme = .httpbasic
        }

        private init(password: String, scheme: Cloudflare.AccessScimConfigAuthenticationHttpBasic.Scheme, user: String) {
            self.password = password
            self.scheme = scheme
            self.user = user
        }
    }
}

extension Cloudflare.AccessScimConfigAuthenticationHttpBasic.Scheme {
    public var description: String { rawValue }
}

extension Cloudflare.AccessScimConfigAuthenticationHttpBasic {
    public enum Scheme: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case httpbasic
    }
}

extension Cloudflare.AccessScimConfigAuthenticationHttpBasic: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "password": "hidden",
                "user": user as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessScimConfigAuthenticationOauthBearerToken: Hashable, Sendable, JSON.Coded {
        public let scheme: Cloudflare.AccessScimConfigAuthenticationOauthBearerToken.Scheme
        public var token: String

        public init(token: String) {
            self.token = token
            self.scheme = .oauthbearertoken
        }

        private init(scheme: Cloudflare.AccessScimConfigAuthenticationOauthBearerToken.Scheme, token: String) {
            self.scheme = scheme
            self.token = token
        }
    }
}

extension Cloudflare.AccessScimConfigAuthenticationOauthBearerToken.Scheme {
    public var description: String { rawValue }
}

extension Cloudflare.AccessScimConfigAuthenticationOauthBearerToken {
    public enum Scheme: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oauthbearertoken
    }
}

extension Cloudflare.AccessScimConfigAuthenticationOauthBearerToken: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "token": "hidden"
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessScimConfigAuthenticationOauth2: Hashable, Sendable, JSON.Coded {
        public var authorizationUrl: String
        public var clientId: String
        public var clientSecret: String
        public let scheme: Cloudflare.AccessScimConfigAuthenticationOauth2.Scheme
        public var tokenUrl: String
        public var scopes: [String]?

        public init(authorizationUrl: String, clientId: String, clientSecret: String, tokenUrl: String, scopes: [String]? = nil) {
            self.authorizationUrl = authorizationUrl
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.tokenUrl = tokenUrl
            self.scopes = scopes
            self.scheme = .oauth2
        }

        private init(authorizationUrl: String, clientId: String, clientSecret: String, scheme: Cloudflare.AccessScimConfigAuthenticationOauth2.Scheme, tokenUrl: String, scopes: [String]?) {
            self.authorizationUrl = authorizationUrl
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.scheme = scheme
            self.tokenUrl = tokenUrl
            self.scopes = scopes
        }
    }
}

extension Cloudflare.AccessScimConfigAuthenticationOauth2.Scheme {
    public var description: String { rawValue }
}

extension Cloudflare.AccessScimConfigAuthenticationOauth2 {
    public enum Scheme: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oauth2
    }
}

extension Cloudflare.AccessScimConfigAuthenticationOauth2: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "authorizationUrl": authorizationUrl as Any,
                "clientId": clientId as Any,
                "clientSecret": "hidden",
                "tokenUrl": tokenUrl as Any,
                "scopes": scopes as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessScimConfigAuthenticationAccessServiceToken: Hashable, Sendable, JSON.Coded {
        public var clientId: String
        public var clientSecret: String
        public let scheme: Cloudflare.AccessScimConfigAuthenticationAccessServiceToken.Scheme

        public init(clientId: String, clientSecret: String) {
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.scheme = .accessServiceToken
        }

        private init(clientId: String, clientSecret: String, scheme: Cloudflare.AccessScimConfigAuthenticationAccessServiceToken.Scheme) {
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.scheme = scheme
        }
    }
}

extension Cloudflare.AccessScimConfigAuthenticationAccessServiceToken.Scheme {
    public var description: String { rawValue }
}

extension Cloudflare.AccessScimConfigAuthenticationAccessServiceToken {
    public enum Scheme: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case accessServiceToken = "access_service_token"
    }
}

extension Cloudflare.AccessScimConfigAuthenticationAccessServiceToken: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "clientId": clientId as Any,
                "clientSecret": "hidden",
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalyticsSqlDatasetAvailability: Hashable, Sendable, JSON.Coded {
        public var scope: Cloudflare.AnalyticsSqlDatasetAvailability.Scope
        public var zone: String?

        public init(scope: Cloudflare.AnalyticsSqlDatasetAvailability.Scope, zone: String? = nil) {
            self.scope = scope
            self.zone = zone
        }
    }
}

extension Cloudflare.AnalyticsSqlDatasetAvailability.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "account": .account
            case "zone": .zone
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .account: "account"
        case .zone: "zone"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AnalyticsSqlDatasetAvailability {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case account
        case zone
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CcDurableObjectsConfigurationScriptAndClass: Hashable, Sendable, JSON.Coded {
        public var className: String
        public var scriptName: String

        public init(className: String, scriptName: String) {
            self.className = className
            self.scriptName = scriptName
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CcPlacementEvent: Hashable, Sendable, JSON.Coded {
        public var details: JSON
        public var id: String
        public var message: String
        public var name: Cloudflare.CcPlacementEvent.Name
        @Named("statusChange")
        public var statusChange: JSON
        public var time: String
        public var type: Cloudflare.CcPlacementEvent.TypeValue

        public init(details: JSON, id: String, message: String, name: Cloudflare.CcPlacementEvent.Name, statusChange: JSON, time: String, type: Cloudflare.CcPlacementEvent.TypeValue) {
            self.details = details
            self.id = id
            self.message = message
            self.name = name
            self.statusChange = statusChange
            self.time = time
            self.type = type
        }
    }
}

extension Cloudflare.CcPlacementEvent.Name {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SchedulerPlaced": .schedulerPlaced
            case "NetworkingIPAssigned": .networkingIpAssigned
            case "VMStarted": .vmStarted
            case "ImagePulled": .imagePulled
            case "ImagePullError": .imagePullError
            case "VMFailedToStart": .vmFailedToStart
            case "NetworkingIPAssignmentFailed": .networkingIpAssignmentFailed
            case "VMRunning": .vmRunning
            case "VMStopping": .vmStopping
            case "VMStopped": .vmStopped
            case "VMFailed": .vmFailed
            case "RuntimeStartFailed": .runtimeStartFailed
            case "SSHStarted": .sshStarted
            case "ServiceHealthUpdates": .serviceHealthUpdates
            case "CheckUpdate": .checkUpdate
            case "DurableObjectConnected": .durableObjectConnected
            case "ContainerStarted": .containerStarted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .schedulerPlaced: "SchedulerPlaced"
        case .networkingIpAssigned: "NetworkingIPAssigned"
        case .vmStarted: "VMStarted"
        case .imagePulled: "ImagePulled"
        case .imagePullError: "ImagePullError"
        case .vmFailedToStart: "VMFailedToStart"
        case .networkingIpAssignmentFailed: "NetworkingIPAssignmentFailed"
        case .vmRunning: "VMRunning"
        case .vmStopping: "VMStopping"
        case .vmStopped: "VMStopped"
        case .vmFailed: "VMFailed"
        case .runtimeStartFailed: "RuntimeStartFailed"
        case .sshStarted: "SSHStarted"
        case .serviceHealthUpdates: "ServiceHealthUpdates"
        case .checkUpdate: "CheckUpdate"
        case .durableObjectConnected: "DurableObjectConnected"
        case .containerStarted: "ContainerStarted"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CcPlacementEvent.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Info": .info
            case "Error": .error
            case "Warn": .warn
            case "UserError": .userError
            case "SystemError": .systemError
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .info: "Info"
        case .error: "Error"
        case .warn: "Warn"
        case .userError: "UserError"
        case .systemError: "SystemError"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CcPlacementEvent {
    public enum Name: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case schedulerPlaced
        case networkingIpAssigned
        case vmStarted
        case imagePulled
        case imagePullError
        case vmFailedToStart
        case networkingIpAssignmentFailed
        case vmRunning
        case vmStopping
        case vmStopped
        case vmFailed
        case runtimeStartFailed
        case sshStarted
        case serviceHealthUpdates
        case checkUpdate
        case durableObjectConnected
        case containerStarted
        case other(String)
    }
}

extension Cloudflare.CcPlacementEvent {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case info
        case error
        case warn
        case userError
        case systemError
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessScimConfigAuthenticationOauthBearerToken2: Hashable, Sendable, JSON.Coded {
        public let scheme: Cloudflare.AccessScimConfigAuthenticationOauthBearerToken2.Scheme
        public var token: String

        public init(token: String) {
            self.token = token
            self.scheme = .oauthbearertoken
        }

        private init(scheme: Cloudflare.AccessScimConfigAuthenticationOauthBearerToken2.Scheme, token: String) {
            self.scheme = scheme
            self.token = token
        }
    }
}

extension Cloudflare.AccessScimConfigAuthenticationOauthBearerToken2.Scheme {
    public var description: String { rawValue }
}

extension Cloudflare.AccessScimConfigAuthenticationOauthBearerToken2 {
    public enum Scheme: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oauthbearertoken
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiShieldParameterSchemasDefinition: Hashable, Sendable, JSON.Coded {
        public var parameters: [JSON]?
        public var responses: JSON?

        public init(parameters: [JSON]? = nil, responses: JSON? = nil) {
            self.parameters = parameters
            self.responses = responses
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiShieldConfidenceIntervalsBounds: Hashable, Sendable, JSON.Coded {
        public var lower: Double?
        public var upper: Double?

        public init(lower: Double? = nil, upper: Double? = nil) {
            self.lower = lower
            self.upper = upper
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessSshCapabilities: Hashable, Sendable, JSON.Coded {
        public var exec: Bool?
        public var localPortForwarding: Bool?
        public var sftp: Bool?
        public var shell: Bool?

        public init(exec: Bool? = nil, localPortForwarding: Bool? = nil, sftp: Bool? = nil, shell: Bool? = nil) {
            self.exec = exec
            self.localPortForwarding = localPortForwarding
            self.sftp = sftp
            self.shell = shell
        }
    }
}
