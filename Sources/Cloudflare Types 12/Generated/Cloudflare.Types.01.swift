public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_6
public import Cloudflare_Types_7
public import Cloudflare_Types_8
public import Cloudflare_Types_9
public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AccessResponseCollection.Success
        public var resultInfo: Cloudflare.ResultInfo?
        public var result: [Cloudflare.AccessResponseCollection.Result]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.ResultInfo? = nil, result: [Cloudflare.AccessResponseCollection.Result]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.AccessResponseCollection.Success,
            resultInfo: Cloudflare.ResultInfo?,
            result: [Cloudflare.AccessResponseCollection.Result]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.AccessResponseCollection.Success {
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

extension Cloudflare.AccessResponseCollection.Result {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("duo") { return .accessDuo(try Cloudflare.AccessDuo.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("onetimepin") { return .accessOnetimepin(try Cloudflare.AccessOnetimepin.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("cloudflare") { return .accessCloudflare(try Cloudflare.AccessCloudflare.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("passkeys") { return .accessPasskeys(try Cloudflare.AccessPasskeys.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["name", "type", "config"]) {
                    do throws(JSON.Error) {
                        return .accessAzureAd(try Cloudflare.AccessAzureAD.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["name", "type", "config"]) {
                    do throws(JSON.Error) {
                        return .accessCentrify(try Cloudflare.AccessCentrify.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["name", "type", "config"]) {
                    do throws(JSON.Error) {
                        return .accessFacebook(try Cloudflare.AccessFacebook.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["name", "type", "config"]) {
                    do throws(JSON.Error) {
                        return .accessGithub(try Cloudflare.AccessGithub.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["name", "type", "config"]) {
                    do throws(JSON.Error) {
                        return .accessGoogle(try Cloudflare.AccessGoogle.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["name", "type", "config"]) {
                    do throws(JSON.Error) {
                        return .accessGoogleApps(try Cloudflare.AccessGoogleApps.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["name", "type", "config"]) {
                    do throws(JSON.Error) {
                        return .accessLinkedin(try Cloudflare.AccessLinkedin.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["name", "type", "config"]) {
                    do throws(JSON.Error) {
                        return .accessOidc(try Cloudflare.AccessOidc.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["name", "type", "config"]) {
                    do throws(JSON.Error) {
                        return .accessOkta(try Cloudflare.AccessOkta.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["name", "type", "config"]) {
                    do throws(JSON.Error) {
                        return .accessOnelogin(try Cloudflare.AccessOnelogin.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["name", "type", "config"]) {
                    do throws(JSON.Error) {
                        return .accessPingone(try Cloudflare.AccessPingone.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["name", "type", "config"]) {
                    do throws(JSON.Error) {
                        return .accessSaml(try Cloudflare.AccessSaml.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["name", "type", "config"]) { return .accessYandex(try Cloudflare.AccessYandex.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .accessAzureAd(let value): try Cloudflare.AccessAzureAD.coder.json(value)
                case .accessCentrify(let value): try Cloudflare.AccessCentrify.coder.json(value)
                case .accessFacebook(let value): try Cloudflare.AccessFacebook.coder.json(value)
                case .accessGithub(let value): try Cloudflare.AccessGithub.coder.json(value)
                case .accessGoogle(let value): try Cloudflare.AccessGoogle.coder.json(value)
                case .accessGoogleApps(let value): try Cloudflare.AccessGoogleApps.coder.json(value)
                case .accessLinkedin(let value): try Cloudflare.AccessLinkedin.coder.json(value)
                case .accessOidc(let value): try Cloudflare.AccessOidc.coder.json(value)
                case .accessDuo(let value): try Cloudflare.AccessDuo.coder.json(value)
                case .accessOkta(let value): try Cloudflare.AccessOkta.coder.json(value)
                case .accessOnelogin(let value): try Cloudflare.AccessOnelogin.coder.json(value)
                case .accessPingone(let value): try Cloudflare.AccessPingone.coder.json(value)
                case .accessSaml(let value): try Cloudflare.AccessSaml.coder.json(value)
                case .accessYandex(let value): try Cloudflare.AccessYandex.coder.json(value)
                case .accessOnetimepin(let value): try Cloudflare.AccessOnetimepin.coder.json(value)
                case .accessCloudflare(let value): try Cloudflare.AccessCloudflare.coder.json(value)
                case .accessPasskeys(let value): try Cloudflare.AccessPasskeys.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.AccessResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.AccessResponseCollection {
    public enum Result: Hashable, Sendable, JSON.Coded {
        indirect case accessAzureAd(Cloudflare.AccessAzureAD)
        indirect case accessCentrify(Cloudflare.AccessCentrify)
        indirect case accessFacebook(Cloudflare.AccessFacebook)
        indirect case accessGithub(Cloudflare.AccessGithub)
        indirect case accessGoogle(Cloudflare.AccessGoogle)
        indirect case accessGoogleApps(Cloudflare.AccessGoogleApps)
        indirect case accessLinkedin(Cloudflare.AccessLinkedin)
        indirect case accessOidc(Cloudflare.AccessOidc)
        indirect case accessDuo(Cloudflare.AccessDuo)
        indirect case accessOkta(Cloudflare.AccessOkta)
        indirect case accessOnelogin(Cloudflare.AccessOnelogin)
        indirect case accessPingone(Cloudflare.AccessPingone)
        indirect case accessSaml(Cloudflare.AccessSaml)
        indirect case accessYandex(Cloudflare.AccessYandex)
        indirect case accessOnetimepin(Cloudflare.AccessOnetimepin)
        indirect case accessCloudflare(Cloudflare.AccessCloudflare)
        indirect case accessPasskeys(Cloudflare.AccessPasskeys)
        case other(JSON)
    }
}

extension Cloudflare {
    public enum AccessIdentityProviders: Hashable, Sendable, JSON.Coded {
        indirect case accessAzureAd(Cloudflare.AccessAzureAD)
        indirect case accessCentrify(Cloudflare.AccessCentrify)
        indirect case accessFacebook(Cloudflare.AccessFacebook)
        indirect case accessGithub(Cloudflare.AccessGithub)
        indirect case accessGoogle(Cloudflare.AccessGoogle)
        indirect case accessGoogleApps(Cloudflare.AccessGoogleApps)
        indirect case accessLinkedin(Cloudflare.AccessLinkedin)
        indirect case accessOidc(Cloudflare.AccessOidc)
        indirect case accessDuo(Cloudflare.AccessDuo)
        indirect case accessOkta(Cloudflare.AccessOkta)
        indirect case accessOnelogin(Cloudflare.AccessOnelogin)
        indirect case accessPingone(Cloudflare.AccessPingone)
        indirect case accessSaml(Cloudflare.AccessSaml)
        indirect case accessYandex(Cloudflare.AccessYandex)
        indirect case accessOnetimepin(Cloudflare.AccessOnetimepin)
        indirect case accessCloudflare(Cloudflare.AccessCloudflare)
        indirect case accessPasskeys(Cloudflare.AccessPasskeys)
        case other(JSON)
    }
}

extension Cloudflare.AccessIdentityProviders {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("duo") { return .accessDuo(try Cloudflare.AccessDuo.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("onetimepin") { return .accessOnetimepin(try Cloudflare.AccessOnetimepin.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("cloudflare") { return .accessCloudflare(try Cloudflare.AccessCloudflare.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("passkeys") { return .accessPasskeys(try Cloudflare.AccessPasskeys.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["name", "type", "config"]) {
                    do throws(JSON.Error) {
                        return .accessAzureAd(try Cloudflare.AccessAzureAD.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["name", "type", "config"]) {
                    do throws(JSON.Error) {
                        return .accessCentrify(try Cloudflare.AccessCentrify.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["name", "type", "config"]) {
                    do throws(JSON.Error) {
                        return .accessFacebook(try Cloudflare.AccessFacebook.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["name", "type", "config"]) {
                    do throws(JSON.Error) {
                        return .accessGithub(try Cloudflare.AccessGithub.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["name", "type", "config"]) {
                    do throws(JSON.Error) {
                        return .accessGoogle(try Cloudflare.AccessGoogle.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["name", "type", "config"]) {
                    do throws(JSON.Error) {
                        return .accessGoogleApps(try Cloudflare.AccessGoogleApps.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["name", "type", "config"]) {
                    do throws(JSON.Error) {
                        return .accessLinkedin(try Cloudflare.AccessLinkedin.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["name", "type", "config"]) {
                    do throws(JSON.Error) {
                        return .accessOidc(try Cloudflare.AccessOidc.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["name", "type", "config"]) {
                    do throws(JSON.Error) {
                        return .accessOkta(try Cloudflare.AccessOkta.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["name", "type", "config"]) {
                    do throws(JSON.Error) {
                        return .accessOnelogin(try Cloudflare.AccessOnelogin.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["name", "type", "config"]) {
                    do throws(JSON.Error) {
                        return .accessPingone(try Cloudflare.AccessPingone.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["name", "type", "config"]) {
                    do throws(JSON.Error) {
                        return .accessSaml(try Cloudflare.AccessSaml.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["name", "type", "config"]) { return .accessYandex(try Cloudflare.AccessYandex.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .accessAzureAd(let value): try Cloudflare.AccessAzureAD.coder.json(value)
                case .accessCentrify(let value): try Cloudflare.AccessCentrify.coder.json(value)
                case .accessFacebook(let value): try Cloudflare.AccessFacebook.coder.json(value)
                case .accessGithub(let value): try Cloudflare.AccessGithub.coder.json(value)
                case .accessGoogle(let value): try Cloudflare.AccessGoogle.coder.json(value)
                case .accessGoogleApps(let value): try Cloudflare.AccessGoogleApps.coder.json(value)
                case .accessLinkedin(let value): try Cloudflare.AccessLinkedin.coder.json(value)
                case .accessOidc(let value): try Cloudflare.AccessOidc.coder.json(value)
                case .accessDuo(let value): try Cloudflare.AccessDuo.coder.json(value)
                case .accessOkta(let value): try Cloudflare.AccessOkta.coder.json(value)
                case .accessOnelogin(let value): try Cloudflare.AccessOnelogin.coder.json(value)
                case .accessPingone(let value): try Cloudflare.AccessPingone.coder.json(value)
                case .accessSaml(let value): try Cloudflare.AccessSaml.coder.json(value)
                case .accessYandex(let value): try Cloudflare.AccessYandex.coder.json(value)
                case .accessOnetimepin(let value): try Cloudflare.AccessOnetimepin.coder.json(value)
                case .accessCloudflare(let value): try Cloudflare.AccessCloudflare.coder.json(value)
                case .accessPasskeys(let value): try Cloudflare.AccessPasskeys.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessPolicyReq: Hashable, Sendable, JSON.Coded {
        public var decision: Cloudflare.AccessPolicyReq.Decision
        public var include: [Cloudflare.AccessRule]
        public var name: String
        public var approvalGroups: [Cloudflare.AccessApprovalGroup]?
        public var approvalRequired: Bool?
        public var connectionRules: Cloudflare.AccessConnectionRules?
        public var isolationRequired: Bool?
        public var mfaConfig: Cloudflare.AccessMfaConfig?
        public var purposeJustificationPrompt: String?
        public var purposeJustificationRequired: Bool?
        public var sessionDuration: String?
        public var exclude: [Cloudflare.AccessRule]?
        public var policyResolutionAccountId: String?
        public var require: [Cloudflare.AccessRule]?

        public init(
            decision: Cloudflare.AccessPolicyReq.Decision,
            include: [Cloudflare.AccessRule],
            name: String,
            approvalGroups: [Cloudflare.AccessApprovalGroup]? = nil,
            approvalRequired: Bool? = nil,
            connectionRules: Cloudflare.AccessConnectionRules? = nil,
            isolationRequired: Bool? = nil,
            mfaConfig: Cloudflare.AccessMfaConfig? = nil,
            purposeJustificationPrompt: String? = nil,
            purposeJustificationRequired: Bool? = nil,
            sessionDuration: String? = nil,
            exclude: [Cloudflare.AccessRule]? = nil,
            policyResolutionAccountId: String? = nil,
            require: [Cloudflare.AccessRule]? = nil
        ) {
            self.decision = decision
            self.include = include
            self.name = name
            self.approvalGroups = approvalGroups
            self.approvalRequired = approvalRequired
            self.connectionRules = connectionRules
            self.isolationRequired = isolationRequired
            self.mfaConfig = mfaConfig
            self.purposeJustificationPrompt = purposeJustificationPrompt
            self.purposeJustificationRequired = purposeJustificationRequired
            self.sessionDuration = sessionDuration
            self.exclude = exclude
            self.policyResolutionAccountId = policyResolutionAccountId
            self.require = require
        }
    }
}

extension Cloudflare.AccessPolicyReq.Decision {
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

extension Cloudflare.AccessPolicyReq {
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
    public struct Result12: Hashable, Sendable, JSON.Coded {
        public var cacheInvalidateOnUpdate: Bool
        public var collectLogs: Bool
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var internalId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var secretNameFormat: Cloudflare.Result12.SecretNameFormat
        public var authentication: Bool?
        public var byokOnly: Bool?
        public var cacheTtl: Int64?
        public var dlp: Cloudflare.Dlp?
        public var fedrampLevel: Cloudflare.Result12.FedrampLevel?
        public var fedrampMode: Cloudflare.Result12.FedrampMode?
        public var guardrails: Cloudflare.Guardrails?
        public var isDefault: Bool?
        public var logClassification: Bool?
        public var logManagement: Int64?
        public var logManagementStrategy: Cloudflare.Result12.LogManagementStrategy?
        public var logpush: Bool?
        public var logpushPublicKey: String?
        public var multiproviderEnabled: Bool?
        public var otel: [Cloudflare.Otel]?
        public var rateLimitingInterval: Int64?
        public var rateLimitingLimit: Int64?
        public var rateLimitingTechnique: Cloudflare.Result12.RateLimitingTechnique?
        public var retryBackoff: Cloudflare.Result12.RetryBackoff?
        public var retryDelay: Int64?
        public var retryMaxAttempts: Int64?
        public var secretNamePrefix: String?
        public var spendLimits: Cloudflare.SpendLimits?
        public var storeId: String?
        public var stripe: Cloudflare.Stripe?
        public var workersAiBillingMode: Cloudflare.Result12.WorkersAiBillingMode?
        public var zdr: Bool?

        @inline(never)
        public init(
            cacheInvalidateOnUpdate: Bool,
            collectLogs: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            internalId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            secretNameFormat: Cloudflare.Result12.SecretNameFormat,
            authentication: Bool? = nil,
            byokOnly: Bool? = nil,
            cacheTtl: Int64? = nil,
            dlp: Cloudflare.Dlp? = nil,
            fedrampLevel: Cloudflare.Result12.FedrampLevel? = nil,
            fedrampMode: Cloudflare.Result12.FedrampMode? = nil,
            guardrails: Cloudflare.Guardrails? = nil,
            isDefault: Bool? = nil,
            logClassification: Bool? = nil,
            logManagement: Int64? = nil,
            logManagementStrategy: Cloudflare.Result12.LogManagementStrategy? = nil,
            logpush: Bool? = nil,
            logpushPublicKey: String? = nil,
            multiproviderEnabled: Bool? = nil,
            otel: [Cloudflare.Otel]? = nil,
            rateLimitingInterval: Int64? = nil,
            rateLimitingLimit: Int64? = nil,
            rateLimitingTechnique: Cloudflare.Result12.RateLimitingTechnique? = nil,
            retryBackoff: Cloudflare.Result12.RetryBackoff? = nil,
            retryDelay: Int64? = nil,
            retryMaxAttempts: Int64? = nil,
            secretNamePrefix: String? = nil,
            spendLimits: Cloudflare.SpendLimits? = nil,
            storeId: String? = nil,
            stripe: Cloudflare.Stripe? = nil,
            workersAiBillingMode: Cloudflare.Result12.WorkersAiBillingMode? = nil,
            zdr: Bool? = nil
        ) {
            self.cacheInvalidateOnUpdate = cacheInvalidateOnUpdate
            self.collectLogs = collectLogs
            self.createdAt = createdAt
            self.id = id
            self.internalId = internalId
            self.modifiedAt = modifiedAt
            self.secretNameFormat = secretNameFormat
            self.authentication = authentication
            self.byokOnly = byokOnly
            self.cacheTtl = cacheTtl
            self.dlp = dlp
            self.fedrampLevel = fedrampLevel
            self.fedrampMode = fedrampMode
            self.guardrails = guardrails
            self.isDefault = isDefault
            self.logClassification = logClassification
            self.logManagement = logManagement
            self.logManagementStrategy = logManagementStrategy
            self.logpush = logpush
            self.logpushPublicKey = logpushPublicKey
            self.multiproviderEnabled = multiproviderEnabled
            self.otel = otel
            self.rateLimitingInterval = rateLimitingInterval
            self.rateLimitingLimit = rateLimitingLimit
            self.rateLimitingTechnique = rateLimitingTechnique
            self.retryBackoff = retryBackoff
            self.retryDelay = retryDelay
            self.retryMaxAttempts = retryMaxAttempts
            self.secretNamePrefix = secretNamePrefix
            self.spendLimits = spendLimits
            self.storeId = storeId
            self.stripe = stripe
            self.workersAiBillingMode = workersAiBillingMode
            self.zdr = zdr
        }
    }
}

extension Cloudflare.Result12.FedrampLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fedramp-medium": .fedrampMedium
            case "fedramp-high": .fedrampHigh
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fedrampMedium: "fedramp-medium"
        case .fedrampHigh: "fedramp-high"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Result12.FedrampMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "prefer": .prefer
            case "require": .require
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .prefer: "prefer"
        case .require: "require"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Result12.LogManagementStrategy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STOP_INSERTING": .stopInserting
            case "DELETE_OLDEST": .deleteOldest
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stopInserting: "STOP_INSERTING"
        case .deleteOldest: "DELETE_OLDEST"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Result12.RateLimitingTechnique {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fixed": .fixed
            case "sliding": .sliding
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fixed: "fixed"
        case .sliding: "sliding"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Result12.RetryBackoff {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "constant": .constant
            case "linear": .linear
            case "exponential": .exponential
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .constant: "constant"
        case .linear: "linear"
        case .exponential: "exponential"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Result12.SecretNameFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "id": .id
            case "internal_id": .internalId
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .id: "id"
        case .internalId: "internal_id"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Result12.WorkersAiBillingMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "postpaid": .postpaid
            case "unified": .unified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .postpaid: "postpaid"
        case .unified: "unified"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Result12 {
    public enum FedrampLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fedrampMedium
        case fedrampHigh
        case other(String)
    }
}

extension Cloudflare.Result12 {
    public enum FedrampMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case prefer
        case require
        case other(String)
    }
}

extension Cloudflare.Result12 {
    public enum LogManagementStrategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stopInserting
        case deleteOldest
        case other(String)
    }
}

extension Cloudflare.Result12 {
    public enum RateLimitingTechnique: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixed
        case sliding
        case other(String)
    }
}

extension Cloudflare.Result12 {
    public enum RetryBackoff: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case constant
        case linear
        case exponential
        case other(String)
    }
}

extension Cloudflare.Result12 {
    public enum SecretNameFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case id
        case internalId
        case other(String)
    }
}

extension Cloudflare.Result12 {
    public enum WorkersAiBillingMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case postpaid
        case unified
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceParams: Hashable, Sendable, JSON.Coded {
        public var d1: Cloudflare.D1?
        public var excludeItems: [String]?
        public var includeItems: [String]?
        public var prefix: String?
        public var r2Jurisdiction: String?
        public var webCrawler: Cloudflare.WebCrawler?

        public init(
            d1: Cloudflare.D1? = nil,
            excludeItems: [String]? = nil,
            includeItems: [String]? = nil,
            prefix: String? = nil,
            r2Jurisdiction: String? = nil,
            webCrawler: Cloudflare.WebCrawler? = nil
        ) {
            self.d1 = d1
            self.excludeItems = excludeItems
            self.includeItems = includeItems
            self.prefix = prefix
            self.r2Jurisdiction = r2Jurisdiction
            self.webCrawler = webCrawler
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceParams2: Hashable, Sendable, JSON.Coded {
        public var d1: Cloudflare.SourceParams2.D1?
        public var excludeItems: [String]?
        public var includeItems: [String]?
        public var prefix: String?
        public var r2Jurisdiction: String?
        public var webCrawler: Cloudflare.WebCrawler?

        public init(
            d1: Cloudflare.SourceParams2.D1? = nil,
            excludeItems: [String]? = nil,
            includeItems: [String]? = nil,
            prefix: String? = nil,
            r2Jurisdiction: String? = nil,
            webCrawler: Cloudflare.WebCrawler? = nil
        ) {
            self.d1 = d1
            self.excludeItems = excludeItems
            self.includeItems = includeItems
            self.prefix = prefix
            self.r2Jurisdiction = r2Jurisdiction
            self.webCrawler = webCrawler
        }
    }
}

extension Cloudflare.SourceParams2.D1.Template {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "labelled": .labelled
            case "content_only": .contentOnly
            case "key_value": .keyValue
            case "json": .json
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .labelled: "labelled"
        case .contentOnly: "content_only"
        case .keyValue: "key_value"
        case .json: "json"
        case .other(let value): value
        }
    }
}

extension Cloudflare.SourceParams2.D1 {
    public enum Template: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case labelled
        case contentOnly
        case keyValue
        case json
        case other(String)
    }
}

extension Cloudflare.SourceParams2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct D1: Hashable, Sendable, JSON.Coded {
        public var query: String?
        public var template: Cloudflare.SourceParams2.D1.Template?

        public init(query: String? = nil, template: Cloudflare.SourceParams2.D1.Template? = nil) {
            self.query = query
            self.template = template
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AaaPoliciesComponentsSchemasResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.AaaPoliciesComponentsSchemasResponseCollection.Errors]
        public var messages: [Cloudflare.AaaPoliciesComponentsSchemasResponseCollection.Messages]
        public let success: Cloudflare.AaaPoliciesComponentsSchemasResponseCollection.Success
        public var result: [Cloudflare.AaaPolicies]?

        public init(
            errors: [Cloudflare.AaaPoliciesComponentsSchemasResponseCollection.Errors],
            messages: [Cloudflare.AaaPoliciesComponentsSchemasResponseCollection.Messages],
            result: [Cloudflare.AaaPolicies]? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.AaaPoliciesComponentsSchemasResponseCollection.Errors],
            messages: [Cloudflare.AaaPoliciesComponentsSchemasResponseCollection.Messages],
            success: Cloudflare.AaaPoliciesComponentsSchemasResponseCollection.Success,
            result: [Cloudflare.AaaPolicies]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.AaaPoliciesComponentsSchemasResponseCollection.Success {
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

extension Cloudflare.AaaPoliciesComponentsSchemasResponseCollection {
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

extension Cloudflare.AaaPoliciesComponentsSchemasResponseCollection {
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

extension Cloudflare.AaaPoliciesComponentsSchemasResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AaaSingleResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.AaaSingleResponse.Errors]
        public var messages: [Cloudflare.AaaSingleResponse.Messages]
        public let success: Cloudflare.AaaSingleResponse.Success
        public var result: Cloudflare.AaaPolicies?

        @inline(never)
        public init(errors: [Cloudflare.AaaSingleResponse.Errors], messages: [Cloudflare.AaaSingleResponse.Messages], result: Cloudflare.AaaPolicies? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.AaaSingleResponse.Errors], messages: [Cloudflare.AaaSingleResponse.Messages], success: Cloudflare.AaaSingleResponse.Success, result: Cloudflare.AaaPolicies?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.AaaSingleResponse.Success {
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

extension Cloudflare.AaaSingleResponse {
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

extension Cloudflare.AaaSingleResponse {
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

extension Cloudflare.AaaSingleResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
