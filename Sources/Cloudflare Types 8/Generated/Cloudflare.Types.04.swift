public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_5
public import Coder
import Coder_Macros
public import Email
import Email_JSON
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesDeploymentGroup: Hashable, Sendable, JSON.Coded {
        public var createdAt: String
        public var id: String
        public var name: String
        public var updatedAt: String
        public var versionConfig: [Cloudflare.TeamsDevicesVersionConfig]
        public var policyIds: [String]?

        public init(createdAt: String, id: String, name: String, updatedAt: String, versionConfig: [Cloudflare.TeamsDevicesVersionConfig], policyIds: [String]? = nil) {
            self.createdAt = createdAt
            self.id = id
            self.name = name
            self.updatedAt = updatedAt
            self.versionConfig = versionConfig
            self.policyIds = policyIds
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesOverrideCodesResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.TeamsDevicesOverrideCodesResponse.Result
        public let success: Cloudflare.TeamsDevicesOverrideCodesResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.TeamsDevicesOverrideCodesResponse.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.TeamsDevicesOverrideCodesResponse.Result,
            success: Cloudflare.TeamsDevicesOverrideCodesResponse.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.TeamsDevicesOverrideCodesResponse.Success {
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

extension Cloudflare.TeamsDevicesOverrideCodesResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var disableForTime: Cloudflare.TeamsDevicesDisableForTime?

        public init(disableForTime: Cloudflare.TeamsDevicesDisableForTime? = nil) {
            self.disableForTime = disableForTime
        }
    }
}

extension Cloudflare.TeamsDevicesOverrideCodesResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesFallbackDomainResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: [Cloudflare.TeamsDevicesFallbackDomain]
        public let success: Cloudflare.TeamsDevicesFallbackDomainResponseCollection.Success
        public var resultInfo: Cloudflare.TeamsDevicesResultInfo?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: [Cloudflare.TeamsDevicesFallbackDomain], resultInfo: Cloudflare.TeamsDevicesResultInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: [Cloudflare.TeamsDevicesFallbackDomain],
            success: Cloudflare.TeamsDevicesFallbackDomainResponseCollection.Success,
            resultInfo: Cloudflare.TeamsDevicesResultInfo?
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.TeamsDevicesFallbackDomainResponseCollection.Success {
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

extension Cloudflare.TeamsDevicesFallbackDomainResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesSchemasIdResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: JSON
        public let success: Cloudflare.TeamsDevicesSchemasIdResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: JSON) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: JSON, success: Cloudflare.TeamsDevicesSchemasIdResponse.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.TeamsDevicesSchemasIdResponse.Success {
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

extension Cloudflare.TeamsDevicesSchemasIdResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    public enum TeamsDevicesInput: Hashable, Sendable, JSON.Coded {
        indirect case teamsDevicesFileInputRequest(Cloudflare.TeamsDevicesFileInputRequest)
        indirect case teamsDevicesUniqueClientIdInputRequest(Cloudflare.TeamsDevicesUniqueClientIdInputRequest)
        indirect case teamsDevicesDomainJoinedInputRequest(Cloudflare.TeamsDevicesDomainJoinedInputRequest)
        indirect case teamsDevicesOsVersionInputRequest(Cloudflare.TeamsDevicesOsVersionInputRequest)
        indirect case teamsDevicesFirewallInputRequest(Cloudflare.TeamsDevicesFirewallInputRequest)
        indirect case teamsDevicesSentineloneInputRequest(Cloudflare.TeamsDevicesSentineloneInputRequest)
        indirect case teamsDevicesCarbonblackInputRequest(Cloudflare.TeamsDevicesCarbonblackInputRequest)
        indirect case teamsDevicesAccessSerialNumberListInputRequest(Cloudflare.TeamsDevicesAccessSerialNumberListInputRequest)
        indirect case teamsDevicesDiskEncryptionInputRequest(Cloudflare.TeamsDevicesDiskEncryptionInputRequest)
        indirect case teamsDevicesApplicationInputRequest(Cloudflare.TeamsDevicesApplicationInputRequest)
        indirect case teamsDevicesClientCertificateInputRequest(Cloudflare.TeamsDevicesClientCertificateInputRequest)
        indirect case teamsDevicesClientCertificateV2InputRequest(Cloudflare.TeamsDevicesClientCertificateV2InputRequest)
        indirect case teamsDevicesAntivirusInputRequest(Cloudflare.TeamsDevicesAntivirusInputRequest)
        indirect case teamsDevicesWorkspaceOneInputRequest(Cloudflare.TeamsDevicesWorkspaceOneInputRequest)
        indirect case teamsDevicesCrowdstrikeInputRequest(Cloudflare.TeamsDevicesCrowdstrikeInputRequest)
        indirect case teamsDevicesIntuneInputRequest(Cloudflare.TeamsDevicesIntuneInputRequest)
        indirect case teamsDevicesKolideInputRequest(Cloudflare.TeamsDevicesKolideInputRequest)
        indirect case teamsDevicesTaniumInputRequest(Cloudflare.TeamsDevicesTaniumInputRequest)
        indirect case teamsDevicesSentineloneS2sInputRequest(Cloudflare.TeamsDevicesSentineloneS2sInputRequest)
        indirect case teamsDevicesCustomS2sInputRequest(Cloudflare.TeamsDevicesCustomS2sInputRequest)
        case other(JSON)
    }
}

extension Cloudflare.TeamsDevicesInput {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["operating_system"] == .string("windows") {
                    do throws(JSON.Error) {
                        return .teamsDevicesOsVersionInputRequest(try Cloudflare.TeamsDevicesOsVersionInputRequest.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["operating_system"] == .string("windows") {
                    return .teamsDevicesDomainJoinedInputRequest(try Cloudflare.TeamsDevicesDomainJoinedInputRequest.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["certificate_id", "check_private_key", "operating_system"]) {
                    return .teamsDevicesClientCertificateV2InputRequest(try Cloudflare.TeamsDevicesClientCertificateV2InputRequest.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["connection_id", "score", "operator"]) {
                    return .teamsDevicesCustomS2sInputRequest(try Cloudflare.TeamsDevicesCustomS2sInputRequest.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["path", "operating_system"]) {
                    do throws(JSON.Error) {
                        return .teamsDevicesFileInputRequest(try Cloudflare.TeamsDevicesFileInputRequest.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["operating_system", "id"]) {
                    return .teamsDevicesUniqueClientIdInputRequest(try Cloudflare.TeamsDevicesUniqueClientIdInputRequest.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["operating_system", "enabled"]) {
                    return .teamsDevicesFirewallInputRequest(try Cloudflare.TeamsDevicesFirewallInputRequest.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["path", "operating_system"]) {
                    do throws(JSON.Error) {
                        return .teamsDevicesSentineloneInputRequest(try Cloudflare.TeamsDevicesSentineloneInputRequest.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["path", "operating_system"]) {
                    do throws(JSON.Error) {
                        return .teamsDevicesCarbonblackInputRequest(try Cloudflare.TeamsDevicesCarbonblackInputRequest.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["path", "operating_system"]) {
                    return .teamsDevicesApplicationInputRequest(try Cloudflare.TeamsDevicesApplicationInputRequest.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["certificate_id", "cn"]) {
                    return .teamsDevicesClientCertificateInputRequest(try Cloudflare.TeamsDevicesClientCertificateInputRequest.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["connection_id", "compliance_status"]) {
                    do throws(JSON.Error) {
                        return .teamsDevicesWorkspaceOneInputRequest(try Cloudflare.TeamsDevicesWorkspaceOneInputRequest.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["connection_id", "compliance_status"]) {
                    return .teamsDevicesIntuneInputRequest(try Cloudflare.TeamsDevicesIntuneInputRequest.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["id"]) {
                    return .teamsDevicesAccessSerialNumberListInputRequest(try Cloudflare.TeamsDevicesAccessSerialNumberListInputRequest.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["connection_id"]) {
                    do throws(JSON.Error) {
                        return .teamsDevicesCrowdstrikeInputRequest(try Cloudflare.TeamsDevicesCrowdstrikeInputRequest.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["connection_id"]) {
                    do throws(JSON.Error) {
                        return .teamsDevicesKolideInputRequest(try Cloudflare.TeamsDevicesKolideInputRequest.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["connection_id"]) {
                    do throws(JSON.Error) {
                        return .teamsDevicesTaniumInputRequest(try Cloudflare.TeamsDevicesTaniumInputRequest.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["connection_id"]) {
                    return .teamsDevicesSentineloneS2sInputRequest(try Cloudflare.TeamsDevicesSentineloneS2sInputRequest.coder.parse(json: json))
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .teamsDevicesDiskEncryptionInputRequest(try Cloudflare.TeamsDevicesDiskEncryptionInputRequest.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .teamsDevicesAntivirusInputRequest(try Cloudflare.TeamsDevicesAntivirusInputRequest.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .teamsDevicesFileInputRequest(let value): try Cloudflare.TeamsDevicesFileInputRequest.coder.json(value)
                case .teamsDevicesUniqueClientIdInputRequest(let value): try Cloudflare.TeamsDevicesUniqueClientIdInputRequest.coder.json(value)
                case .teamsDevicesDomainJoinedInputRequest(let value): try Cloudflare.TeamsDevicesDomainJoinedInputRequest.coder.json(value)
                case .teamsDevicesOsVersionInputRequest(let value): try Cloudflare.TeamsDevicesOsVersionInputRequest.coder.json(value)
                case .teamsDevicesFirewallInputRequest(let value): try Cloudflare.TeamsDevicesFirewallInputRequest.coder.json(value)
                case .teamsDevicesSentineloneInputRequest(let value): try Cloudflare.TeamsDevicesSentineloneInputRequest.coder.json(value)
                case .teamsDevicesCarbonblackInputRequest(let value): try Cloudflare.TeamsDevicesCarbonblackInputRequest.coder.json(value)
                case .teamsDevicesAccessSerialNumberListInputRequest(let value): try Cloudflare.TeamsDevicesAccessSerialNumberListInputRequest.coder.json(value)
                case .teamsDevicesDiskEncryptionInputRequest(let value): try Cloudflare.TeamsDevicesDiskEncryptionInputRequest.coder.json(value)
                case .teamsDevicesApplicationInputRequest(let value): try Cloudflare.TeamsDevicesApplicationInputRequest.coder.json(value)
                case .teamsDevicesClientCertificateInputRequest(let value): try Cloudflare.TeamsDevicesClientCertificateInputRequest.coder.json(value)
                case .teamsDevicesClientCertificateV2InputRequest(let value): try Cloudflare.TeamsDevicesClientCertificateV2InputRequest.coder.json(value)
                case .teamsDevicesAntivirusInputRequest(let value): try Cloudflare.TeamsDevicesAntivirusInputRequest.coder.json(value)
                case .teamsDevicesWorkspaceOneInputRequest(let value): try Cloudflare.TeamsDevicesWorkspaceOneInputRequest.coder.json(value)
                case .teamsDevicesCrowdstrikeInputRequest(let value): try Cloudflare.TeamsDevicesCrowdstrikeInputRequest.coder.json(value)
                case .teamsDevicesIntuneInputRequest(let value): try Cloudflare.TeamsDevicesIntuneInputRequest.coder.json(value)
                case .teamsDevicesKolideInputRequest(let value): try Cloudflare.TeamsDevicesKolideInputRequest.coder.json(value)
                case .teamsDevicesTaniumInputRequest(let value): try Cloudflare.TeamsDevicesTaniumInputRequest.coder.json(value)
                case .teamsDevicesSentineloneS2sInputRequest(let value): try Cloudflare.TeamsDevicesSentineloneS2sInputRequest.coder.json(value)
                case .teamsDevicesCustomS2sInputRequest(let value): try Cloudflare.TeamsDevicesCustomS2sInputRequest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesIdResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.TeamsDevicesIdResponse.Result
        public let success: Cloudflare.TeamsDevicesIdResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.TeamsDevicesIdResponse.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.TeamsDevicesIdResponse.Result, success: Cloudflare.TeamsDevicesIdResponse.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.TeamsDevicesIdResponse.Success {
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

extension Cloudflare.TeamsDevicesIdResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension Cloudflare.TeamsDevicesIdResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesRegistration: Hashable, Sendable, JSON.Coded {
        public var createdAt: String
        public var device: Cloudflare.TeamsDevicesRegistrationDeviceDetails
        public var id: String
        public var key: String
        public var lastSeenAt: String
        public var registrationType: Cloudflare.TeamsDevicesRegistration.RegistrationType
        public var updatedAt: String
        public var deletedAt: String?
        public var keyType: String?
        public var policy: Cloudflare.TeamsDevicesPolicySummary?
        public var revokedAt: String?
        public var tunnelType: String?
        public var user: Cloudflare.TeamsDevicesUser?
        public var virtualIpv4: String?
        public var virtualIpv6: String?

        public init(
            createdAt: String,
            device: Cloudflare.TeamsDevicesRegistrationDeviceDetails,
            id: String,
            key: String,
            lastSeenAt: String,
            registrationType: Cloudflare.TeamsDevicesRegistration.RegistrationType,
            updatedAt: String,
            deletedAt: String? = nil,
            keyType: String? = nil,
            policy: Cloudflare.TeamsDevicesPolicySummary? = nil,
            revokedAt: String? = nil,
            tunnelType: String? = nil,
            user: Cloudflare.TeamsDevicesUser? = nil,
            virtualIpv4: String? = nil,
            virtualIpv6: String? = nil
        ) {
            self.createdAt = createdAt
            self.device = device
            self.id = id
            self.key = key
            self.lastSeenAt = lastSeenAt
            self.registrationType = registrationType
            self.updatedAt = updatedAt
            self.deletedAt = deletedAt
            self.keyType = keyType
            self.policy = policy
            self.revokedAt = revokedAt
            self.tunnelType = tunnelType
            self.user = user
            self.virtualIpv4 = virtualIpv4
            self.virtualIpv6 = virtualIpv6
        }
    }
}

extension Cloudflare.TeamsDevicesRegistration.RegistrationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "warp": .warp
            case "browser_extension": .browserExtension
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .warp: "warp"
        case .browserExtension: "browser_extension"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TeamsDevicesRegistration {
    public enum RegistrationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case warp
        case browserExtension
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesGlobalWarpOverrideResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.TeamsDevicesGlobalWarpOverride
        public let success: Cloudflare.TeamsDevicesGlobalWarpOverrideResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.TeamsDevicesGlobalWarpOverride) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.TeamsDevicesGlobalWarpOverride,
            success: Cloudflare.TeamsDevicesGlobalWarpOverrideResponse.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.TeamsDevicesGlobalWarpOverrideResponse.Success {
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

extension Cloudflare.TeamsDevicesGlobalWarpOverrideResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesApiResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: JSON
        public let success: Cloudflare.TeamsDevicesApiResponseSingle.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: JSON) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: JSON, success: Cloudflare.TeamsDevicesApiResponseSingle.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.TeamsDevicesApiResponseSingle.Success {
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

extension Cloudflare.TeamsDevicesApiResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesZeroTrustAccountDeviceSettingsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.TeamsDevicesZeroTrustAccountDeviceSettings
        public let success: Cloudflare.TeamsDevicesZeroTrustAccountDeviceSettingsResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.TeamsDevicesZeroTrustAccountDeviceSettings) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.TeamsDevicesZeroTrustAccountDeviceSettings,
            success: Cloudflare.TeamsDevicesZeroTrustAccountDeviceSettingsResponse.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.TeamsDevicesZeroTrustAccountDeviceSettingsResponse.Success {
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

extension Cloudflare.TeamsDevicesZeroTrustAccountDeviceSettingsResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result37: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var email: Coder::Coder.Text<Email::Email.Address>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var readOnly: Bool
        public var reason: String
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var note: String?
        public var scope: Cloudflare.Scope?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            email: Coder::Coder.Text<Email::Email.Address>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            readOnly: Bool,
            reason: String,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            note: String? = nil,
            scope: Cloudflare.Scope? = nil
        ) {
            self.createdAt = createdAt
            self.email = email
            self.id = id
            self.readOnly = readOnly
            self.reason = reason
            self.expiresAt = expiresAt
            self.note = note
            self.scope = scope
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostPublicCreateSendingSuppressionReply: Hashable, Sendable, JSON.Coded {
        public var errors: [JSON]
        public var messages: [JSON]
        public var result: Cloudflare.PostPublicCreateSendingSuppressionReply.Result
        public var success: Bool

        public init(errors: [JSON], messages: [JSON], result: Cloudflare.PostPublicCreateSendingSuppressionReply.Result, success: Bool) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.PostPublicCreateSendingSuppressionReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var scope: Cloudflare.Scope?

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, scope: Cloudflare.Scope? = nil) {
            self.id = id
            self.scope = scope
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2BucketConfig: Hashable, Sendable, JSON.Coded {
        @Named("bucketName")
        public var bucketName: String?
        public var queues: [Cloudflare.R2QueuesConfig]?

        public init(bucketName: String? = nil, queues: [Cloudflare.R2QueuesConfig]? = nil) {
            self.bucketName = bucketName
            self.queues = queues
        }
    }
}

extension Cloudflare {
    public enum MqEventSource: Hashable, Sendable, JSON.Coded {
        indirect case mqEventSourceBrowserRun(Cloudflare.MqEventSourceBrowserRun)
        indirect case mqEventSourceImages(Cloudflare.MqEventSourceImages)
        indirect case mqEventSourceKv(Cloudflare.MqEventSourceKv)
        indirect case mqEventSourceR2(Cloudflare.MqEventSourceR2)
        indirect case mqEventSourceSuperSlurper(Cloudflare.MqEventSourceSuperSlurper)
        indirect case mqEventSourceVectorize(Cloudflare.MqEventSourceVectorize)
        indirect case mqEventSourceWorkersAiModel(Cloudflare.MqEventSourceWorkersAiModel)
        indirect case mqEventSourceWorkersBuildsWorker(Cloudflare.MqEventSourceWorkersBuildsWorker)
        indirect case mqEventSourceWorkersScript(Cloudflare.MqEventSourceWorkersScript)
        indirect case mqEventSourceWorkflowsWorkflow(Cloudflare.MqEventSourceWorkflowsWorkflow)
        case other(JSON)
    }
}

extension Cloudflare.MqEventSource {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("browserRun") { return .mqEventSourceBrowserRun(try Cloudflare.MqEventSourceBrowserRun.coder.parse(json: json)) }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .mqEventSourceImages(try Cloudflare.MqEventSourceImages.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .mqEventSourceKv(try Cloudflare.MqEventSourceKv.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .mqEventSourceR2(try Cloudflare.MqEventSourceR2.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .mqEventSourceSuperSlurper(try Cloudflare.MqEventSourceSuperSlurper.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .mqEventSourceVectorize(try Cloudflare.MqEventSourceVectorize.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .mqEventSourceWorkersAiModel(try Cloudflare.MqEventSourceWorkersAiModel.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .mqEventSourceWorkersBuildsWorker(try Cloudflare.MqEventSourceWorkersBuildsWorker.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .mqEventSourceWorkersScript(try Cloudflare.MqEventSourceWorkersScript.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .mqEventSourceWorkflowsWorkflow(try Cloudflare.MqEventSourceWorkflowsWorkflow.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .mqEventSourceBrowserRun(let value): try Cloudflare.MqEventSourceBrowserRun.coder.json(value)
                case .mqEventSourceImages(let value): try Cloudflare.MqEventSourceImages.coder.json(value)
                case .mqEventSourceKv(let value): try Cloudflare.MqEventSourceKv.coder.json(value)
                case .mqEventSourceR2(let value): try Cloudflare.MqEventSourceR2.coder.json(value)
                case .mqEventSourceSuperSlurper(let value): try Cloudflare.MqEventSourceSuperSlurper.coder.json(value)
                case .mqEventSourceVectorize(let value): try Cloudflare.MqEventSourceVectorize.coder.json(value)
                case .mqEventSourceWorkersAiModel(let value): try Cloudflare.MqEventSourceWorkersAiModel.coder.json(value)
                case .mqEventSourceWorkersBuildsWorker(let value): try Cloudflare.MqEventSourceWorkersBuildsWorker.coder.json(value)
                case .mqEventSourceWorkersScript(let value): try Cloudflare.MqEventSourceWorkersScript.coder.json(value)
                case .mqEventSourceWorkflowsWorkflow(let value): try Cloudflare.MqEventSourceWorkflowsWorkflow.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result38: Hashable, Sendable, JSON.Coded {
        public var count: Int64?
        public var issues: [Cloudflare.SecurityCenterIssue]?
        public var page: Int64?
        public var perPage: Int64?

        public init(count: Int64? = nil, issues: [Cloudflare.SecurityCenterIssue]? = nil, page: Int64? = nil, perPage: Int64? = nil) {
            self.count = count
            self.issues = issues
            self.page = page
            self.perPage = perPage
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MoqApiResponseCommon: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors4]
        public var messages: [Cloudflare.Errors4]
        public var success: Bool

        public init(errors: [Cloudflare.Errors4], messages: [Cloudflare.Errors4], success: Bool) {
            self.errors = errors
            self.messages = messages
            self.success = success
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MoqUpstreams: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var upstreams: [Cloudflare.MoqUpstream]?

        public init(enabled: Bool? = nil, upstreams: [Cloudflare.MoqUpstream]? = nil) {
            self.enabled = enabled
            self.upstreams = upstreams
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NetworkqualitySettingsSuccess: Hashable, Sendable, JSON.Coded {
        public var errors: [String]
        public var messages: [String]
        public var result: Cloudflare.NetworkqualitySettingsResult
        public let success: Cloudflare.NetworkqualitySettingsSuccess.Success

        public init(errors: [String], messages: [String], result: Cloudflare.NetworkqualitySettingsResult) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [String], messages: [String], result: Cloudflare.NetworkqualitySettingsResult, success: Cloudflare.NetworkqualitySettingsSuccess.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.NetworkqualitySettingsSuccess.Success {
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

extension Cloudflare.NetworkqualitySettingsSuccess {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
