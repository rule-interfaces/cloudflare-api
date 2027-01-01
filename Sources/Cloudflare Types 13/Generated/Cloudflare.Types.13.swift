public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_11
public import Cloudflare_Types_12
public import Cloudflare_Types_3
public import Cloudflare_Types_6
public import Cloudflare_Types_7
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
    public struct DnsRecordsDnsResponseBatch: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.DnsRecordsDnsResponseBatch.Success
        public var result: Cloudflare.DnsRecordsDnsResponseBatchObject?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.DnsRecordsDnsResponseBatchObject? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.DnsRecordsDnsResponseBatch.Success, result: Cloudflare.DnsRecordsDnsResponseBatchObject?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.DnsRecordsDnsResponseBatch.Success {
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

extension Cloudflare.DnsRecordsDnsResponseBatch {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    public enum DnsRecordsDnsRecordScanBatchAccept: Hashable, Sendable, JSON.Coded {
        indirect case dnsRecordsDnsRecordWithoutData(Cloudflare.DnsRecordsDnsRecordWithoutData)
        indirect case dnsRecordsDnsRecordWithData(Cloudflare.DnsRecordsDnsRecordWithData)
        case other(JSON)
    }
}

extension Cloudflare.DnsRecordsDnsRecordScanBatchAccept {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .dnsRecordsDnsRecordWithoutData(try Cloudflare.DnsRecordsDnsRecordWithoutData.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .dnsRecordsDnsRecordWithData(try Cloudflare.DnsRecordsDnsRecordWithData.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .dnsRecordsDnsRecordWithoutData(let value): try Cloudflare.DnsRecordsDnsRecordWithoutData.coder.json(value)
                case .dnsRecordsDnsRecordWithData(let value): try Cloudflare.DnsRecordsDnsRecordWithData.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsRecordsDnsResponseReviewScan: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.DnsRecordsDnsResponseReviewScan.Success
        public var result: Cloudflare.DnsRecordsDnsResponseReviewScanObject?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.DnsRecordsDnsResponseReviewScanObject? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.DnsRecordsDnsResponseReviewScan.Success,
            result: Cloudflare.DnsRecordsDnsResponseReviewScanObject?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.DnsRecordsDnsResponseReviewScan.Success {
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

extension Cloudflare.DnsRecordsDnsResponseReviewScan {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    public enum DnsRecordsDnsRecordPost: Hashable, Sendable, JSON.Coded {
        indirect case dnsRecordsDnsRecordWithoutData(Cloudflare.DnsRecordsDnsRecordWithoutData)
        indirect case dnsRecordsDnsRecordWithData(Cloudflare.DnsRecordsDnsRecordWithData)
        case other(JSON)
    }
}

extension Cloudflare.DnsRecordsDnsRecordPost {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .dnsRecordsDnsRecordWithoutData(try Cloudflare.DnsRecordsDnsRecordWithoutData.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .dnsRecordsDnsRecordWithData(try Cloudflare.DnsRecordsDnsRecordWithData.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .dnsRecordsDnsRecordWithoutData(let value): try Cloudflare.DnsRecordsDnsRecordWithoutData.coder.json(value)
                case .dnsRecordsDnsRecordWithData(let value): try Cloudflare.DnsRecordsDnsRecordWithData.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    public enum DnsRecordsDnsRecordPatch: Hashable, Sendable, JSON.Coded {
        indirect case dnsRecordsDnsRecordWithoutData(Cloudflare.DnsRecordsDnsRecordWithoutData)
        indirect case dnsRecordsDnsRecordWithData(Cloudflare.DnsRecordsDnsRecordWithData)
        case other(JSON)
    }
}

extension Cloudflare.DnsRecordsDnsRecordPatch {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .dnsRecordsDnsRecordWithoutData(try Cloudflare.DnsRecordsDnsRecordWithoutData.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .dnsRecordsDnsRecordWithData(try Cloudflare.DnsRecordsDnsRecordWithData.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .dnsRecordsDnsRecordWithoutData(let value): try Cloudflare.DnsRecordsDnsRecordWithoutData.coder.json(value)
                case .dnsRecordsDnsRecordWithData(let value): try Cloudflare.DnsRecordsDnsRecordWithData.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsSettingsDnsResponseSingle2: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.DnsSettingsDnsResponseSingle2.Success
        public var result: Cloudflare.DnsSettingsDnsSettingsZoneResponse

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.DnsSettingsDnsSettingsZoneResponse) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.DnsSettingsDnsResponseSingle2.Success, result: Cloudflare.DnsSettingsDnsSettingsZoneResponse) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.DnsSettingsDnsResponseSingle2.Success {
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

extension Cloudflare.DnsSettingsDnsResponseSingle2 {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnssecDnssecZskResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.DnssecDnssecZskResponseCollection.Success
        public var result: [Cloudflare.DnssecDnssecZsk]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.DnssecDnssecZsk]? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.DnssecDnssecZskResponseCollection.Success, result: [Cloudflare.DnssecDnssecZsk]?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.DnssecDnssecZskResponseCollection.Success {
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

extension Cloudflare.DnssecDnssecZskResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KaminoEnvironmentsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.KaminoMessage]
        public var messages: [Cloudflare.KaminoMessage]
        public var result: Cloudflare.KaminoEnvironmentsResult
        public var success: Bool

        public init(errors: [Cloudflare.KaminoMessage], messages: [Cloudflare.KaminoMessage], result: Cloudflare.KaminoEnvironmentsResult, success: Bool) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FraudFraudSettingsResponseBody: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.FraudFraudSettingsResponseBody.Success
        public var result: Cloudflare.FraudFraudSettings?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.FraudFraudSettings? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.FraudFraudSettingsResponseBody.Success, result: Cloudflare.FraudFraudSettings?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.FraudFraudSettingsResponseBody.Success {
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

extension Cloudflare.FraudFraudSettingsResponseBody {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZarazZarazConfigResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public var success: Bool
        public var result: Cloudflare.ZarazZarazConfigReturn

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Bool, result: Cloudflare.ZarazZarazConfigReturn) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZarazZarazConfigHistoryResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public var success: Bool
        public var result: [String: Cloudflare.ZarazZarazConfigHistoryResponse.Result]

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Bool, result: [String: Cloudflare.ZarazZarazConfigHistoryResponse.Result]) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.ZarazZarazConfigHistoryResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Int64
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("userId")
        public var userId: String
        public var config: Cloudflare.ZarazZarazConfigReturn

        @inline(never)
        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Int64,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            userId: String,
            config: Cloudflare.ZarazZarazConfigReturn
        ) {
            self.createdAt = createdAt
            self.id = id
            self.updatedAt = updatedAt
            self.userId = userId
            self.config = config
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservatoryAvailabilitiesResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]
        public var messages: [Cloudflare.ImagesMessages2]
        public var success: Bool
        public var result: Cloudflare.ObservatoryAvailabilities?

        public init(errors: [Cloudflare.ImagesMessages2], messages: [Cloudflare.ImagesMessages2], success: Bool, result: Cloudflare.ObservatoryAvailabilities? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiShieldTokenConfiguration: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var credentials: Cloudflare.ApiShieldCredentials
        public var description: String
        public var id: String
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var title: String
        public var tokenSources: [Cloudflare.ApiShieldTokenConfiguration.TokenSources]
        public let tokenType: Cloudflare.ApiShieldTokenConfiguration.TokenType

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            credentials: Cloudflare.ApiShieldCredentials,
            description: String,
            id: String,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            title: String,
            tokenSources: [Cloudflare.ApiShieldTokenConfiguration.TokenSources]
        ) {
            self.createdAt = createdAt
            self.credentials = credentials
            self.description = description
            self.id = id
            self.lastUpdated = lastUpdated
            self.title = title
            self.tokenSources = tokenSources
            self.tokenType = .jwt
        }

        private init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            credentials: Cloudflare.ApiShieldCredentials,
            description: String,
            id: String,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            title: String,
            tokenSources: [Cloudflare.ApiShieldTokenConfiguration.TokenSources],
            tokenType: Cloudflare.ApiShieldTokenConfiguration.TokenType
        ) {
            self.createdAt = createdAt
            self.credentials = credentials
            self.description = description
            self.id = id
            self.lastUpdated = lastUpdated
            self.title = title
            self.tokenSources = tokenSources
            self.tokenType = tokenType
        }
    }
}

extension Cloudflare.ApiShieldTokenConfiguration.TokenSources {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .apiShieldHeader(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .apiShieldCookie(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .apiShieldHeader(let value): try String.coder.json(value)
                case .apiShieldCookie(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.ApiShieldTokenConfiguration.TokenType {
    public var description: String { rawValue }
}

extension Cloudflare.ApiShieldTokenConfiguration {
    public enum TokenSources: Hashable, Sendable, JSON.Coded {
        indirect case apiShieldHeader(String)
        indirect case apiShieldCookie(String)
        case other(JSON)
    }
}

extension Cloudflare.ApiShieldTokenConfiguration {
    public enum TokenType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case jwt = "JWT"
    }
}

extension Cloudflare {
    public enum AccessAppPolicyResult: Hashable, Sendable, JSON.Coded {
        indirect case accessAppPolicyResponse(Cloudflare.AccessAppPolicyResponse)
        indirect case accessInfraPolicyResp(Cloudflare.AccessInfraPolicyResp)
        case other(JSON)
    }
}

extension Cloudflare.AccessAppPolicyResult {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .accessAppPolicyResponse(try Cloudflare.AccessAppPolicyResponse.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .accessInfraPolicyResp(try Cloudflare.AccessInfraPolicyResp.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .accessAppPolicyResponse(let value): try Cloudflare.AccessAppPolicyResponse.coder.json(value)
                case .accessInfraPolicyResp(let value): try Cloudflare.AccessInfraPolicyResp.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessReusablePolicyResp: Hashable, Sendable, JSON.Coded {
        public var approvalGroups: [Cloudflare.AccessApprovalGroup]?
        public var approvalRequired: Bool?
        public var connectionRules: Cloudflare.AccessConnectionRules?
        public var isolationRequired: Bool?
        public var mfaConfig: Cloudflare.AccessMfaConfig?
        public var purposeJustificationPrompt: String?
        public var purposeJustificationRequired: Bool?
        public var sessionDuration: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var decision: Cloudflare.AccessReusablePolicyResp.Decision?
        public var exclude: [Cloudflare.AccessRule]?
        public var id: String?
        public var include: [Cloudflare.AccessRule]?
        public var name: String?
        public var policyResolutionAccountId: String?
        public var require: [Cloudflare.AccessRule]?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var accountId: String?
        public var appCount: Int64?
        public var reusable: Bool?

        public init(
            approvalGroups: [Cloudflare.AccessApprovalGroup]? = nil,
            approvalRequired: Bool? = nil,
            connectionRules: Cloudflare.AccessConnectionRules? = nil,
            isolationRequired: Bool? = nil,
            mfaConfig: Cloudflare.AccessMfaConfig? = nil,
            purposeJustificationPrompt: String? = nil,
            purposeJustificationRequired: Bool? = nil,
            sessionDuration: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            decision: Cloudflare.AccessReusablePolicyResp.Decision? = nil,
            exclude: [Cloudflare.AccessRule]? = nil,
            id: String? = nil,
            include: [Cloudflare.AccessRule]? = nil,
            name: String? = nil,
            policyResolutionAccountId: String? = nil,
            require: [Cloudflare.AccessRule]? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            accountId: String? = nil,
            appCount: Int64? = nil,
            reusable: Bool? = nil
        ) {
            self.approvalGroups = approvalGroups
            self.approvalRequired = approvalRequired
            self.connectionRules = connectionRules
            self.isolationRequired = isolationRequired
            self.mfaConfig = mfaConfig
            self.purposeJustificationPrompt = purposeJustificationPrompt
            self.purposeJustificationRequired = purposeJustificationRequired
            self.sessionDuration = sessionDuration
            self.createdAt = createdAt
            self.decision = decision
            self.exclude = exclude
            self.id = id
            self.include = include
            self.name = name
            self.policyResolutionAccountId = policyResolutionAccountId
            self.require = require
            self.updatedAt = updatedAt
            self.accountId = accountId
            self.appCount = appCount
            self.reusable = reusable
        }
    }
}

extension Cloudflare.AccessReusablePolicyResp.Decision {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "deny": .deny
            case "non_identity": .nonIdentity
            case "bypass": .bypass
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .deny: "deny"
        case .nonIdentity: "non_identity"
        case .bypass: "bypass"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessReusablePolicyResp {
    public enum Decision: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case deny
        case nonIdentity
        case bypass
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InfraHttpServiceConfig: Hashable, Sendable, JSON.Coded {
        public var host: Cloudflare.InfraServiceHost
        public var name: String
        public var type: Cloudflare.InfraHttpServiceConfig.TypeValue
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var serviceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var tlsSettings: Cloudflare.InfraHttpServiceConfig.TlsSettings?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var httpPort: Int32?
        public var httpsPort: Int32?

        public init(
            host: Cloudflare.InfraServiceHost,
            name: String,
            type: Cloudflare.InfraHttpServiceConfig.TypeValue,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            serviceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            tlsSettings: Cloudflare.InfraHttpServiceConfig.TlsSettings? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            httpPort: Int32? = nil,
            httpsPort: Int32? = nil
        ) {
            self.host = host
            self.name = name
            self.type = type
            self.createdAt = createdAt
            self.serviceId = serviceId
            self.tlsSettings = tlsSettings
            self.updatedAt = updatedAt
            self.httpPort = httpPort
            self.httpsPort = httpsPort
        }
    }
}

extension Cloudflare.InfraHttpServiceConfig.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "tcp": .tcp
            case "http": .http
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .tcp: "tcp"
        case .http: "http"
        case .other(let value): value
        }
    }
}

extension Cloudflare.InfraHttpServiceConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TlsSettings: Hashable, Sendable, JSON.Coded {
        public var certVerificationMode: String
        public var certificateAuthority: String?
        public var clientCertificate: String?

        public init(certVerificationMode: String, certificateAuthority: String? = nil, clientCertificate: String? = nil) {
            self.certVerificationMode = certVerificationMode
            self.certificateAuthority = certificateAuthority
            self.clientCertificate = clientCertificate
        }
    }
}

extension Cloudflare.InfraHttpServiceConfig {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tcp
        case http
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InfraTcpServiceConfig: Hashable, Sendable, JSON.Coded {
        public var host: Cloudflare.InfraServiceHost
        public var name: String
        public var type: Cloudflare.InfraTcpServiceConfig.TypeValue
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var serviceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var tlsSettings: Cloudflare.InfraTcpServiceConfig.TlsSettings?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var appProtocol: Cloudflare.InfraTcpServiceConfig.AppProtocol?
        public var tcpPort: Int32?

        public init(
            host: Cloudflare.InfraServiceHost,
            name: String,
            type: Cloudflare.InfraTcpServiceConfig.TypeValue,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            serviceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            tlsSettings: Cloudflare.InfraTcpServiceConfig.TlsSettings? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            appProtocol: Cloudflare.InfraTcpServiceConfig.AppProtocol? = nil,
            tcpPort: Int32? = nil
        ) {
            self.host = host
            self.name = name
            self.type = type
            self.createdAt = createdAt
            self.serviceId = serviceId
            self.tlsSettings = tlsSettings
            self.updatedAt = updatedAt
            self.appProtocol = appProtocol
            self.tcpPort = tcpPort
        }
    }
}

extension Cloudflare.InfraTcpServiceConfig.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "tcp": .tcp
            case "http": .http
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .tcp: "tcp"
        case .http: "http"
        case .other(let value): value
        }
    }
}

extension Cloudflare.InfraTcpServiceConfig.AppProtocol {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "postgresql": .postgresql
            case "mysql": .mysql
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .postgresql: "postgresql"
        case .mysql: "mysql"
        case .other(let value): value
        }
    }
}

extension Cloudflare.InfraTcpServiceConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TlsSettings: Hashable, Sendable, JSON.Coded {
        public var certVerificationMode: String
        public var certificateAuthority: String?
        public var clientCertificate: String?

        public init(certVerificationMode: String, certificateAuthority: String? = nil, clientCertificate: String? = nil) {
            self.certVerificationMode = certVerificationMode
            self.certificateAuthority = certificateAuthority
            self.clientCertificate = clientCertificate
        }
    }
}

extension Cloudflare.InfraTcpServiceConfig {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tcp
        case http
        case other(String)
    }
}

extension Cloudflare.InfraTcpServiceConfig {
    public enum AppProtocol: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case postgresql
        case mysql
        case other(String)
    }
}
