public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_4
public import Cloudflare_Types_5
public import Cloudflare_Types_6
public import Cloudflare_Types_7
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessActiveSessionResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AccessActiveSessionResponse.Success
        public var result: Cloudflare.AccessActiveSessionResponse.Result?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.AccessActiveSessionResponse.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.AccessActiveSessionResponse.Success, result: Cloudflare.AccessActiveSessionResponse.Result?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.AccessActiveSessionResponse.Success {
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

extension Cloudflare.AccessActiveSessionResponse.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MtlsAuth: Hashable, Sendable, JSON.Coded {
        public var authStatus: String?
        public var certIssuerDn: String?
        public var certIssuerSki: String?
        public var certPresented: Bool?
        public var certSerial: String?

        public init(authStatus: String? = nil, certIssuerDn: String? = nil, certIssuerSki: String? = nil, certPresented: Bool? = nil, certSerial: String? = nil) {
            self.authStatus = authStatus
            self.certIssuerDn = certIssuerDn
            self.certIssuerSki = certIssuerSki
            self.certPresented = certPresented
            self.certSerial = certSerial
        }
    }
}

extension Cloudflare.AccessActiveSessionResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.AccessActiveSessionResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var accountId: String?
        public var authStatus: String?
        public var commonName: String?
        @Named("devicePosture")
        public var devicePosture: [String: Cloudflare.AccessDevicePostureRule2]?
        public var deviceId: String?
        public var deviceSessions: [String: Cloudflare.AccessDeviceSession]?
        public var email: String?
        public var geo: Cloudflare.AccessGeo?
        public var iat: Double?
        public var idp: Cloudflare.Resource?
        public var ip: String?
        public var isGateway: Bool?
        public var isWarp: Bool?
        public var mtlsAuth: Cloudflare.AccessActiveSessionResponse.Result.MtlsAuth?
        public var serviceTokenId: String?
        public var serviceTokenStatus: Bool?
        public var userUuid: String?
        public var version: Double?
        @Named("isActive")
        public var isActive: Bool?

        public init(
            accountId: String? = nil,
            authStatus: String? = nil,
            commonName: String? = nil,
            devicePosture: [String: Cloudflare.AccessDevicePostureRule2]? = nil,
            deviceId: String? = nil,
            deviceSessions: [String: Cloudflare.AccessDeviceSession]? = nil,
            email: String? = nil,
            geo: Cloudflare.AccessGeo? = nil,
            iat: Double? = nil,
            idp: Cloudflare.Resource? = nil,
            ip: String? = nil,
            isGateway: Bool? = nil,
            isWarp: Bool? = nil,
            mtlsAuth: Cloudflare.AccessActiveSessionResponse.Result.MtlsAuth? = nil,
            serviceTokenId: String? = nil,
            serviceTokenStatus: Bool? = nil,
            userUuid: String? = nil,
            version: Double? = nil,
            isActive: Bool? = nil
        ) {
            self.accountId = accountId
            self.authStatus = authStatus
            self.commonName = commonName
            self.devicePosture = devicePosture
            self.deviceId = deviceId
            self.deviceSessions = deviceSessions
            self.email = email
            self.geo = geo
            self.iat = iat
            self.idp = idp
            self.ip = ip
            self.isGateway = isGateway
            self.isWarp = isWarp
            self.mtlsAuth = mtlsAuth
            self.serviceTokenId = serviceTokenId
            self.serviceTokenStatus = serviceTokenStatus
            self.userUuid = userUuid
            self.version = version
            self.isActive = isActive
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessFailedLoginResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AccessFailedLoginResponse.Success
        public var resultInfo: Cloudflare.ResultInfo?
        public var result: [Cloudflare.AccessFailedLoginResponse.Result]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.ResultInfo? = nil, result: [Cloudflare.AccessFailedLoginResponse.Result]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.AccessFailedLoginResponse.Success,
            resultInfo: Cloudflare.ResultInfo?,
            result: [Cloudflare.AccessFailedLoginResponse.Result]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.AccessFailedLoginResponse.Success {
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

extension Cloudflare.AccessFailedLoginResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.AccessFailedLoginResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var expiration: Int64?
        public var metadata: JSON?

        public init(expiration: Int64? = nil, metadata: JSON? = nil) {
            self.expiration = expiration
            self.metadata = metadata
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessLastSeenIdentityResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AccessLastSeenIdentityResponse.Success
        public var result: Cloudflare.AccessLastSeenIdentityResponse.Result?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.AccessLastSeenIdentityResponse.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.AccessLastSeenIdentityResponse.Success,
            result: Cloudflare.AccessLastSeenIdentityResponse.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.AccessLastSeenIdentityResponse.Success {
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

extension Cloudflare.AccessLastSeenIdentityResponse.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MtlsAuth: Hashable, Sendable, JSON.Coded {
        public var authStatus: String?
        public var certIssuerDn: String?
        public var certIssuerSki: String?
        public var certPresented: Bool?
        public var certSerial: String?

        public init(authStatus: String? = nil, certIssuerDn: String? = nil, certIssuerSki: String? = nil, certPresented: Bool? = nil, certSerial: String? = nil) {
            self.authStatus = authStatus
            self.certIssuerDn = certIssuerDn
            self.certIssuerSki = certIssuerSki
            self.certPresented = certPresented
            self.certSerial = certSerial
        }
    }
}

extension Cloudflare.AccessLastSeenIdentityResponse.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Passkeys: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var lastUsedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?

        public init(createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, id: String? = nil, lastUsedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, name: String? = nil) {
            self.createdAt = createdAt
            self.id = id
            self.lastUsedAt = lastUsedAt
            self.name = name
        }
    }
}

extension Cloudflare.AccessLastSeenIdentityResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.AccessLastSeenIdentityResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var accountId: String?
        public var authStatus: String?
        public var commonName: String?
        @Named("devicePosture")
        public var devicePosture: [String: Cloudflare.AccessDevicePostureRule2]?
        public var deviceId: String?
        public var deviceSessions: [String: Cloudflare.AccessDeviceSession]?
        public var email: String?
        public var geo: Cloudflare.AccessGeo?
        public var iat: Double?
        public var idp: Cloudflare.Resource?
        public var ip: String?
        public var isGateway: Bool?
        public var isWarp: Bool?
        public var mtlsAuth: Cloudflare.AccessLastSeenIdentityResponse.Result.MtlsAuth?
        public var serviceTokenId: String?
        public var serviceTokenStatus: Bool?
        public var userUuid: String?
        public var version: Double?
        public var passkeys: [Cloudflare.AccessLastSeenIdentityResponse.Result.Passkeys]?

        public init(
            accountId: String? = nil,
            authStatus: String? = nil,
            commonName: String? = nil,
            devicePosture: [String: Cloudflare.AccessDevicePostureRule2]? = nil,
            deviceId: String? = nil,
            deviceSessions: [String: Cloudflare.AccessDeviceSession]? = nil,
            email: String? = nil,
            geo: Cloudflare.AccessGeo? = nil,
            iat: Double? = nil,
            idp: Cloudflare.Resource? = nil,
            ip: String? = nil,
            isGateway: Bool? = nil,
            isWarp: Bool? = nil,
            mtlsAuth: Cloudflare.AccessLastSeenIdentityResponse.Result.MtlsAuth? = nil,
            serviceTokenId: String? = nil,
            serviceTokenStatus: Bool? = nil,
            userUuid: String? = nil,
            version: Double? = nil,
            passkeys: [Cloudflare.AccessLastSeenIdentityResponse.Result.Passkeys]? = nil
        ) {
            self.accountId = accountId
            self.authStatus = authStatus
            self.commonName = commonName
            self.devicePosture = devicePosture
            self.deviceId = deviceId
            self.deviceSessions = deviceSessions
            self.email = email
            self.geo = geo
            self.iat = iat
            self.idp = idp
            self.ip = ip
            self.isGateway = isGateway
            self.isWarp = isWarp
            self.mtlsAuth = mtlsAuth
            self.serviceTokenId = serviceTokenId
            self.serviceTokenStatus = serviceTokenStatus
            self.userUuid = userUuid
            self.version = version
            self.passkeys = passkeys
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessDeleteAuthenticatorResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AccessDeleteAuthenticatorResponse.Success
        public var result: JSON?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: JSON? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.AccessDeleteAuthenticatorResponse.Success, result: JSON?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.AccessDeleteAuthenticatorResponse.Success {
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

extension Cloudflare.AccessDeleteAuthenticatorResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessDeleteUserResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AccessDeleteUserResponse.Success
        public var result: JSON?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: JSON? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.AccessDeleteUserResponse.Success, result: JSON?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.AccessDeleteUserResponse.Success {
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

extension Cloudflare.AccessDeleteUserResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AaaWebhooksComponentsSchemasResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.AaaWebhooksComponentsSchemasResponseCollection.Errors]
        public var messages: [Cloudflare.AaaWebhooksComponentsSchemasResponseCollection.Messages]
        public let success: Cloudflare.AaaWebhooksComponentsSchemasResponseCollection.Success
        public var result: [Cloudflare.AaaWebhooks]?

        public init(
            errors: [Cloudflare.AaaWebhooksComponentsSchemasResponseCollection.Errors],
            messages: [Cloudflare.AaaWebhooksComponentsSchemasResponseCollection.Messages],
            result: [Cloudflare.AaaWebhooks]? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.AaaWebhooksComponentsSchemasResponseCollection.Errors],
            messages: [Cloudflare.AaaWebhooksComponentsSchemasResponseCollection.Messages],
            success: Cloudflare.AaaWebhooksComponentsSchemasResponseCollection.Success,
            result: [Cloudflare.AaaWebhooks]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.AaaWebhooksComponentsSchemasResponseCollection.Success {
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

extension Cloudflare.AaaWebhooksComponentsSchemasResponseCollection {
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

extension Cloudflare.AaaWebhooksComponentsSchemasResponseCollection {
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

extension Cloudflare.AaaWebhooksComponentsSchemasResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AaaSchemasSingleResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.AaaSchemasSingleResponse.Errors]
        public var messages: [Cloudflare.AaaSchemasSingleResponse.Messages]
        public let success: Cloudflare.AaaSchemasSingleResponse.Success
        public var result: Cloudflare.AaaWebhooks?

        public init(errors: [Cloudflare.AaaSchemasSingleResponse.Errors], messages: [Cloudflare.AaaSchemasSingleResponse.Messages], result: Cloudflare.AaaWebhooks? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.AaaSchemasSingleResponse.Errors],
            messages: [Cloudflare.AaaSchemasSingleResponse.Messages],
            success: Cloudflare.AaaSchemasSingleResponse.Success,
            result: Cloudflare.AaaWebhooks?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.AaaSchemasSingleResponse.Success {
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

extension Cloudflare.AaaSchemasSingleResponse {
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

extension Cloudflare.AaaSchemasSingleResponse {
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

extension Cloudflare.AaaSchemasSingleResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    public enum AaaAuditLogsResponseCollection: Hashable, Sendable, JSON.Coded {
        indirect case result(Cloudflare.AaaAuditLogsResponseCollection.Result)
        indirect case aaaApiResponseCommon(Cloudflare.AaaApiResponseCommon)
        case other(JSON)
    }
}

extension Cloudflare.AaaAuditLogsResponseCollection {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["success"] == .bool(true) { return .aaaApiResponseCommon(try Cloudflare.AaaApiResponseCommon.coder.parse(json: json)) }
                if json.isObject { return .result(try Cloudflare.AaaAuditLogsResponseCollection.Result.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .result(let value): try Cloudflare.AaaAuditLogsResponseCollection.Result.coder.json(value)
                case .aaaApiResponseCommon(let value): try Cloudflare.AaaApiResponseCommon.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.AaaAuditLogsResponseCollection {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]?
        public var messages: [Cloudflare.CodedMessage]?
        public var result: [Cloudflare.AaaAuditLogs]?
        public var success: Bool?

        public init(errors: [Cloudflare.CodedMessage]? = nil, messages: [Cloudflare.CodedMessage]? = nil, result: [Cloudflare.AaaAuditLogs]? = nil, success: Bool? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageAnalyticsBillingUsageResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.UsageAnalyticsApiError]
        public var result: [Cloudflare.UsageAnalyticsBillingUsageDataPoint]
        public var success: Bool
        public var messages: [Cloudflare.UsageAnalyticsApiMessage]?

        public init(errors: [Cloudflare.UsageAnalyticsApiError], result: [Cloudflare.UsageAnalyticsBillingUsageDataPoint], success: Bool, messages: [Cloudflare.UsageAnalyticsApiMessage]? = nil) {
            self.errors = errors
            self.result = result
            self.success = success
            self.messages = messages
        }
    }
}
