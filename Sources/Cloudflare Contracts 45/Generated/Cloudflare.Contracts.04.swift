public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_7
public import Coder
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension CloudflareContracts45.Logpush.Datasets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Fields: Fields.Interface, Sendable {
        public protocol Interface {
            func get(accountOrZone: String, accountOrZoneId: String, datasetId: String) async throws(Cloudflare.Failure) -> Cloudflare.LogpushLogpushFieldResponseCollection
        }
    }
}

extension CloudflareContracts45.Logpush.Datasets.Fields: HTTP.Interface {}

extension CloudflareContracts45.Logpush.Datasets.Fields.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/logpush/datasets/{}/fields", "client/v4/zones/{}/logpush/datasets/{}/fields")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "logpush/datasets"
        \.datasetId
        "fields"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LogpushLogpushFieldResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LogpushLogpushFieldResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts45.Logpush.Datasets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Jobs: Jobs.Interface, Sendable {
        public protocol Interface {
            func list(accountOrZone: String, accountOrZoneId: String, datasetId: String) async throws(Cloudflare.Failure) -> Cloudflare.LogpushLogpushJobResponseCollection
        }
    }
}

extension CloudflareContracts45.Logpush.Datasets.Jobs: HTTP.Interface {}

extension CloudflareContracts45.Logpush.Datasets.Jobs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/logpush/datasets/{}/jobs", "client/v4/zones/{}/logpush/datasets/{}/jobs")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "logpush/datasets"
        \.datasetId
        "jobs"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LogpushLogpushJobResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LogpushLogpushJobResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts45.Logpush {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Datasets: Datasets.Interface, Sendable {
        public protocol Interface {
            var fields: CloudflareContracts45.Logpush.Datasets.Fields { get }
            var jobs: CloudflareContracts45.Logpush.Datasets.Jobs { get }
        }
    }
}

extension CloudflareContracts45.Logpush.Datasets: HTTP.Interface {}

extension CloudflareContracts45.Logpush {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Jobs: Jobs.Interface, Sendable {
        public protocol Interface {
            func list(accountOrZone: String, accountOrZoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.LogpushLogpushJobResponseCollection
            func create(
                accountOrZone: String,
                accountOrZoneId: String,
                _ request: CloudflareContracts45.Logpush.Jobs.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.LogpushLogpushJobResponseSingle
            func get(accountOrZone: String, accountOrZoneId: String, jobId: Int64) async throws(Cloudflare.Failure) -> Cloudflare.LogpushLogpushJobResponseSingle
            func replace(
                accountOrZone: String,
                accountOrZoneId: String,
                jobId: Int64,
                _ request: CloudflareContracts45.Logpush.Jobs.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.LogpushLogpushJobResponseSingle
            func delete(accountOrZone: String, accountOrZoneId: String, jobId: Int64) async throws(Cloudflare.Failure) -> CloudflareContracts45.Logpush.Jobs.Reply.Delete
        }
    }
}

extension CloudflareContracts45.Logpush.Jobs: HTTP.Interface {}

extension CloudflareContracts45.Logpush.Jobs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/logpush/jobs", "client/v4/zones/{}/logpush/jobs")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "logpush/jobs"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LogpushLogpushJobResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LogpushLogpushJobResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts45.Logpush.Jobs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("client/v4/accounts/{}/logpush/jobs", "client/v4/zones/{}/logpush/jobs")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "logpush/jobs"
        HTTP.Body.json(CloudflareContracts45.Logpush.Jobs.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LogpushLogpushJobResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LogpushLogpushJobResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts45.Logpush.Jobs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/logpush/jobs/{}", "client/v4/zones/{}/logpush/jobs/{}")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "logpush/jobs"
        \.jobId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LogpushLogpushJobResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LogpushLogpushJobResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts45.Logpush.Jobs.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("client/v4/accounts/{}/logpush/jobs/{}", "client/v4/zones/{}/logpush/jobs/{}")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "logpush/jobs"
        \.jobId
        HTTP.Body.json(CloudflareContracts45.Logpush.Jobs.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LogpushLogpushJobResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LogpushLogpushJobResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts45.Logpush.Jobs.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("client/v4/accounts/{}/logpush/jobs/{}", "client/v4/zones/{}/logpush/jobs/{}")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "logpush/jobs"
        \.jobId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts45.Logpush.Jobs.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts45.Logpush.Jobs.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts45.Logpush.Jobs {
    public enum Request {}
}

extension CloudflareContracts45.Logpush.Jobs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var destinationConf: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var dataset: CloudflareContracts45.Logpush.Jobs.Request.Create.Dataset?
        public var enabled: Bool?
        public var filter: String?
        public var filterAttackTraffic: Bool?
        public var frequency: CloudflareContracts45.Logpush.Jobs.Request.Create.Frequency?
        public var kind: String?
        public var logpullOptions: String?
        public var maxUploadBytes: Cloudflare.LogpushMaxUploadBytes?
        public var maxUploadIntervalSeconds: Cloudflare.LogpushMaxUploadIntervalSeconds?
        public var maxUploadRecords: Cloudflare.LogpushMaxUploadRecords?
        public var name: String?
        public var outputOptions: Cloudflare.LogpushOutputOptions?
        public var ownershipChallenge: String?

        public init(
            destinationConf: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            dataset: CloudflareContracts45.Logpush.Jobs.Request.Create.Dataset? = nil,
            enabled: Bool? = nil,
            filter: String? = nil,
            filterAttackTraffic: Bool? = nil,
            frequency: CloudflareContracts45.Logpush.Jobs.Request.Create.Frequency? = nil,
            kind: String? = nil,
            logpullOptions: String? = nil,
            maxUploadBytes: Cloudflare.LogpushMaxUploadBytes? = nil,
            maxUploadIntervalSeconds: Cloudflare.LogpushMaxUploadIntervalSeconds? = nil,
            maxUploadRecords: Cloudflare.LogpushMaxUploadRecords? = nil,
            name: String? = nil,
            outputOptions: Cloudflare.LogpushOutputOptions? = nil,
            ownershipChallenge: String? = nil
        ) {
            self.destinationConf = destinationConf
            self.dataset = dataset
            self.enabled = enabled
            self.filter = filter
            self.filterAttackTraffic = filterAttackTraffic
            self.frequency = frequency
            self.kind = kind
            self.logpullOptions = logpullOptions
            self.maxUploadBytes = maxUploadBytes
            self.maxUploadIntervalSeconds = maxUploadIntervalSeconds
            self.maxUploadRecords = maxUploadRecords
            self.name = name
            self.outputOptions = outputOptions
            self.ownershipChallenge = ownershipChallenge
        }
    }
}

extension CloudflareContracts45.Logpush.Jobs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var destinationConf: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var enabled: Bool?
        public var filter: String?
        public var filterAttackTraffic: Bool?
        public var frequency: CloudflareContracts45.Logpush.Jobs.Request.Replace.Frequency?
        public var kind: String?
        public var logpullOptions: String?
        public var maxUploadBytes: Cloudflare.LogpushMaxUploadBytes?
        public var maxUploadIntervalSeconds: Cloudflare.LogpushMaxUploadIntervalSeconds?
        public var maxUploadRecords: Cloudflare.LogpushMaxUploadRecords?
        public var name: String?
        public var outputOptions: Cloudflare.LogpushOutputOptions?
        public var ownershipChallenge: String?

        public init(
            destinationConf: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            enabled: Bool? = nil,
            filter: String? = nil,
            filterAttackTraffic: Bool? = nil,
            frequency: CloudflareContracts45.Logpush.Jobs.Request.Replace.Frequency? = nil,
            kind: String? = nil,
            logpullOptions: String? = nil,
            maxUploadBytes: Cloudflare.LogpushMaxUploadBytes? = nil,
            maxUploadIntervalSeconds: Cloudflare.LogpushMaxUploadIntervalSeconds? = nil,
            maxUploadRecords: Cloudflare.LogpushMaxUploadRecords? = nil,
            name: String? = nil,
            outputOptions: Cloudflare.LogpushOutputOptions? = nil,
            ownershipChallenge: String? = nil
        ) {
            self.destinationConf = destinationConf
            self.enabled = enabled
            self.filter = filter
            self.filterAttackTraffic = filterAttackTraffic
            self.frequency = frequency
            self.kind = kind
            self.logpullOptions = logpullOptions
            self.maxUploadBytes = maxUploadBytes
            self.maxUploadIntervalSeconds = maxUploadIntervalSeconds
            self.maxUploadRecords = maxUploadRecords
            self.name = name
            self.outputOptions = outputOptions
            self.ownershipChallenge = ownershipChallenge
        }
    }
}

extension CloudflareContracts45.Logpush.Jobs {
    public enum Reply {}
}

extension CloudflareContracts45.Logpush.Jobs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts45.Logpush.Jobs.Reply.Delete.Success
        public var result: Cloudflare.Result39?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.Result39? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: CloudflareContracts45.Logpush.Jobs.Reply.Delete.Success, result: Cloudflare.Result39?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts45.Logpush.Jobs.Request.Create.Dataset {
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

extension CloudflareContracts45.Logpush.Jobs.Request.Create.Frequency {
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

extension CloudflareContracts45.Logpush.Jobs.Request.Create {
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

extension CloudflareContracts45.Logpush.Jobs.Request.Create {
    public enum Frequency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case high
        case low
        case other(String)
    }
}

extension CloudflareContracts45.Logpush.Jobs.Request.Create: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "destinationConf": "hidden",
                "dataset": dataset as Any,
                "enabled": enabled as Any,
                "filter": filter as Any,
                "filterAttackTraffic": filterAttackTraffic as Any,
                "frequency": frequency as Any,
                "kind": kind as Any,
                "logpullOptions": logpullOptions as Any,
                "maxUploadBytes": maxUploadBytes as Any,
                "maxUploadIntervalSeconds": maxUploadIntervalSeconds as Any,
                "maxUploadRecords": maxUploadRecords as Any,
                "name": name as Any,
                "outputOptions": outputOptions as Any,
                "ownershipChallenge": ownershipChallenge.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension CloudflareContracts45.Logpush.Jobs.Request.Replace.Frequency {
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

extension CloudflareContracts45.Logpush.Jobs.Request.Replace {
    public enum Frequency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case high
        case low
        case other(String)
    }
}

extension CloudflareContracts45.Logpush.Jobs.Request.Replace: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "destinationConf": destinationConf.map { _ in "hidden" } as Any,
                "enabled": enabled as Any,
                "filter": filter as Any,
                "filterAttackTraffic": filterAttackTraffic as Any,
                "frequency": frequency as Any,
                "kind": kind as Any,
                "logpullOptions": logpullOptions as Any,
                "maxUploadBytes": maxUploadBytes as Any,
                "maxUploadIntervalSeconds": maxUploadIntervalSeconds as Any,
                "maxUploadRecords": maxUploadRecords as Any,
                "name": name as Any,
                "outputOptions": outputOptions as Any,
                "ownershipChallenge": ownershipChallenge.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension CloudflareContracts45.Logpush.Jobs.Reply.Delete.Success {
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

extension CloudflareContracts45.Logpush.Jobs.Reply.Delete {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts45.Logpush.Ownership {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Validate: Validate.Interface, Sendable {
        public protocol Interface {
            func create(
                accountOrZone: String,
                accountOrZoneId: String,
                _ request: CloudflareContracts45.Logpush.Ownership.Validate.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.LogpushValidateOwnershipResponse
        }
    }
}

extension CloudflareContracts45.Logpush.Ownership.Validate: HTTP.Interface {}

extension CloudflareContracts45.Logpush.Ownership.Validate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("client/v4/accounts/{}/logpush/ownership/validate", "client/v4/zones/{}/logpush/ownership/validate")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "logpush/ownership/validate"
        HTTP.Body.json(CloudflareContracts45.Logpush.Ownership.Validate.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LogpushValidateOwnershipResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LogpushValidateOwnershipResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts45.Logpush.Ownership.Validate {
    public enum Request {}
}

extension CloudflareContracts45.Logpush.Ownership.Validate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var destinationConf: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var ownershipChallenge: String

        public init(destinationConf: Coder::Coder.Text<IETF.RFC.`3986`.URI>, ownershipChallenge: String) {
            self.destinationConf = destinationConf
            self.ownershipChallenge = ownershipChallenge
        }
    }
}

extension CloudflareContracts45.Logpush.Ownership.Validate.Request.Create: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "destinationConf": "hidden",
                "ownershipChallenge": "hidden",
            ],
            displayStyle: .struct
        )
    }
}
