public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_4
public import Cloudflare_Types_5
public import Cloudflare_Types_8
public import Cloudflare_Types_9
public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZeroTrustGatewayRules: Hashable, Sendable, JSON.Coded {
        public var action: Cloudflare.ZeroTrustGatewayRules.Action
        public var enabled: Bool
        public var filters: [Cloudflare.ZeroTrustGatewayRules.Filters]
        public var name: String
        public var precedence: Int64
        public var traffic: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var devicePosture: String?
        public var expiration: Cloudflare.ZeroTrustGatewayExpiration?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var identity: String?
        public var readOnly: Bool?
        public var ruleSettings: Cloudflare.ZeroTrustGatewayRuleSettings?
        public var schedule: Cloudflare.ZeroTrustGatewaySchedule?
        public var sharable: Bool?
        public var sourceAccount: String?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var version: Int64?
        public var warningStatus: String?

        @inline(never)
        public init(
            action: Cloudflare.ZeroTrustGatewayRules.Action,
            enabled: Bool,
            filters: [Cloudflare.ZeroTrustGatewayRules.Filters],
            name: String,
            precedence: Int64,
            traffic: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            devicePosture: String? = nil,
            expiration: Cloudflare.ZeroTrustGatewayExpiration? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            identity: String? = nil,
            readOnly: Bool? = nil,
            ruleSettings: Cloudflare.ZeroTrustGatewayRuleSettings? = nil,
            schedule: Cloudflare.ZeroTrustGatewaySchedule? = nil,
            sharable: Bool? = nil,
            sourceAccount: String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            version: Int64? = nil,
            warningStatus: String? = nil
        ) {
            self.action = action
            self.enabled = enabled
            self.filters = filters
            self.name = name
            self.precedence = precedence
            self.traffic = traffic
            self.createdAt = createdAt
            self.deletedAt = deletedAt
            self.description = description
            self.devicePosture = devicePosture
            self.expiration = expiration
            self.id = id
            self.identity = identity
            self.readOnly = readOnly
            self.ruleSettings = ruleSettings
            self.schedule = schedule
            self.sharable = sharable
            self.sourceAccount = sourceAccount
            self.updatedAt = updatedAt
            self.version = version
            self.warningStatus = warningStatus
        }
    }
}

extension Cloudflare.ZeroTrustGatewayRules.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "on": .on
            case "off": .off
            case "allow": .allow
            case "block": .block
            case "scan": .scan
            case "noscan": .noscan
            case "safesearch": .safesearch
            case "ytrestricted": .ytrestricted
            case "isolate": .isolate
            case "noisolate": .noisolate
            case "override": .override
            case "l4_override": .l4Override
            case "egress": .egress
            case "resolve": .resolve
            case "quarantine": .quarantine
            case "redirect": .redirect
            case "forward": .forward
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .on: "on"
        case .off: "off"
        case .allow: "allow"
        case .block: "block"
        case .scan: "scan"
        case .noscan: "noscan"
        case .safesearch: "safesearch"
        case .ytrestricted: "ytrestricted"
        case .isolate: "isolate"
        case .noisolate: "noisolate"
        case .override: "override"
        case .l4Override: "l4_override"
        case .egress: "egress"
        case .resolve: "resolve"
        case .quarantine: "quarantine"
        case .redirect: "redirect"
        case .forward: "forward"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ZeroTrustGatewayRules.Filters {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "http": .http
            case "dns": .dns
            case "l4": .l4
            case "egress": .egress
            case "dns_resolver": .dnsResolver
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .http: "http"
        case .dns: "dns"
        case .l4: "l4"
        case .egress: "egress"
        case .dnsResolver: "dns_resolver"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ZeroTrustGatewayRules {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case allow
        case block
        case scan
        case noscan
        case safesearch
        case ytrestricted
        case isolate
        case noisolate
        case override
        case l4Override
        case egress
        case resolve
        case quarantine
        case redirect
        case forward
        case other(String)
    }
}

extension Cloudflare.ZeroTrustGatewayRules {
    public enum Filters: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case http
        case dns
        case l4
        case egress
        case dnsResolver
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesetsRewriteRule: Hashable, Sendable, JSON.Coded {
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var version: String
        public var action: String?
        public var actionParameters: Cloudflare.RulesetsRewriteRule.ActionParameters?
        public var categories: [String]?
        public var description: String?
        public var enabled: Bool?
        public var exposedCredentialCheck: Cloudflare.RulesetsRuleExposedCredentialCheck?
        public var expression: String?
        public var id: String?
        public var logging: Cloudflare.RulesetsRuleLogging?
        public var ratelimit: Cloudflare.RulesetsRuleRatelimit?
        public var ref: String?

        public init(
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            version: String,
            action: String? = nil,
            actionParameters: Cloudflare.RulesetsRewriteRule.ActionParameters? = nil,
            categories: [String]? = nil,
            description: String? = nil,
            enabled: Bool? = nil,
            exposedCredentialCheck: Cloudflare.RulesetsRuleExposedCredentialCheck? = nil,
            expression: String? = nil,
            id: String? = nil,
            logging: Cloudflare.RulesetsRuleLogging? = nil,
            ratelimit: Cloudflare.RulesetsRuleRatelimit? = nil,
            ref: String? = nil
        ) {
            self.lastUpdated = lastUpdated
            self.version = version
            self.action = action
            self.actionParameters = actionParameters
            self.categories = categories
            self.description = description
            self.enabled = enabled
            self.exposedCredentialCheck = exposedCredentialCheck
            self.expression = expression
            self.id = id
            self.logging = logging
            self.ratelimit = ratelimit
            self.ref = ref
        }
    }
}

extension Cloudflare.RulesetsRewriteRule.ActionParameters.Headers.AddStaticHeader.Operation {
    public var description: String { rawValue }
}

extension Cloudflare.RulesetsRewriteRule.ActionParameters.Headers.AddStaticHeader {
    public enum Operation: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case add
    }
}

extension Cloudflare.RulesetsRewriteRule.ActionParameters.Headers.AddDynamicHeader.Operation {
    public var description: String { rawValue }
}

extension Cloudflare.RulesetsRewriteRule.ActionParameters.Headers.AddDynamicHeader {
    public enum Operation: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case add
    }
}

extension Cloudflare.RulesetsRewriteRule.ActionParameters.Headers.SetStaticHeader.Operation {
    public var description: String { rawValue }
}

extension Cloudflare.RulesetsRewriteRule.ActionParameters.Headers.SetStaticHeader {
    public enum Operation: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case set
    }
}

extension Cloudflare.RulesetsRewriteRule.ActionParameters.Headers.SetDynamicHeader.Operation {
    public var description: String { rawValue }
}

extension Cloudflare.RulesetsRewriteRule.ActionParameters.Headers.SetDynamicHeader {
    public enum Operation: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case set
    }
}

extension Cloudflare.RulesetsRewriteRule.ActionParameters.Headers.RemoveHeader.Operation {
    public var description: String { rawValue }
}

extension Cloudflare.RulesetsRewriteRule.ActionParameters.Headers.RemoveHeader {
    public enum Operation: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case remove
    }
}

extension Cloudflare.RulesetsRewriteRule.ActionParameters.Headers {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["operation"] == .string("add") {
                    do throws(JSON.Error) {
                        return .addStaticHeader(try Cloudflare.RulesetsRewriteRule.ActionParameters.Headers.AddStaticHeader.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["operation"] == .string("add") {
                    return .addDynamicHeader(try Cloudflare.RulesetsRewriteRule.ActionParameters.Headers.AddDynamicHeader.coder.parse(json: json))
                }
                if json.isObject && json["operation"] == .string("set") {
                    do throws(JSON.Error) {
                        return .setStaticHeader(try Cloudflare.RulesetsRewriteRule.ActionParameters.Headers.SetStaticHeader.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["operation"] == .string("set") {
                    return .setDynamicHeader(try Cloudflare.RulesetsRewriteRule.ActionParameters.Headers.SetDynamicHeader.coder.parse(json: json))
                }
                if json.isObject && json["operation"] == .string("remove") { return .removeHeader(try Cloudflare.RulesetsRewriteRule.ActionParameters.Headers.RemoveHeader.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .addStaticHeader(let value): try Cloudflare.RulesetsRewriteRule.ActionParameters.Headers.AddStaticHeader.coder.json(value)
                case .addDynamicHeader(let value): try Cloudflare.RulesetsRewriteRule.ActionParameters.Headers.AddDynamicHeader.coder.json(value)
                case .setStaticHeader(let value): try Cloudflare.RulesetsRewriteRule.ActionParameters.Headers.SetStaticHeader.coder.json(value)
                case .setDynamicHeader(let value): try Cloudflare.RulesetsRewriteRule.ActionParameters.Headers.SetDynamicHeader.coder.json(value)
                case .removeHeader(let value): try Cloudflare.RulesetsRewriteRule.ActionParameters.Headers.RemoveHeader.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.RulesetsRewriteRule.ActionParameters.Headers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddStaticHeader: Hashable, Sendable, JSON.Coded {
        public let operation: Cloudflare.RulesetsRewriteRule.ActionParameters.Headers.AddStaticHeader.Operation
        public var value: String

        public init(value: String) {
            self.value = value
            self.operation = .add
        }

        private init(operation: Cloudflare.RulesetsRewriteRule.ActionParameters.Headers.AddStaticHeader.Operation, value: String) {
            self.operation = operation
            self.value = value
        }
    }
}

extension Cloudflare.RulesetsRewriteRule.ActionParameters.Headers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddDynamicHeader: Hashable, Sendable, JSON.Coded {
        public var expression: String
        public let operation: Cloudflare.RulesetsRewriteRule.ActionParameters.Headers.AddDynamicHeader.Operation

        public init(expression: String) {
            self.expression = expression
            self.operation = .add
        }

        private init(expression: String, operation: Cloudflare.RulesetsRewriteRule.ActionParameters.Headers.AddDynamicHeader.Operation) {
            self.expression = expression
            self.operation = operation
        }
    }
}

extension Cloudflare.RulesetsRewriteRule.ActionParameters.Headers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetStaticHeader: Hashable, Sendable, JSON.Coded {
        public let operation: Cloudflare.RulesetsRewriteRule.ActionParameters.Headers.SetStaticHeader.Operation
        public var value: String

        public init(value: String) {
            self.value = value
            self.operation = .set
        }

        private init(operation: Cloudflare.RulesetsRewriteRule.ActionParameters.Headers.SetStaticHeader.Operation, value: String) {
            self.operation = operation
            self.value = value
        }
    }
}

extension Cloudflare.RulesetsRewriteRule.ActionParameters.Headers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetDynamicHeader: Hashable, Sendable, JSON.Coded {
        public var expression: String
        public let operation: Cloudflare.RulesetsRewriteRule.ActionParameters.Headers.SetDynamicHeader.Operation

        public init(expression: String) {
            self.expression = expression
            self.operation = .set
        }

        private init(expression: String, operation: Cloudflare.RulesetsRewriteRule.ActionParameters.Headers.SetDynamicHeader.Operation) {
            self.expression = expression
            self.operation = operation
        }
    }
}

extension Cloudflare.RulesetsRewriteRule.ActionParameters.Headers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoveHeader: Hashable, Sendable, JSON.Coded {
        public let operation: Cloudflare.RulesetsRewriteRule.ActionParameters.Headers.RemoveHeader.Operation

        public init() {
            self.operation = .remove
        }

        private init(operation: Cloudflare.RulesetsRewriteRule.ActionParameters.Headers.RemoveHeader.Operation) {
            self.operation = operation
        }
    }
}

extension Cloudflare.RulesetsRewriteRule.ActionParameters {
    public enum Headers: Hashable, Sendable, JSON.Coded {
        indirect case addStaticHeader(Cloudflare.RulesetsRewriteRule.ActionParameters.Headers.AddStaticHeader)
        indirect case addDynamicHeader(Cloudflare.RulesetsRewriteRule.ActionParameters.Headers.AddDynamicHeader)
        indirect case setStaticHeader(Cloudflare.RulesetsRewriteRule.ActionParameters.Headers.SetStaticHeader)
        indirect case setDynamicHeader(Cloudflare.RulesetsRewriteRule.ActionParameters.Headers.SetDynamicHeader)
        indirect case removeHeader(Cloudflare.RulesetsRewriteRule.ActionParameters.Headers.RemoveHeader)
        case other(JSON)
    }
}

extension Cloudflare.RulesetsRewriteRule {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionParameters: Hashable, Sendable, JSON.Coded {
        public var headers: [String: Cloudflare.RulesetsRewriteRule.ActionParameters.Headers]?
        public var uri: Cloudflare.RulesetsRewriteUri?

        public init(headers: [String: Cloudflare.RulesetsRewriteRule.ActionParameters.Headers]? = nil, uri: Cloudflare.RulesetsRewriteUri? = nil) {
            self.headers = headers
            self.uri = uri
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TunnelMeshConfigurationResponse: Hashable, Sendable, JSON.Coded {
        public var configurationVersion: Int64
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var haMode: Cloudflare.TunnelMeshConfigurationResponse.HaMode
        public var natMode: Bool
        public var tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var config: Cloudflare.TunnelMeshConfigurationResponse.Config?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            configurationVersion: Int64,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            haMode: Cloudflare.TunnelMeshConfigurationResponse.HaMode,
            natMode: Bool,
            tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            config: Cloudflare.TunnelMeshConfigurationResponse.Config? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.configurationVersion = configurationVersion
            self.createdAt = createdAt
            self.haMode = haMode
            self.natMode = natMode
            self.tunnelId = tunnelId
            self.config = config
            self.updatedAt = updatedAt
        }
    }
}

extension Cloudflare.TunnelMeshConfigurationResponse.Config {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["fnr_id"]) { return .tunnelMeshAwsConfig(try Cloudflare.TunnelMeshAwsConfig.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["vips"]) { return .tunnelMeshLocalConfig(try Cloudflare.TunnelMeshLocalConfig.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .tunnelMeshAwsConfig(let value): try Cloudflare.TunnelMeshAwsConfig.coder.json(value)
                case .tunnelMeshLocalConfig(let value): try Cloudflare.TunnelMeshLocalConfig.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.TunnelMeshConfigurationResponse.HaMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "disabled": .disabled
            case "aws": .aws
            case "local": .local
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .disabled: "disabled"
        case .aws: "aws"
        case .local: "local"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TunnelMeshConfigurationResponse {
    public enum Config: Hashable, Sendable, JSON.Coded {
        indirect case tunnelMeshAwsConfig(Cloudflare.TunnelMeshAwsConfig)
        indirect case tunnelMeshLocalConfig(Cloudflare.TunnelMeshLocalConfig)
        case other(JSON)
    }
}

extension Cloudflare.TunnelMeshConfigurationResponse {
    public enum HaMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case disabled
        case aws
        case local
        case other(String)
    }
}

extension Cloudflare {
    public enum WorkersBindingKindFederatedCredential: Hashable, Sendable, JSON.Coded {
        indirect case workersBindingKindFederatedCredentialAws(Cloudflare.WorkersBindingKindFederatedCredentialAws)
        indirect case workersBindingKindFederatedCredentialGcp(Cloudflare.WorkersBindingKindFederatedCredentialGcp)
        indirect case workersBindingKindFederatedCredentialAnthropic(Cloudflare.WorkersBindingKindFederatedCredentialAnthropic)
        indirect case workersBindingKindFederatedCredentialOpenai(Cloudflare.WorkersBindingKindFederatedCredentialOpenai)
        indirect case workersBindingKindFederatedCredentialAzure(Cloudflare.WorkersBindingKindFederatedCredentialAzure)
        case other(JSON)
    }
}

extension Cloudflare.WorkersBindingKindFederatedCredential {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["provider"] == .string("aws") && json["type"] == .string("federated_credential") {
                    return .workersBindingKindFederatedCredentialAws(try Cloudflare.WorkersBindingKindFederatedCredentialAws.coder.parse(json: json))
                }
                if json.isObject && json["provider"] == .string("anthropic") && json["type"] == .string("federated_credential") {
                    return .workersBindingKindFederatedCredentialAnthropic(try Cloudflare.WorkersBindingKindFederatedCredentialAnthropic.coder.parse(json: json))
                }
                if json.isObject && json["provider"] == .string("openai") && json["type"] == .string("federated_credential") {
                    return .workersBindingKindFederatedCredentialOpenai(try Cloudflare.WorkersBindingKindFederatedCredentialOpenai.coder.parse(json: json))
                }
                if json.isObject && json["provider"] == .string("azure") && json["type"] == .string("federated_credential") {
                    return .workersBindingKindFederatedCredentialAzure(try Cloudflare.WorkersBindingKindFederatedCredentialAzure.coder.parse(json: json))
                }
                if json.isObject { return .workersBindingKindFederatedCredentialGcp(try Cloudflare.WorkersBindingKindFederatedCredentialGcp.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .workersBindingKindFederatedCredentialAws(let value): try Cloudflare.WorkersBindingKindFederatedCredentialAws.coder.json(value)
                case .workersBindingKindFederatedCredentialGcp(let value): try Cloudflare.WorkersBindingKindFederatedCredentialGcp.coder.json(value)
                case .workersBindingKindFederatedCredentialAnthropic(let value): try Cloudflare.WorkersBindingKindFederatedCredentialAnthropic.coder.json(value)
                case .workersBindingKindFederatedCredentialOpenai(let value): try Cloudflare.WorkersBindingKindFederatedCredentialOpenai.coder.json(value)
                case .workersBindingKindFederatedCredentialAzure(let value): try Cloudflare.WorkersBindingKindFederatedCredentialAzure.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RiskScoringRiskEventClusters: Hashable, Sendable, JSON.Coded {
        public var clusters: [Cloudflare.RiskScoringRiskEventCluster]
        public var email: String
        public var name: String
        public var rangeEventCount: Int64
        public var lastResetTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var riskLevel: Cloudflare.RiskScoringRiskEventClusters.RiskLevel?

        public init(
            clusters: [Cloudflare.RiskScoringRiskEventCluster],
            email: String,
            name: String,
            rangeEventCount: Int64,
            lastResetTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            riskLevel: Cloudflare.RiskScoringRiskEventClusters.RiskLevel? = nil
        ) {
            self.clusters = clusters
            self.email = email
            self.name = name
            self.rangeEventCount = rangeEventCount
            self.lastResetTime = lastResetTime
            self.riskLevel = riskLevel
        }
    }
}

extension Cloudflare.RiskScoringRiskEventClusters.RiskLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "info": .info
            case "low": .low
            case "medium": .medium
            case "high": .high
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .info: "info"
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .other(let value): value
        }
    }
}

extension Cloudflare.RiskScoringRiskEventClusters {
    public enum RiskLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case info
        case low
        case medium
        case high
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZoneAnalyticsApiUserZone: Hashable, Sendable, JSON.Coded {
        public var timeseries: [Cloudflare.ZoneAnalyticsApiUserPeriod]?
        public var totals: Cloudflare.ZoneAnalyticsApiUserPeriod?
        public var zoneId: String?

        public init(timeseries: [Cloudflare.ZoneAnalyticsApiUserPeriod]? = nil, totals: Cloudflare.ZoneAnalyticsApiUserPeriod? = nil, zoneId: String? = nil) {
            self.timeseries = timeseries
            self.totals = totals
            self.zoneId = zoneId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessPolicies: Hashable, Sendable, JSON.Coded {
        public var approvalGroups: [Cloudflare.AccessApprovalGroup]?
        public var approvalRequired: Bool?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var decision: Cloudflare.AccessPolicies.Decision?
        public var exclude: [Cloudflare.AccessRule]?
        public var id: String?
        public var include: [Cloudflare.AccessRule]?
        public var isolationRequired: Bool?
        public var name: String?
        public var precedence: Int64?
        public var purposeJustificationPrompt: String?
        public var purposeJustificationRequired: Bool?
        public var require: [Cloudflare.AccessRule]?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            approvalGroups: [Cloudflare.AccessApprovalGroup]? = nil,
            approvalRequired: Bool? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            decision: Cloudflare.AccessPolicies.Decision? = nil,
            exclude: [Cloudflare.AccessRule]? = nil,
            id: String? = nil,
            include: [Cloudflare.AccessRule]? = nil,
            isolationRequired: Bool? = nil,
            name: String? = nil,
            precedence: Int64? = nil,
            purposeJustificationPrompt: String? = nil,
            purposeJustificationRequired: Bool? = nil,
            require: [Cloudflare.AccessRule]? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.approvalGroups = approvalGroups
            self.approvalRequired = approvalRequired
            self.createdAt = createdAt
            self.decision = decision
            self.exclude = exclude
            self.id = id
            self.include = include
            self.isolationRequired = isolationRequired
            self.name = name
            self.precedence = precedence
            self.purposeJustificationPrompt = purposeJustificationPrompt
            self.purposeJustificationRequired = purposeJustificationRequired
            self.require = require
            self.updatedAt = updatedAt
        }
    }
}

extension Cloudflare.AccessPolicies.Decision {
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

extension Cloudflare.AccessPolicies {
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
    public struct AccessGroups3: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var exclude: [Cloudflare.AccessRule]?
        public var id: String?
        public var include: [Cloudflare.AccessRule]?
        public var name: String?
        public var require: [Cloudflare.AccessRule]?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            exclude: [Cloudflare.AccessRule]? = nil,
            id: String? = nil,
            include: [Cloudflare.AccessRule]? = nil,
            name: String? = nil,
            require: [Cloudflare.AccessRule]? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createdAt = createdAt
            self.exclude = exclude
            self.id = id
            self.include = include
            self.name = name
            self.require = require
            self.updatedAt = updatedAt
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TlsCertificatesAndHostnamesCustomCertificate: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var zoneId: String
        public var bundleMethod: Cloudflare.TlsCertificatesAndHostnamesCustomCertificate.BundleMethod?
        public var customCsrId: String?
        public var expiresOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var geoRestrictions: Cloudflare.TlsCertificatesAndHostnamesGeoRestrictions?
        public var hosts: [String]?
        public var issuer: String?
        public var keylessServer: Cloudflare.TlsCertificatesAndHostnamesKeylessCertificate?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var policyRestrictions: String?
        public var priority: Int64?
        public var signature: String?
        public var status: Cloudflare.TlsCertificatesAndHostnamesCustomCertificate.Status?
        public var uploadedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String,
            zoneId: String,
            bundleMethod: Cloudflare.TlsCertificatesAndHostnamesCustomCertificate.BundleMethod? = nil,
            customCsrId: String? = nil,
            expiresOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            geoRestrictions: Cloudflare.TlsCertificatesAndHostnamesGeoRestrictions? = nil,
            hosts: [String]? = nil,
            issuer: String? = nil,
            keylessServer: Cloudflare.TlsCertificatesAndHostnamesKeylessCertificate? = nil,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            policyRestrictions: String? = nil,
            priority: Int64? = nil,
            signature: String? = nil,
            status: Cloudflare.TlsCertificatesAndHostnamesCustomCertificate.Status? = nil,
            uploadedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.zoneId = zoneId
            self.bundleMethod = bundleMethod
            self.customCsrId = customCsrId
            self.expiresOn = expiresOn
            self.geoRestrictions = geoRestrictions
            self.hosts = hosts
            self.issuer = issuer
            self.keylessServer = keylessServer
            self.modifiedOn = modifiedOn
            self.policyRestrictions = policyRestrictions
            self.priority = priority
            self.signature = signature
            self.status = status
            self.uploadedOn = uploadedOn
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCustomCertificate.BundleMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ubiquitous": .ubiquitous
            case "optimal": .optimal
            case "force": .force
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ubiquitous: "ubiquitous"
        case .optimal: "optimal"
        case .force: "force"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCustomCertificate.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "expired": .expired
            case "deleted": .deleted
            case "pending": .pending
            case "initializing": .initializing
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .expired: "expired"
        case .deleted: "deleted"
        case .pending: "pending"
        case .initializing: "initializing"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCustomCertificate {
    public enum BundleMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ubiquitous
        case optimal
        case force
        case other(String)
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCustomCertificate {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case expired
        case deleted
        case pending
        case initializing
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZoneAnalyticsApiTotals: Hashable, Sendable, JSON.Coded {
        public var bandwidth: Cloudflare.ZoneAnalyticsApiBandwidth?
        public var pageviews: Cloudflare.ZoneAnalyticsApiPageviews?
        public var requests: Cloudflare.ZoneAnalyticsApiRequests?
        public var since: Cloudflare.ZoneAnalyticsApiSince?
        public var threats: Cloudflare.ZoneAnalyticsApiThreats?
        public var uniques: Cloudflare.ZoneAnalyticsApiUniques?
        public var until: Cloudflare.ZoneAnalyticsApiUntil?

        public init(
            bandwidth: Cloudflare.ZoneAnalyticsApiBandwidth? = nil,
            pageviews: Cloudflare.ZoneAnalyticsApiPageviews? = nil,
            requests: Cloudflare.ZoneAnalyticsApiRequests? = nil,
            since: Cloudflare.ZoneAnalyticsApiSince? = nil,
            threats: Cloudflare.ZoneAnalyticsApiThreats? = nil,
            uniques: Cloudflare.ZoneAnalyticsApiUniques? = nil,
            until: Cloudflare.ZoneAnalyticsApiUntil? = nil
        ) {
            self.bandwidth = bandwidth
            self.pageviews = pageviews
            self.requests = requests
            self.since = since
            self.threats = threats
            self.uniques = uniques
            self.until = until
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RlanalyticsRateLimitAnalyticsRuleRollup: Hashable, Sendable, JSON.Coded {
        public var actions: Cloudflare.RlanalyticsRateLimitAnalyticsActionCounters
        public var colos: [String: Cloudflare.RlanalyticsRateLimitAnalyticsColoEntry]
        public var versions: Int64

        public init(actions: Cloudflare.RlanalyticsRateLimitAnalyticsActionCounters, colos: [String: Cloudflare.RlanalyticsRateLimitAnalyticsColoEntry], versions: Int64) {
            self.actions = actions
            self.colos = colos
            self.versions = versions
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VulnScannerBolaTestStep: Hashable, Sendable, JSON.Coded {
        public var assertions: [Cloudflare.VulnScannerBolaTestAssertion]
        public var errors: [Cloudflare.VulnScannerBolaTestError]?
        public var request: Cloudflare.VulnScannerBolaTestStep.Request?
        public var response: Cloudflare.VulnScannerBolaTestStep.Response?

        public init(
            assertions: [Cloudflare.VulnScannerBolaTestAssertion],
            errors: [Cloudflare.VulnScannerBolaTestError]? = nil,
            request: Cloudflare.VulnScannerBolaTestStep.Request? = nil,
            response: Cloudflare.VulnScannerBolaTestStep.Response? = nil
        ) {
            self.assertions = assertions
            self.errors = errors
            self.request = request
            self.response = response
        }
    }
}

extension Cloudflare.VulnScannerBolaTestStep.Request.Method {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GET": .get
            case "DELETE": .delete
            case "PATCH": .patch
            case "POST": .post
            case "PUT": .put
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .get: "GET"
        case .delete: "DELETE"
        case .patch: "PATCH"
        case .post: "POST"
        case .put: "PUT"
        case .other(let value): value
        }
    }
}

extension Cloudflare.VulnScannerBolaTestStep.Request {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case delete
        case patch
        case post
        case put
        case other(String)
    }
}

extension Cloudflare.VulnScannerBolaTestStep {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Request: Hashable, Sendable, JSON.Coded {
        public var credentialSet: Cloudflare.VulnScannerBolaTestCredentialSet
        public var headerNames: [String]
        public var method: Cloudflare.VulnScannerBolaTestStep.Request.Method
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var variableCaptures: [Cloudflare.VulnScannerBolaVariableCapture]
        public var body: JSON?

        public init(
            credentialSet: Cloudflare.VulnScannerBolaTestCredentialSet,
            headerNames: [String],
            method: Cloudflare.VulnScannerBolaTestStep.Request.Method,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            variableCaptures: [Cloudflare.VulnScannerBolaVariableCapture],
            body: JSON? = nil
        ) {
            self.credentialSet = credentialSet
            self.headerNames = headerNames
            self.method = method
            self.url = url
            self.variableCaptures = variableCaptures
            self.body = body
        }
    }
}

extension Cloudflare.VulnScannerBolaTestStep {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Response: Hashable, Sendable, JSON.Coded {
        public var body: Cloudflare.VulnScannerBolaBodyResponse
        public var headerNames: [String]
        public var status: Int64
        public var statusText: String?

        public init(body: Cloudflare.VulnScannerBolaBodyResponse, headerNames: [String], status: Int64, statusText: String? = nil) {
            self.body = body
            self.headerNames = headerNames
            self.status = status
            self.statusText = statusText
        }
    }
}
