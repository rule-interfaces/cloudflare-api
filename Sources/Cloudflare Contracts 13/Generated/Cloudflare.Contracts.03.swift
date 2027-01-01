public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_12
public import Cloudflare_Types_5
public import Cloudflare_Types_6
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts13.Accounts.Alerting.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Policies: Policies.Interface, Sendable {
        public protocol Interface {
            var email: CloudflareContracts13.Accounts.Alerting.V3.Policies.Email { get }
            func list(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.AaaPoliciesComponentsSchemasResponseCollection
            func create(accountId: String, _ request: CloudflareContracts13.Accounts.Alerting.V3.Policies.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.AaaIdResponse
            func get(accountId: String, policyId: String) async throws(Cloudflare.Failure) -> Cloudflare.AaaSingleResponse
            func replace(
                accountId: String,
                policyId: String,
                _ request: CloudflareContracts13.Accounts.Alerting.V3.Policies.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.AaaIdResponse
            func delete(accountId: String, policyId: String) async throws(Cloudflare.Failure) -> Cloudflare.AaaApiResponseCollection
            func test(
                accountId: String,
                policyId: String,
                _ request: CloudflareContracts13.Accounts.Alerting.V3.Policies.Request.Test
            ) async throws(Cloudflare.Failure) -> Cloudflare.AaaApiResponseCommon2
        }
    }
}

extension CloudflareContracts13.Accounts.Alerting.V3.Policies: HTTP.Interface {}

extension CloudflareContracts13.Accounts.Alerting.V3.Policies.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "alerting/v3/policies"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AaaPoliciesComponentsSchemasResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AaaPoliciesComponentsSchemasResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts13.Accounts.Alerting.V3.Policies.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "alerting/v3/policies"
        HTTP.Body.json(CloudflareContracts13.Accounts.Alerting.V3.Policies.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AaaIdResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AaaIdResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts13.Accounts.Alerting.V3.Policies.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "alerting/v3/policies"
        \.policyId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AaaSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AaaSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts13.Accounts.Alerting.V3.Policies.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "alerting/v3/policies"
        \.policyId
        HTTP.Body.json(CloudflareContracts13.Accounts.Alerting.V3.Policies.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AaaIdResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AaaIdResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts13.Accounts.Alerting.V3.Policies.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "alerting/v3/policies"
        \.policyId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AaaApiResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AaaApiResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts13.Accounts.Alerting.V3.Policies.Test: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "alerting/v3/policies"
        \.policyId
        "test"
        HTTP.Body.json(CloudflareContracts13.Accounts.Alerting.V3.Policies.Request.Test.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AaaApiResponseCommon2.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AaaApiResponseCommon2.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts13.Accounts.Alerting.V3.Policies {
    public enum Request {}
}

extension CloudflareContracts13.Accounts.Alerting.V3.Policies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var alertType: CloudflareContracts13.Accounts.Alerting.V3.Policies.Request.Create.AlertType
        public var enabled: Bool
        public var mechanisms: Cloudflare.AaaMechanisms
        public var name: String
        public var alertInterval: String?
        public var description: String?
        public var filters: Cloudflare.AaaFilters?

        @inline(never)
        public init(
            alertType: CloudflareContracts13.Accounts.Alerting.V3.Policies.Request.Create.AlertType,
            enabled: Bool,
            mechanisms: Cloudflare.AaaMechanisms,
            name: String,
            alertInterval: String? = nil,
            description: String? = nil,
            filters: Cloudflare.AaaFilters? = nil
        ) {
            self.alertType = alertType
            self.enabled = enabled
            self.mechanisms = mechanisms
            self.name = name
            self.alertInterval = alertInterval
            self.description = description
            self.filters = filters
        }
    }
}

extension CloudflareContracts13.Accounts.Alerting.V3.Policies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var alertInterval: String?
        public var alertType: CloudflareContracts13.Accounts.Alerting.V3.Policies.Request.Replace.AlertType?
        public var description: String?
        public var enabled: Bool?
        public var filters: Cloudflare.AaaFilters?
        public var mechanisms: Cloudflare.AaaMechanisms?
        public var name: String?

        @inline(never)
        public init(
            alertInterval: String? = nil,
            alertType: CloudflareContracts13.Accounts.Alerting.V3.Policies.Request.Replace.AlertType? = nil,
            description: String? = nil,
            enabled: Bool? = nil,
            filters: Cloudflare.AaaFilters? = nil,
            mechanisms: Cloudflare.AaaMechanisms? = nil,
            name: String? = nil
        ) {
            self.alertInterval = alertInterval
            self.alertType = alertType
            self.description = description
            self.enabled = enabled
            self.filters = filters
            self.mechanisms = mechanisms
            self.name = name
        }
    }
}

extension CloudflareContracts13.Accounts.Alerting.V3.Policies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Test: Hashable, Sendable, JSON.Coded {
        public var severity: Int64?
        public var source: String?
        public var stateCorrelationId: String?
        public var stateEvent: Int64?

        public init(severity: Int64? = nil, source: String? = nil, stateCorrelationId: String? = nil, stateEvent: Int64? = nil) {
            self.severity = severity
            self.source = source
            self.stateCorrelationId = stateCorrelationId
            self.stateEvent = stateEvent
        }
    }
}

extension CloudflareContracts13.Accounts.Alerting.V3.Policies.Request.Create.AlertType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "abuse_report_alert": .abuseReportAlert
            case "access_custom_certificate_expiration_type": .accessCustomCertificateExpirationType
            case "advanced_ddos_attack_l4_alert": .advancedDdosAttackL4Alert
            case "advanced_ddos_attack_l7_alert": .advancedDdosAttackL7Alert
            case "advanced_http_alert_error": .advancedHttpAlertError
            case "attack_lifecycle": .attackLifecycle
            case "bgp_advertisement_change": .bgpAdvertisementChange
            case "bgp_hijack_notification": .bgpHijackNotification
            case "billing_budget_alert": .billingBudgetAlert
            case "billing_usage_alert": .billingUsageAlert
            case "block_notification_block_removed": .blockNotificationBlockRemoved
            case "block_notification_new_block": .blockNotificationNewBlock
            case "block_notification_review_rejected": .blockNotificationReviewRejected
            case "bot_traffic_basic_alert": .botTrafficBasicAlert
            case "brand_protection_alert": .brandProtectionAlert
            case "brand_protection_digest": .brandProtectionDigest
            case "casb_weekly_digest": .casbWeeklyDigest
            case "clickhouse_alert_fw_anomaly": .clickhouseAlertFwAnomaly
            case "clickhouse_alert_fw_ent_anomaly": .clickhouseAlertFwEntAnomaly
            case "closed_port_scan_alert": .closedPortScanAlert
            case "cloudforce_one_request_notification": .cloudforceOneRequestNotification
            case "cmd_managed_defense_notification": .cmdManagedDefenseNotification
            case "cni_maintenance_notification": .cniMaintenanceNotification
            case "containers_security_alert": .containersSecurityAlert
            case "custom_analytics": .customAnalytics
            case "custom_bot_detection_alert": .customBotDetectionAlert
            case "custom_ssl_certificate_event_type": .customSslCertificateEventType
            case "dedicated_ssl_certificate_event_type": .dedicatedSslCertificateEventType
            case "device_connectivity_anomaly_alert": .deviceConnectivityAnomalyAlert
            case "dex_device_connectivity_alert": .dexDeviceConnectivityAlert
            case "dex_synthetic_test_availability_alert": .dexSyntheticTestAvailabilityAlert
            case "dex_synthetic_test_latency_alert": .dexSyntheticTestLatencyAlert
            case "dos_attack_l4": .dosAttackL4
            case "dos_attack_l7": .dosAttackL7
            case "executive_communications": .executiveCommunications
            case "expiring_service_token_alert": .expiringServiceTokenAlert
            case "failing_logpush_job_disabled_alert": .failingLogpushJobDisabledAlert
            case "fbm_auto_advertisement": .fbmAutoAdvertisement
            case "fbm_dosd_attack": .fbmDosdAttack
            case "fbm_volumetric_attack": .fbmVolumetricAttack
            case "health_check_status_notification": .healthCheckStatusNotification
            case "hostname_aop_custom_certificate_expiration_type": .hostnameAopCustomCertificateExpirationType
            case "http_alert_edge_error": .httpAlertEdgeError
            case "http_alert_origin_error": .httpAlertOriginError
            case "image_notification": .imageNotification
            case "image_resizing_notification": .imageResizingNotification
            case "incident_alert": .incidentAlert
            case "leaked_service_token_alert": .leakedServiceTokenAlert
            case "load_balancing_health_alert": .loadBalancingHealthAlert
            case "load_balancing_pool_enablement_alert": .loadBalancingPoolEnablementAlert
            case "log_explorer_ingest_rate_limit": .logExplorerIngestRateLimit
            case "log_explorer_scheduled_query_results_alert": .logExplorerScheduledQueryResultsAlert
            case "logo_match_alert": .logoMatchAlert
            case "magic_endpoint_healthcheck_alert": .magicEndpointHealthcheckAlert
            case "magic_tunnel_health_check_event": .magicTunnelHealthCheckEvent
            case "magic_wan_tunnel_health": .magicWanTunnelHealth
            case "maintenance_event_notification": .maintenanceEventNotification
            case "mtls_certificate_store_certificate_expiration_type": .mtlsCertificateStoreCertificateExpirationType
            case "open_port_scan_alert": .openPortScanAlert
            case "pages_event_alert": .pagesEventAlert
            case "radar_notification": .radarNotification
            case "real_origin_monitoring": .realOriginMonitoring
            case "scriptmonitor_alert_new_code_change_detections": .scriptmonitorAlertNewCodeChangeDetections
            case "scriptmonitor_alert_new_hosts": .scriptmonitorAlertNewHosts
            case "scriptmonitor_alert_new_malicious_hosts": .scriptmonitorAlertNewMaliciousHosts
            case "scriptmonitor_alert_new_malicious_scripts": .scriptmonitorAlertNewMaliciousScripts
            case "scriptmonitor_alert_new_malicious_url": .scriptmonitorAlertNewMaliciousUrl
            case "scriptmonitor_alert_new_max_length_resource_url": .scriptmonitorAlertNewMaxLengthResourceUrl
            case "scriptmonitor_alert_new_resources": .scriptmonitorAlertNewResources
            case "secondary_dns_all_primaries_failing": .secondaryDnsAllPrimariesFailing
            case "secondary_dns_primaries_failing": .secondaryDnsPrimariesFailing
            case "secondary_dns_warning": .secondaryDnsWarning
            case "secondary_dns_zone_successfully_updated": .secondaryDnsZoneSuccessfullyUpdated
            case "secondary_dns_zone_validation_warning": .secondaryDnsZoneValidationWarning
            case "security_insights_alert": .securityInsightsAlert
            case "sentinel_alert": .sentinelAlert
            case "stakeout_credential_leak_alert": .stakeoutCredentialLeakAlert
            case "stakeout_saved_query_daily_digest_alert": .stakeoutSavedQueryDailyDigestAlert
            case "stakeout_saved_query_immediate_alert": .stakeoutSavedQueryImmediateAlert
            case "stream_live_notifications": .streamLiveNotifications
            case "synthetic_test_latency_alert": .syntheticTestLatencyAlert
            case "synthetic_test_low_availability_alert": .syntheticTestLowAvailabilityAlert
            case "traffic_anomalies_alert": .trafficAnomaliesAlert
            case "tunnel_health_event": .tunnelHealthEvent
            case "tunnel_update_event": .tunnelUpdateEvent
            case "universal_ssl_event_type": .universalSslEventType
            case "web_analytics_metrics_update": .webAnalyticsMetricsUpdate
            case "workers_for_platforms_security_alert": .workersForPlatformsSecurityAlert
            case "workers_observability_alert": .workersObservabilityAlert
            case "workers_observability_real_time_issue": .workersObservabilityRealTimeIssue
            case "zone_aop_custom_certificate_expiration_type": .zoneAopCustomCertificateExpirationType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .abuseReportAlert: "abuse_report_alert"
        case .accessCustomCertificateExpirationType: "access_custom_certificate_expiration_type"
        case .advancedDdosAttackL4Alert: "advanced_ddos_attack_l4_alert"
        case .advancedDdosAttackL7Alert: "advanced_ddos_attack_l7_alert"
        case .advancedHttpAlertError: "advanced_http_alert_error"
        case .attackLifecycle: "attack_lifecycle"
        case .bgpAdvertisementChange: "bgp_advertisement_change"
        case .bgpHijackNotification: "bgp_hijack_notification"
        case .billingBudgetAlert: "billing_budget_alert"
        case .billingUsageAlert: "billing_usage_alert"
        case .blockNotificationBlockRemoved: "block_notification_block_removed"
        case .blockNotificationNewBlock: "block_notification_new_block"
        case .blockNotificationReviewRejected: "block_notification_review_rejected"
        case .botTrafficBasicAlert: "bot_traffic_basic_alert"
        case .brandProtectionAlert: "brand_protection_alert"
        case .brandProtectionDigest: "brand_protection_digest"
        case .casbWeeklyDigest: "casb_weekly_digest"
        case .clickhouseAlertFwAnomaly: "clickhouse_alert_fw_anomaly"
        case .clickhouseAlertFwEntAnomaly: "clickhouse_alert_fw_ent_anomaly"
        case .closedPortScanAlert: "closed_port_scan_alert"
        case .cloudforceOneRequestNotification: "cloudforce_one_request_notification"
        case .cmdManagedDefenseNotification: "cmd_managed_defense_notification"
        case .cniMaintenanceNotification: "cni_maintenance_notification"
        case .containersSecurityAlert: "containers_security_alert"
        case .customAnalytics: "custom_analytics"
        case .customBotDetectionAlert: "custom_bot_detection_alert"
        case .customSslCertificateEventType: "custom_ssl_certificate_event_type"
        case .dedicatedSslCertificateEventType: "dedicated_ssl_certificate_event_type"
        case .deviceConnectivityAnomalyAlert: "device_connectivity_anomaly_alert"
        case .dexDeviceConnectivityAlert: "dex_device_connectivity_alert"
        case .dexSyntheticTestAvailabilityAlert: "dex_synthetic_test_availability_alert"
        case .dexSyntheticTestLatencyAlert: "dex_synthetic_test_latency_alert"
        case .dosAttackL4: "dos_attack_l4"
        case .dosAttackL7: "dos_attack_l7"
        case .executiveCommunications: "executive_communications"
        case .expiringServiceTokenAlert: "expiring_service_token_alert"
        case .failingLogpushJobDisabledAlert: "failing_logpush_job_disabled_alert"
        case .fbmAutoAdvertisement: "fbm_auto_advertisement"
        case .fbmDosdAttack: "fbm_dosd_attack"
        case .fbmVolumetricAttack: "fbm_volumetric_attack"
        case .healthCheckStatusNotification: "health_check_status_notification"
        case .hostnameAopCustomCertificateExpirationType: "hostname_aop_custom_certificate_expiration_type"
        case .httpAlertEdgeError: "http_alert_edge_error"
        case .httpAlertOriginError: "http_alert_origin_error"
        case .imageNotification: "image_notification"
        case .imageResizingNotification: "image_resizing_notification"
        case .incidentAlert: "incident_alert"
        case .leakedServiceTokenAlert: "leaked_service_token_alert"
        case .loadBalancingHealthAlert: "load_balancing_health_alert"
        case .loadBalancingPoolEnablementAlert: "load_balancing_pool_enablement_alert"
        case .logExplorerIngestRateLimit: "log_explorer_ingest_rate_limit"
        case .logExplorerScheduledQueryResultsAlert: "log_explorer_scheduled_query_results_alert"
        case .logoMatchAlert: "logo_match_alert"
        case .magicEndpointHealthcheckAlert: "magic_endpoint_healthcheck_alert"
        case .magicTunnelHealthCheckEvent: "magic_tunnel_health_check_event"
        case .magicWanTunnelHealth: "magic_wan_tunnel_health"
        case .maintenanceEventNotification: "maintenance_event_notification"
        case .mtlsCertificateStoreCertificateExpirationType: "mtls_certificate_store_certificate_expiration_type"
        case .openPortScanAlert: "open_port_scan_alert"
        case .pagesEventAlert: "pages_event_alert"
        case .radarNotification: "radar_notification"
        case .realOriginMonitoring: "real_origin_monitoring"
        case .scriptmonitorAlertNewCodeChangeDetections: "scriptmonitor_alert_new_code_change_detections"
        case .scriptmonitorAlertNewHosts: "scriptmonitor_alert_new_hosts"
        case .scriptmonitorAlertNewMaliciousHosts: "scriptmonitor_alert_new_malicious_hosts"
        case .scriptmonitorAlertNewMaliciousScripts: "scriptmonitor_alert_new_malicious_scripts"
        case .scriptmonitorAlertNewMaliciousUrl: "scriptmonitor_alert_new_malicious_url"
        case .scriptmonitorAlertNewMaxLengthResourceUrl: "scriptmonitor_alert_new_max_length_resource_url"
        case .scriptmonitorAlertNewResources: "scriptmonitor_alert_new_resources"
        case .secondaryDnsAllPrimariesFailing: "secondary_dns_all_primaries_failing"
        case .secondaryDnsPrimariesFailing: "secondary_dns_primaries_failing"
        case .secondaryDnsWarning: "secondary_dns_warning"
        case .secondaryDnsZoneSuccessfullyUpdated: "secondary_dns_zone_successfully_updated"
        case .secondaryDnsZoneValidationWarning: "secondary_dns_zone_validation_warning"
        case .securityInsightsAlert: "security_insights_alert"
        case .sentinelAlert: "sentinel_alert"
        case .stakeoutCredentialLeakAlert: "stakeout_credential_leak_alert"
        case .stakeoutSavedQueryDailyDigestAlert: "stakeout_saved_query_daily_digest_alert"
        case .stakeoutSavedQueryImmediateAlert: "stakeout_saved_query_immediate_alert"
        case .streamLiveNotifications: "stream_live_notifications"
        case .syntheticTestLatencyAlert: "synthetic_test_latency_alert"
        case .syntheticTestLowAvailabilityAlert: "synthetic_test_low_availability_alert"
        case .trafficAnomaliesAlert: "traffic_anomalies_alert"
        case .tunnelHealthEvent: "tunnel_health_event"
        case .tunnelUpdateEvent: "tunnel_update_event"
        case .universalSslEventType: "universal_ssl_event_type"
        case .webAnalyticsMetricsUpdate: "web_analytics_metrics_update"
        case .workersForPlatformsSecurityAlert: "workers_for_platforms_security_alert"
        case .workersObservabilityAlert: "workers_observability_alert"
        case .workersObservabilityRealTimeIssue: "workers_observability_real_time_issue"
        case .zoneAopCustomCertificateExpirationType: "zone_aop_custom_certificate_expiration_type"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts13.Accounts.Alerting.V3.Policies.Request.Create {
    public enum AlertType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case abuseReportAlert
        case accessCustomCertificateExpirationType
        case advancedDdosAttackL4Alert
        case advancedDdosAttackL7Alert
        case advancedHttpAlertError
        case attackLifecycle
        case bgpAdvertisementChange
        case bgpHijackNotification
        case billingBudgetAlert
        case billingUsageAlert
        case blockNotificationBlockRemoved
        case blockNotificationNewBlock
        case blockNotificationReviewRejected
        case botTrafficBasicAlert
        case brandProtectionAlert
        case brandProtectionDigest
        case casbWeeklyDigest
        case clickhouseAlertFwAnomaly
        case clickhouseAlertFwEntAnomaly
        case closedPortScanAlert
        case cloudforceOneRequestNotification
        case cmdManagedDefenseNotification
        case cniMaintenanceNotification
        case containersSecurityAlert
        case customAnalytics
        case customBotDetectionAlert
        case customSslCertificateEventType
        case dedicatedSslCertificateEventType
        case deviceConnectivityAnomalyAlert
        case dexDeviceConnectivityAlert
        case dexSyntheticTestAvailabilityAlert
        case dexSyntheticTestLatencyAlert
        case dosAttackL4
        case dosAttackL7
        case executiveCommunications
        case expiringServiceTokenAlert
        case failingLogpushJobDisabledAlert
        case fbmAutoAdvertisement
        case fbmDosdAttack
        case fbmVolumetricAttack
        case healthCheckStatusNotification
        case hostnameAopCustomCertificateExpirationType
        case httpAlertEdgeError
        case httpAlertOriginError
        case imageNotification
        case imageResizingNotification
        case incidentAlert
        case leakedServiceTokenAlert
        case loadBalancingHealthAlert
        case loadBalancingPoolEnablementAlert
        case logExplorerIngestRateLimit
        case logExplorerScheduledQueryResultsAlert
        case logoMatchAlert
        case magicEndpointHealthcheckAlert
        case magicTunnelHealthCheckEvent
        case magicWanTunnelHealth
        case maintenanceEventNotification
        case mtlsCertificateStoreCertificateExpirationType
        case openPortScanAlert
        case pagesEventAlert
        case radarNotification
        case realOriginMonitoring
        case scriptmonitorAlertNewCodeChangeDetections
        case scriptmonitorAlertNewHosts
        case scriptmonitorAlertNewMaliciousHosts
        case scriptmonitorAlertNewMaliciousScripts
        case scriptmonitorAlertNewMaliciousUrl
        case scriptmonitorAlertNewMaxLengthResourceUrl
        case scriptmonitorAlertNewResources
        case secondaryDnsAllPrimariesFailing
        case secondaryDnsPrimariesFailing
        case secondaryDnsWarning
        case secondaryDnsZoneSuccessfullyUpdated
        case secondaryDnsZoneValidationWarning
        case securityInsightsAlert
        case sentinelAlert
        case stakeoutCredentialLeakAlert
        case stakeoutSavedQueryDailyDigestAlert
        case stakeoutSavedQueryImmediateAlert
        case streamLiveNotifications
        case syntheticTestLatencyAlert
        case syntheticTestLowAvailabilityAlert
        case trafficAnomaliesAlert
        case tunnelHealthEvent
        case tunnelUpdateEvent
        case universalSslEventType
        case webAnalyticsMetricsUpdate
        case workersForPlatformsSecurityAlert
        case workersObservabilityAlert
        case workersObservabilityRealTimeIssue
        case zoneAopCustomCertificateExpirationType
        case other(String)
    }
}

extension CloudflareContracts13.Accounts.Alerting.V3.Policies.Request.Replace.AlertType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "abuse_report_alert": .abuseReportAlert
            case "access_custom_certificate_expiration_type": .accessCustomCertificateExpirationType
            case "advanced_ddos_attack_l4_alert": .advancedDdosAttackL4Alert
            case "advanced_ddos_attack_l7_alert": .advancedDdosAttackL7Alert
            case "advanced_http_alert_error": .advancedHttpAlertError
            case "attack_lifecycle": .attackLifecycle
            case "bgp_advertisement_change": .bgpAdvertisementChange
            case "bgp_hijack_notification": .bgpHijackNotification
            case "billing_budget_alert": .billingBudgetAlert
            case "billing_usage_alert": .billingUsageAlert
            case "block_notification_block_removed": .blockNotificationBlockRemoved
            case "block_notification_new_block": .blockNotificationNewBlock
            case "block_notification_review_rejected": .blockNotificationReviewRejected
            case "bot_traffic_basic_alert": .botTrafficBasicAlert
            case "brand_protection_alert": .brandProtectionAlert
            case "brand_protection_digest": .brandProtectionDigest
            case "casb_weekly_digest": .casbWeeklyDigest
            case "clickhouse_alert_fw_anomaly": .clickhouseAlertFwAnomaly
            case "clickhouse_alert_fw_ent_anomaly": .clickhouseAlertFwEntAnomaly
            case "closed_port_scan_alert": .closedPortScanAlert
            case "cloudforce_one_request_notification": .cloudforceOneRequestNotification
            case "cmd_managed_defense_notification": .cmdManagedDefenseNotification
            case "cni_maintenance_notification": .cniMaintenanceNotification
            case "containers_security_alert": .containersSecurityAlert
            case "custom_analytics": .customAnalytics
            case "custom_bot_detection_alert": .customBotDetectionAlert
            case "custom_ssl_certificate_event_type": .customSslCertificateEventType
            case "dedicated_ssl_certificate_event_type": .dedicatedSslCertificateEventType
            case "device_connectivity_anomaly_alert": .deviceConnectivityAnomalyAlert
            case "dex_device_connectivity_alert": .dexDeviceConnectivityAlert
            case "dex_synthetic_test_availability_alert": .dexSyntheticTestAvailabilityAlert
            case "dex_synthetic_test_latency_alert": .dexSyntheticTestLatencyAlert
            case "dos_attack_l4": .dosAttackL4
            case "dos_attack_l7": .dosAttackL7
            case "executive_communications": .executiveCommunications
            case "expiring_service_token_alert": .expiringServiceTokenAlert
            case "failing_logpush_job_disabled_alert": .failingLogpushJobDisabledAlert
            case "fbm_auto_advertisement": .fbmAutoAdvertisement
            case "fbm_dosd_attack": .fbmDosdAttack
            case "fbm_volumetric_attack": .fbmVolumetricAttack
            case "health_check_status_notification": .healthCheckStatusNotification
            case "hostname_aop_custom_certificate_expiration_type": .hostnameAopCustomCertificateExpirationType
            case "http_alert_edge_error": .httpAlertEdgeError
            case "http_alert_origin_error": .httpAlertOriginError
            case "image_notification": .imageNotification
            case "image_resizing_notification": .imageResizingNotification
            case "incident_alert": .incidentAlert
            case "leaked_service_token_alert": .leakedServiceTokenAlert
            case "load_balancing_health_alert": .loadBalancingHealthAlert
            case "load_balancing_pool_enablement_alert": .loadBalancingPoolEnablementAlert
            case "log_explorer_ingest_rate_limit": .logExplorerIngestRateLimit
            case "log_explorer_scheduled_query_results_alert": .logExplorerScheduledQueryResultsAlert
            case "logo_match_alert": .logoMatchAlert
            case "magic_endpoint_healthcheck_alert": .magicEndpointHealthcheckAlert
            case "magic_tunnel_health_check_event": .magicTunnelHealthCheckEvent
            case "magic_wan_tunnel_health": .magicWanTunnelHealth
            case "maintenance_event_notification": .maintenanceEventNotification
            case "mtls_certificate_store_certificate_expiration_type": .mtlsCertificateStoreCertificateExpirationType
            case "open_port_scan_alert": .openPortScanAlert
            case "pages_event_alert": .pagesEventAlert
            case "radar_notification": .radarNotification
            case "real_origin_monitoring": .realOriginMonitoring
            case "scriptmonitor_alert_new_code_change_detections": .scriptmonitorAlertNewCodeChangeDetections
            case "scriptmonitor_alert_new_hosts": .scriptmonitorAlertNewHosts
            case "scriptmonitor_alert_new_malicious_hosts": .scriptmonitorAlertNewMaliciousHosts
            case "scriptmonitor_alert_new_malicious_scripts": .scriptmonitorAlertNewMaliciousScripts
            case "scriptmonitor_alert_new_malicious_url": .scriptmonitorAlertNewMaliciousUrl
            case "scriptmonitor_alert_new_max_length_resource_url": .scriptmonitorAlertNewMaxLengthResourceUrl
            case "scriptmonitor_alert_new_resources": .scriptmonitorAlertNewResources
            case "secondary_dns_all_primaries_failing": .secondaryDnsAllPrimariesFailing
            case "secondary_dns_primaries_failing": .secondaryDnsPrimariesFailing
            case "secondary_dns_warning": .secondaryDnsWarning
            case "secondary_dns_zone_successfully_updated": .secondaryDnsZoneSuccessfullyUpdated
            case "secondary_dns_zone_validation_warning": .secondaryDnsZoneValidationWarning
            case "security_insights_alert": .securityInsightsAlert
            case "sentinel_alert": .sentinelAlert
            case "stakeout_credential_leak_alert": .stakeoutCredentialLeakAlert
            case "stakeout_saved_query_daily_digest_alert": .stakeoutSavedQueryDailyDigestAlert
            case "stakeout_saved_query_immediate_alert": .stakeoutSavedQueryImmediateAlert
            case "stream_live_notifications": .streamLiveNotifications
            case "synthetic_test_latency_alert": .syntheticTestLatencyAlert
            case "synthetic_test_low_availability_alert": .syntheticTestLowAvailabilityAlert
            case "traffic_anomalies_alert": .trafficAnomaliesAlert
            case "tunnel_health_event": .tunnelHealthEvent
            case "tunnel_update_event": .tunnelUpdateEvent
            case "universal_ssl_event_type": .universalSslEventType
            case "web_analytics_metrics_update": .webAnalyticsMetricsUpdate
            case "workers_for_platforms_security_alert": .workersForPlatformsSecurityAlert
            case "workers_observability_alert": .workersObservabilityAlert
            case "workers_observability_real_time_issue": .workersObservabilityRealTimeIssue
            case "zone_aop_custom_certificate_expiration_type": .zoneAopCustomCertificateExpirationType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .abuseReportAlert: "abuse_report_alert"
        case .accessCustomCertificateExpirationType: "access_custom_certificate_expiration_type"
        case .advancedDdosAttackL4Alert: "advanced_ddos_attack_l4_alert"
        case .advancedDdosAttackL7Alert: "advanced_ddos_attack_l7_alert"
        case .advancedHttpAlertError: "advanced_http_alert_error"
        case .attackLifecycle: "attack_lifecycle"
        case .bgpAdvertisementChange: "bgp_advertisement_change"
        case .bgpHijackNotification: "bgp_hijack_notification"
        case .billingBudgetAlert: "billing_budget_alert"
        case .billingUsageAlert: "billing_usage_alert"
        case .blockNotificationBlockRemoved: "block_notification_block_removed"
        case .blockNotificationNewBlock: "block_notification_new_block"
        case .blockNotificationReviewRejected: "block_notification_review_rejected"
        case .botTrafficBasicAlert: "bot_traffic_basic_alert"
        case .brandProtectionAlert: "brand_protection_alert"
        case .brandProtectionDigest: "brand_protection_digest"
        case .casbWeeklyDigest: "casb_weekly_digest"
        case .clickhouseAlertFwAnomaly: "clickhouse_alert_fw_anomaly"
        case .clickhouseAlertFwEntAnomaly: "clickhouse_alert_fw_ent_anomaly"
        case .closedPortScanAlert: "closed_port_scan_alert"
        case .cloudforceOneRequestNotification: "cloudforce_one_request_notification"
        case .cmdManagedDefenseNotification: "cmd_managed_defense_notification"
        case .cniMaintenanceNotification: "cni_maintenance_notification"
        case .containersSecurityAlert: "containers_security_alert"
        case .customAnalytics: "custom_analytics"
        case .customBotDetectionAlert: "custom_bot_detection_alert"
        case .customSslCertificateEventType: "custom_ssl_certificate_event_type"
        case .dedicatedSslCertificateEventType: "dedicated_ssl_certificate_event_type"
        case .deviceConnectivityAnomalyAlert: "device_connectivity_anomaly_alert"
        case .dexDeviceConnectivityAlert: "dex_device_connectivity_alert"
        case .dexSyntheticTestAvailabilityAlert: "dex_synthetic_test_availability_alert"
        case .dexSyntheticTestLatencyAlert: "dex_synthetic_test_latency_alert"
        case .dosAttackL4: "dos_attack_l4"
        case .dosAttackL7: "dos_attack_l7"
        case .executiveCommunications: "executive_communications"
        case .expiringServiceTokenAlert: "expiring_service_token_alert"
        case .failingLogpushJobDisabledAlert: "failing_logpush_job_disabled_alert"
        case .fbmAutoAdvertisement: "fbm_auto_advertisement"
        case .fbmDosdAttack: "fbm_dosd_attack"
        case .fbmVolumetricAttack: "fbm_volumetric_attack"
        case .healthCheckStatusNotification: "health_check_status_notification"
        case .hostnameAopCustomCertificateExpirationType: "hostname_aop_custom_certificate_expiration_type"
        case .httpAlertEdgeError: "http_alert_edge_error"
        case .httpAlertOriginError: "http_alert_origin_error"
        case .imageNotification: "image_notification"
        case .imageResizingNotification: "image_resizing_notification"
        case .incidentAlert: "incident_alert"
        case .leakedServiceTokenAlert: "leaked_service_token_alert"
        case .loadBalancingHealthAlert: "load_balancing_health_alert"
        case .loadBalancingPoolEnablementAlert: "load_balancing_pool_enablement_alert"
        case .logExplorerIngestRateLimit: "log_explorer_ingest_rate_limit"
        case .logExplorerScheduledQueryResultsAlert: "log_explorer_scheduled_query_results_alert"
        case .logoMatchAlert: "logo_match_alert"
        case .magicEndpointHealthcheckAlert: "magic_endpoint_healthcheck_alert"
        case .magicTunnelHealthCheckEvent: "magic_tunnel_health_check_event"
        case .magicWanTunnelHealth: "magic_wan_tunnel_health"
        case .maintenanceEventNotification: "maintenance_event_notification"
        case .mtlsCertificateStoreCertificateExpirationType: "mtls_certificate_store_certificate_expiration_type"
        case .openPortScanAlert: "open_port_scan_alert"
        case .pagesEventAlert: "pages_event_alert"
        case .radarNotification: "radar_notification"
        case .realOriginMonitoring: "real_origin_monitoring"
        case .scriptmonitorAlertNewCodeChangeDetections: "scriptmonitor_alert_new_code_change_detections"
        case .scriptmonitorAlertNewHosts: "scriptmonitor_alert_new_hosts"
        case .scriptmonitorAlertNewMaliciousHosts: "scriptmonitor_alert_new_malicious_hosts"
        case .scriptmonitorAlertNewMaliciousScripts: "scriptmonitor_alert_new_malicious_scripts"
        case .scriptmonitorAlertNewMaliciousUrl: "scriptmonitor_alert_new_malicious_url"
        case .scriptmonitorAlertNewMaxLengthResourceUrl: "scriptmonitor_alert_new_max_length_resource_url"
        case .scriptmonitorAlertNewResources: "scriptmonitor_alert_new_resources"
        case .secondaryDnsAllPrimariesFailing: "secondary_dns_all_primaries_failing"
        case .secondaryDnsPrimariesFailing: "secondary_dns_primaries_failing"
        case .secondaryDnsWarning: "secondary_dns_warning"
        case .secondaryDnsZoneSuccessfullyUpdated: "secondary_dns_zone_successfully_updated"
        case .secondaryDnsZoneValidationWarning: "secondary_dns_zone_validation_warning"
        case .securityInsightsAlert: "security_insights_alert"
        case .sentinelAlert: "sentinel_alert"
        case .stakeoutCredentialLeakAlert: "stakeout_credential_leak_alert"
        case .stakeoutSavedQueryDailyDigestAlert: "stakeout_saved_query_daily_digest_alert"
        case .stakeoutSavedQueryImmediateAlert: "stakeout_saved_query_immediate_alert"
        case .streamLiveNotifications: "stream_live_notifications"
        case .syntheticTestLatencyAlert: "synthetic_test_latency_alert"
        case .syntheticTestLowAvailabilityAlert: "synthetic_test_low_availability_alert"
        case .trafficAnomaliesAlert: "traffic_anomalies_alert"
        case .tunnelHealthEvent: "tunnel_health_event"
        case .tunnelUpdateEvent: "tunnel_update_event"
        case .universalSslEventType: "universal_ssl_event_type"
        case .webAnalyticsMetricsUpdate: "web_analytics_metrics_update"
        case .workersForPlatformsSecurityAlert: "workers_for_platforms_security_alert"
        case .workersObservabilityAlert: "workers_observability_alert"
        case .workersObservabilityRealTimeIssue: "workers_observability_real_time_issue"
        case .zoneAopCustomCertificateExpirationType: "zone_aop_custom_certificate_expiration_type"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts13.Accounts.Alerting.V3.Policies.Request.Replace {
    public enum AlertType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case abuseReportAlert
        case accessCustomCertificateExpirationType
        case advancedDdosAttackL4Alert
        case advancedDdosAttackL7Alert
        case advancedHttpAlertError
        case attackLifecycle
        case bgpAdvertisementChange
        case bgpHijackNotification
        case billingBudgetAlert
        case billingUsageAlert
        case blockNotificationBlockRemoved
        case blockNotificationNewBlock
        case blockNotificationReviewRejected
        case botTrafficBasicAlert
        case brandProtectionAlert
        case brandProtectionDigest
        case casbWeeklyDigest
        case clickhouseAlertFwAnomaly
        case clickhouseAlertFwEntAnomaly
        case closedPortScanAlert
        case cloudforceOneRequestNotification
        case cmdManagedDefenseNotification
        case cniMaintenanceNotification
        case containersSecurityAlert
        case customAnalytics
        case customBotDetectionAlert
        case customSslCertificateEventType
        case dedicatedSslCertificateEventType
        case deviceConnectivityAnomalyAlert
        case dexDeviceConnectivityAlert
        case dexSyntheticTestAvailabilityAlert
        case dexSyntheticTestLatencyAlert
        case dosAttackL4
        case dosAttackL7
        case executiveCommunications
        case expiringServiceTokenAlert
        case failingLogpushJobDisabledAlert
        case fbmAutoAdvertisement
        case fbmDosdAttack
        case fbmVolumetricAttack
        case healthCheckStatusNotification
        case hostnameAopCustomCertificateExpirationType
        case httpAlertEdgeError
        case httpAlertOriginError
        case imageNotification
        case imageResizingNotification
        case incidentAlert
        case leakedServiceTokenAlert
        case loadBalancingHealthAlert
        case loadBalancingPoolEnablementAlert
        case logExplorerIngestRateLimit
        case logExplorerScheduledQueryResultsAlert
        case logoMatchAlert
        case magicEndpointHealthcheckAlert
        case magicTunnelHealthCheckEvent
        case magicWanTunnelHealth
        case maintenanceEventNotification
        case mtlsCertificateStoreCertificateExpirationType
        case openPortScanAlert
        case pagesEventAlert
        case radarNotification
        case realOriginMonitoring
        case scriptmonitorAlertNewCodeChangeDetections
        case scriptmonitorAlertNewHosts
        case scriptmonitorAlertNewMaliciousHosts
        case scriptmonitorAlertNewMaliciousScripts
        case scriptmonitorAlertNewMaliciousUrl
        case scriptmonitorAlertNewMaxLengthResourceUrl
        case scriptmonitorAlertNewResources
        case secondaryDnsAllPrimariesFailing
        case secondaryDnsPrimariesFailing
        case secondaryDnsWarning
        case secondaryDnsZoneSuccessfullyUpdated
        case secondaryDnsZoneValidationWarning
        case securityInsightsAlert
        case sentinelAlert
        case stakeoutCredentialLeakAlert
        case stakeoutSavedQueryDailyDigestAlert
        case stakeoutSavedQueryImmediateAlert
        case streamLiveNotifications
        case syntheticTestLatencyAlert
        case syntheticTestLowAvailabilityAlert
        case trafficAnomaliesAlert
        case tunnelHealthEvent
        case tunnelUpdateEvent
        case universalSslEventType
        case webAnalyticsMetricsUpdate
        case workersForPlatformsSecurityAlert
        case workersObservabilityAlert
        case workersObservabilityRealTimeIssue
        case zoneAopCustomCertificateExpirationType
        case other(String)
    }
}
