public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_7
public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogpushLogpushJobResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.LogpushLogpushJobResponseSingle.Success
        public var result: Cloudflare.LogpushLogpushJobResponseSingle.Result?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.LogpushLogpushJobResponseSingle.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.LogpushLogpushJobResponseSingle.Success,
            result: Cloudflare.LogpushLogpushJobResponseSingle.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.LogpushLogpushJobResponseSingle.Success {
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

extension Cloudflare.LogpushLogpushJobResponseSingle.Result.Dataset {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "access_requests": .accessRequests
            case "account_abuse_protection_events": .accountAbuseProtectionEvents
            case "ai_gateway_events": .aiGatewayEvents
            case "audit_logs": .auditLogs
            case "audit_logs_v2": .auditLogsV2
            case "biso_user_actions": .bisoUserActions
            case "casb_findings": .casbFindings
            case "device_posture_results": .devicePostureResults
            case "dex_application_tests": .dexApplicationTests
            case "dex_device_state_events": .dexDeviceStateEvents
            case "dlp_forensic_copies": .dlpForensicCopies
            case "dns_firewall_logs": .dnsFirewallLogs
            case "dns_logs": .dnsLogs
            case "email_security_alerts": .emailSecurityAlerts
            case "email_security_post_delivery_events": .emailSecurityPostDeliveryEvents
            case "firewall_events": .firewallEvents
            case "gateway_dns": .gatewayDns
            case "gateway_http": .gatewayHttp
            case "gateway_network": .gatewayNetwork
            case "http_requests": .httpRequests
            case "ipsec_logs": .ipsecLogs
            case "magic_bgp_logs": .magicBgpLogs
            case "magic_ids_detections": .magicIdsDetections
            case "mcp_portal_logs": .mcpPortalLogs
            case "mnm_flow_logs": .mnmFlowLogs
            case "nel_reports": .nelReports
            case "network_analytics_logs": .networkAnalyticsLogs
            case "page_shield_events": .pageShieldEvents
            case "sinkhole_http_logs": .sinkholeHttpLogs
            case "spectrum_events": .spectrumEvents
            case "ssh_logs": .sshLogs
            case "turnstile_events": .turnstileEvents
            case "warp_config_changes": .warpConfigChanges
            case "warp_toggle_changes": .warpToggleChanges
            case "websocket_analytics": .websocketAnalytics
            case "workers_trace_events": .workersTraceEvents
            case "zaraz_events": .zarazEvents
            case "zero_trust_network_sessions": .zeroTrustNetworkSessions
            case "zero_trust_risk_events": .zeroTrustRiskEvents
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accessRequests: "access_requests"
        case .accountAbuseProtectionEvents: "account_abuse_protection_events"
        case .aiGatewayEvents: "ai_gateway_events"
        case .auditLogs: "audit_logs"
        case .auditLogsV2: "audit_logs_v2"
        case .bisoUserActions: "biso_user_actions"
        case .casbFindings: "casb_findings"
        case .devicePostureResults: "device_posture_results"
        case .dexApplicationTests: "dex_application_tests"
        case .dexDeviceStateEvents: "dex_device_state_events"
        case .dlpForensicCopies: "dlp_forensic_copies"
        case .dnsFirewallLogs: "dns_firewall_logs"
        case .dnsLogs: "dns_logs"
        case .emailSecurityAlerts: "email_security_alerts"
        case .emailSecurityPostDeliveryEvents: "email_security_post_delivery_events"
        case .firewallEvents: "firewall_events"
        case .gatewayDns: "gateway_dns"
        case .gatewayHttp: "gateway_http"
        case .gatewayNetwork: "gateway_network"
        case .httpRequests: "http_requests"
        case .ipsecLogs: "ipsec_logs"
        case .magicBgpLogs: "magic_bgp_logs"
        case .magicIdsDetections: "magic_ids_detections"
        case .mcpPortalLogs: "mcp_portal_logs"
        case .mnmFlowLogs: "mnm_flow_logs"
        case .nelReports: "nel_reports"
        case .networkAnalyticsLogs: "network_analytics_logs"
        case .pageShieldEvents: "page_shield_events"
        case .sinkholeHttpLogs: "sinkhole_http_logs"
        case .spectrumEvents: "spectrum_events"
        case .sshLogs: "ssh_logs"
        case .turnstileEvents: "turnstile_events"
        case .warpConfigChanges: "warp_config_changes"
        case .warpToggleChanges: "warp_toggle_changes"
        case .websocketAnalytics: "websocket_analytics"
        case .workersTraceEvents: "workers_trace_events"
        case .zarazEvents: "zaraz_events"
        case .zeroTrustNetworkSessions: "zero_trust_network_sessions"
        case .zeroTrustRiskEvents: "zero_trust_risk_events"
        case .other(let value): value
        }
    }
}

extension Cloudflare.LogpushLogpushJobResponseSingle.Result.Frequency {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "high": .high
            case "low": .low
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .high: "high"
        case .low: "low"
        case .other(let value): value
        }
    }
}

extension Cloudflare.LogpushLogpushJobResponseSingle.Result {
    public enum Dataset: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accessRequests
        case accountAbuseProtectionEvents
        case aiGatewayEvents
        case auditLogs
        case auditLogsV2
        case bisoUserActions
        case casbFindings
        case devicePostureResults
        case dexApplicationTests
        case dexDeviceStateEvents
        case dlpForensicCopies
        case dnsFirewallLogs
        case dnsLogs
        case emailSecurityAlerts
        case emailSecurityPostDeliveryEvents
        case firewallEvents
        case gatewayDns
        case gatewayHttp
        case gatewayNetwork
        case httpRequests
        case ipsecLogs
        case magicBgpLogs
        case magicIdsDetections
        case mcpPortalLogs
        case mnmFlowLogs
        case nelReports
        case networkAnalyticsLogs
        case pageShieldEvents
        case sinkholeHttpLogs
        case spectrumEvents
        case sshLogs
        case turnstileEvents
        case warpConfigChanges
        case warpToggleChanges
        case websocketAnalytics
        case workersTraceEvents
        case zarazEvents
        case zeroTrustNetworkSessions
        case zeroTrustRiskEvents
        case other(String)
    }
}

extension Cloudflare.LogpushLogpushJobResponseSingle.Result {
    public enum Frequency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case high
        case low
        case other(String)
    }
}

extension Cloudflare.LogpushLogpushJobResponseSingle.Result: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "dataset": dataset as Any,
                "destinationConf": destinationConf.map { _ in "hidden" } as Any,
                "destinationName": destinationName as Any,
                "enabled": enabled as Any,
                "errorMessage": errorMessage as Any,
                "filterAttackTraffic": filterAttackTraffic as Any,
                "frequency": frequency as Any,
                "id": id as Any,
                "kind": kind as Any,
                "lastComplete": lastComplete as Any,
                "lastError": lastError as Any,
                "logpullOptions": logpullOptions as Any,
                "maxUploadBytes": maxUploadBytes as Any,
                "maxUploadIntervalSeconds": maxUploadIntervalSeconds as Any,
                "maxUploadRecords": maxUploadRecords as Any,
                "name": name as Any,
                "outputOptions": outputOptions as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare.LogpushLogpushJobResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.LogpushLogpushJobResponseSingle {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var dataset: Cloudflare.LogpushLogpushJobResponseSingle.Result.Dataset?
        public var destinationConf: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var destinationName: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var enabled: Bool?
        public var errorMessage: String?
        public var filterAttackTraffic: Bool?
        public var frequency: Cloudflare.LogpushLogpushJobResponseSingle.Result.Frequency?
        public var id: Int64?
        public var kind: String?
        public var lastComplete: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lastError: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var logpullOptions: String?
        public var maxUploadBytes: Cloudflare.LogpushMaxUploadBytes?
        public var maxUploadIntervalSeconds: Cloudflare.LogpushMaxUploadIntervalSeconds?
        public var maxUploadRecords: Cloudflare.LogpushMaxUploadRecords?
        public var name: String?
        public var outputOptions: Cloudflare.LogpushOutputOptions?

        public init(
            dataset: Cloudflare.LogpushLogpushJobResponseSingle.Result.Dataset? = nil,
            destinationConf: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            destinationName: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            enabled: Bool? = nil,
            errorMessage: String? = nil,
            filterAttackTraffic: Bool? = nil,
            frequency: Cloudflare.LogpushLogpushJobResponseSingle.Result.Frequency? = nil,
            id: Int64? = nil,
            kind: String? = nil,
            lastComplete: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastError: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            logpullOptions: String? = nil,
            maxUploadBytes: Cloudflare.LogpushMaxUploadBytes? = nil,
            maxUploadIntervalSeconds: Cloudflare.LogpushMaxUploadIntervalSeconds? = nil,
            maxUploadRecords: Cloudflare.LogpushMaxUploadRecords? = nil,
            name: String? = nil,
            outputOptions: Cloudflare.LogpushOutputOptions? = nil
        ) {
            self.dataset = dataset
            self.destinationConf = destinationConf
            self.destinationName = destinationName
            self.enabled = enabled
            self.errorMessage = errorMessage
            self.filterAttackTraffic = filterAttackTraffic
            self.frequency = frequency
            self.id = id
            self.kind = kind
            self.lastComplete = lastComplete
            self.lastError = lastError
            self.logpullOptions = logpullOptions
            self.maxUploadBytes = maxUploadBytes
            self.maxUploadIntervalSeconds = maxUploadIntervalSeconds
            self.maxUploadRecords = maxUploadRecords
            self.name = name
            self.outputOptions = outputOptions
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogpushValidateOwnershipResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.LogpushValidateOwnershipResponse.Success
        public var result: Cloudflare.LogpushValidateOwnershipResponse.Result?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.LogpushValidateOwnershipResponse.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.LogpushValidateOwnershipResponse.Success,
            result: Cloudflare.LogpushValidateOwnershipResponse.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.LogpushValidateOwnershipResponse.Success {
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

extension Cloudflare.LogpushValidateOwnershipResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.LogpushValidateOwnershipResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var valid: Bool?

        public init(valid: Bool? = nil) {
            self.valid = valid
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogpushGetOwnershipResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.LogpushGetOwnershipResponse.Success
        public var result: Cloudflare.LogpushGetOwnershipResponse.Result?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.LogpushGetOwnershipResponse.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.LogpushGetOwnershipResponse.Success, result: Cloudflare.LogpushGetOwnershipResponse.Result?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.LogpushGetOwnershipResponse.Success {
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

extension Cloudflare.LogpushGetOwnershipResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.LogpushGetOwnershipResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var filename: String?
        public var message: String?
        public var valid: Bool?

        public init(filename: String? = nil, message: String? = nil, valid: Bool? = nil) {
            self.filename = filename
            self.message = message
            self.valid = valid
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogpushTransformerPreviewResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.LogpushTransformerPreviewResponse.Success
        public var result: [JSON]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [JSON]? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.LogpushTransformerPreviewResponse.Success, result: [JSON]?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.LogpushTransformerPreviewResponse.Success {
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

extension Cloudflare.LogpushTransformerPreviewResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogpushTransformerContentResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.LogpushTransformerContentResponse.Success
        public var result: Cloudflare.LogpushTransformerContentResponse.Result?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.LogpushTransformerContentResponse.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.LogpushTransformerContentResponse.Success,
            result: Cloudflare.LogpushTransformerContentResponse.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.LogpushTransformerContentResponse.Success {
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

extension Cloudflare.LogpushTransformerContentResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.LogpushTransformerContentResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var content: String?

        public init(content: String? = nil) {
            self.content = content
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogpushTransformerVersionResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.LogpushTransformerVersionResponseCollection.Success
        public var result: [Cloudflare.LogpushTransformerVersion]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.LogpushTransformerVersion]? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.LogpushTransformerVersionResponseCollection.Success,
            result: [Cloudflare.LogpushTransformerVersion]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.LogpushTransformerVersionResponseCollection.Success {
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

extension Cloudflare.LogpushTransformerVersionResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogpushTransformerResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.LogpushTransformerResponseCollection.Success
        public var result: [Cloudflare.LogpushTransformer]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.LogpushTransformer]? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.LogpushTransformerResponseCollection.Success, result: [Cloudflare.LogpushTransformer]?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.LogpushTransformerResponseCollection.Success {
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

extension Cloudflare.LogpushTransformerResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogpushTransformerResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.LogpushTransformerResponseSingle.Success
        public var result: Cloudflare.LogpushTransformer?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.LogpushTransformer? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.LogpushTransformerResponseSingle.Success, result: Cloudflare.LogpushTransformer?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.LogpushTransformerResponseSingle.Success {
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

extension Cloudflare.LogpushTransformerResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogpushTransformerDeleteResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.LogpushTransformerDeleteResponse.Success
        public var result: Cloudflare.LogpushTransformerDeleteResponse.Result?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.LogpushTransformerDeleteResponse.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.LogpushTransformerDeleteResponse.Success,
            result: Cloudflare.LogpushTransformerDeleteResponse.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.LogpushTransformerDeleteResponse.Success {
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

extension Cloudflare.LogpushTransformerDeleteResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.LogpushTransformerDeleteResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var id: Int64?

        public init(id: Int64? = nil) {
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogpushDestinationExistsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.LogpushDestinationExistsResponse.Success
        public var result: Cloudflare.LogpushDestinationExistsResponse.Result?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.LogpushDestinationExistsResponse.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.LogpushDestinationExistsResponse.Success,
            result: Cloudflare.LogpushDestinationExistsResponse.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.LogpushDestinationExistsResponse.Success {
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

extension Cloudflare.LogpushDestinationExistsResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.LogpushDestinationExistsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var exists: Bool?

        public init(exists: Bool? = nil) {
            self.exists = exists
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogpushValidateResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.LogpushValidateResponse.Success
        public var result: Cloudflare.LogpushValidateResponse.Result?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.LogpushValidateResponse.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.LogpushValidateResponse.Success, result: Cloudflare.LogpushValidateResponse.Result?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.LogpushValidateResponse.Success {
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

extension Cloudflare.LogpushValidateResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.LogpushValidateResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var message: String?
        public var valid: Bool?

        public init(message: String? = nil, valid: Bool? = nil) {
            self.message = message
            self.valid = valid
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogcontrolCmbConfigResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.LogcontrolCmbConfigResponseSingle.Success
        public var result: Cloudflare.LogcontrolCmbConfigResponseSingle.Result?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.LogcontrolCmbConfigResponseSingle.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.LogcontrolCmbConfigResponseSingle.Success,
            result: Cloudflare.LogcontrolCmbConfigResponseSingle.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.LogcontrolCmbConfigResponseSingle.Success {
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

extension Cloudflare.LogcontrolCmbConfigResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.LogcontrolCmbConfigResponseSingle {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var allowOutOfRegionAccess: Bool?
        public var regions: String?

        public init(allowOutOfRegionAccess: Bool? = nil, regions: String? = nil) {
            self.allowOutOfRegionAccess = allowOutOfRegionAccess
            self.regions = regions
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LexDatasetDetailResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.LexV4Error2]
        public var messages: [String]
        public var success: Bool
        public var result: Cloudflare.LexDatasetResponse?

        public init(errors: [Cloudflare.LexV4Error2], messages: [String], success: Bool, result: Cloudflare.LexDatasetResponse? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicAppsCollectionResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: [Cloudflare.MagicApp]
        public let success: Cloudflare.MagicAppsCollectionResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: [Cloudflare.MagicApp]) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: [Cloudflare.MagicApp], success: Cloudflare.MagicAppsCollectionResponse.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.MagicAppsCollectionResponse.Success {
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

extension Cloudflare.MagicAppsCollectionResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicMagicBgpSettingsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.MagicBgpSettings
        public let success: Cloudflare.MagicMagicBgpSettingsResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.MagicBgpSettings) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.MagicBgpSettings, success: Cloudflare.MagicMagicBgpSettingsResponse.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.MagicMagicBgpSettingsResponse.Success {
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

extension Cloudflare.MagicMagicBgpSettingsResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
