public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_5
public import Cloudflare_Types_9
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts20.Accounts.Gateway {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Configuration: Configuration.Interface, Sendable {
        public protocol Interface {
            var customCertificate: CloudflareContracts20.Accounts.Gateway.Configuration.CustomCertificate { get }
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewayGatewayAccountConfig
            func replace(
                accountId: String,
                _ request: CloudflareContracts20.Accounts.Gateway.Configuration.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewayGatewayAccountConfig
            func update(
                accountId: String,
                _ request: CloudflareContracts20.Accounts.Gateway.Configuration.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewayGatewayAccountConfig
        }
    }
}

extension CloudflareContracts20.Accounts.Gateway.Configuration: HTTP.Interface {}

extension CloudflareContracts20.Accounts.Gateway.Configuration.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "gateway/configuration"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZeroTrustGatewayGatewayAccountConfig.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZeroTrustGatewayGatewayAccountConfig.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Gateway.Configuration.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "gateway/configuration"
        HTTP.Body.json(CloudflareContracts20.Accounts.Gateway.Configuration.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZeroTrustGatewayGatewayAccountConfig.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZeroTrustGatewayGatewayAccountConfig.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Gateway.Configuration.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "gateway/configuration"
        HTTP.Body.json(CloudflareContracts20.Accounts.Gateway.Configuration.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZeroTrustGatewayGatewayAccountConfig.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZeroTrustGatewayGatewayAccountConfig.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Gateway.Configuration {
    public enum Request {}
}

extension CloudflareContracts20.Accounts.Gateway.Configuration.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var settings: CloudflareContracts20.Accounts.Gateway.Configuration.Request.Replace.Settings?

        public init(settings: CloudflareContracts20.Accounts.Gateway.Configuration.Request.Replace.Settings? = nil) {
            self.settings = settings
        }
    }
}

extension CloudflareContracts20.Accounts.Gateway.Configuration.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var settings: CloudflareContracts20.Accounts.Gateway.Configuration.Request.Update.Settings?

        public init(settings: CloudflareContracts20.Accounts.Gateway.Configuration.Request.Update.Settings? = nil) {
            self.settings = settings
        }
    }
}

extension CloudflareContracts20.Accounts.Gateway.Configuration.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Settings: Hashable, Sendable, JSON.Coded {
        public var activityLog: Cloudflare.ZeroTrustGatewayActivityLogSettings?
        public var antivirus: Cloudflare.ZeroTrustGatewayAntiVirusSettings?
        public var blockPage: Cloudflare.ZeroTrustGatewayBlockPageSettings?
        public var bodyScanning: Cloudflare.ZeroTrustGatewayBodyScanningSettings?
        public var browserIsolation: Cloudflare.ZeroTrustGatewayBrowserIsolationSettings?
        public var certificate: Cloudflare.ZeroTrustGatewayCertificateSettings?
        public var customCertificate: Cloudflare.ZeroTrustGatewayCustomCertificateSettings?
        public var extendedEmailMatching: Cloudflare.ZeroTrustGatewayExtendedEmailMatching?
        public var fips: Cloudflare.ZeroTrustGatewayFipsSettings?
        public var hostSelector: Cloudflare.ZeroTrustGatewayHostSelectorSettings?
        public var inspection: Cloudflare.ZeroTrustGatewayInspectionSettings?
        public var maxTtlSecs: Int64?
        public var protocolDetection: Cloudflare.ZeroTrustGatewayProtocolDetection?
        public var regions: [String: Cloudflare.ZeroTrustGatewayRegionSetting]?
        public var sandbox: Cloudflare.ZeroTrustGatewaySandbox?
        public var tlsDecrypt: Cloudflare.ZeroTrustGatewayTlsSettings?

        public init(
            activityLog: Cloudflare.ZeroTrustGatewayActivityLogSettings? = nil,
            antivirus: Cloudflare.ZeroTrustGatewayAntiVirusSettings? = nil,
            blockPage: Cloudflare.ZeroTrustGatewayBlockPageSettings? = nil,
            bodyScanning: Cloudflare.ZeroTrustGatewayBodyScanningSettings? = nil,
            browserIsolation: Cloudflare.ZeroTrustGatewayBrowserIsolationSettings? = nil,
            certificate: Cloudflare.ZeroTrustGatewayCertificateSettings? = nil,
            customCertificate: Cloudflare.ZeroTrustGatewayCustomCertificateSettings? = nil,
            extendedEmailMatching: Cloudflare.ZeroTrustGatewayExtendedEmailMatching? = nil,
            fips: Cloudflare.ZeroTrustGatewayFipsSettings? = nil,
            hostSelector: Cloudflare.ZeroTrustGatewayHostSelectorSettings? = nil,
            inspection: Cloudflare.ZeroTrustGatewayInspectionSettings? = nil,
            maxTtlSecs: Int64? = nil,
            protocolDetection: Cloudflare.ZeroTrustGatewayProtocolDetection? = nil,
            regions: [String: Cloudflare.ZeroTrustGatewayRegionSetting]? = nil,
            sandbox: Cloudflare.ZeroTrustGatewaySandbox? = nil,
            tlsDecrypt: Cloudflare.ZeroTrustGatewayTlsSettings? = nil
        ) {
            self.activityLog = activityLog
            self.antivirus = antivirus
            self.blockPage = blockPage
            self.bodyScanning = bodyScanning
            self.browserIsolation = browserIsolation
            self.certificate = certificate
            self.customCertificate = customCertificate
            self.extendedEmailMatching = extendedEmailMatching
            self.fips = fips
            self.hostSelector = hostSelector
            self.inspection = inspection
            self.maxTtlSecs = maxTtlSecs
            self.protocolDetection = protocolDetection
            self.regions = regions
            self.sandbox = sandbox
            self.tlsDecrypt = tlsDecrypt
        }
    }
}

extension CloudflareContracts20.Accounts.Gateway.Configuration.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Settings: Hashable, Sendable, JSON.Coded {
        public var activityLog: Cloudflare.ZeroTrustGatewayActivityLogSettings?
        public var antivirus: Cloudflare.ZeroTrustGatewayAntiVirusSettings?
        public var blockPage: Cloudflare.ZeroTrustGatewayBlockPageSettings?
        public var bodyScanning: Cloudflare.ZeroTrustGatewayBodyScanningSettings?
        public var browserIsolation: Cloudflare.ZeroTrustGatewayBrowserIsolationSettings?
        public var certificate: Cloudflare.ZeroTrustGatewayCertificateSettings?
        public var customCertificate: Cloudflare.ZeroTrustGatewayCustomCertificateSettings?
        public var extendedEmailMatching: Cloudflare.ZeroTrustGatewayExtendedEmailMatching?
        public var fips: Cloudflare.ZeroTrustGatewayFipsSettings?
        public var hostSelector: Cloudflare.ZeroTrustGatewayHostSelectorSettings?
        public var inspection: Cloudflare.ZeroTrustGatewayInspectionSettings?
        public var maxTtlSecs: Int64?
        public var protocolDetection: Cloudflare.ZeroTrustGatewayProtocolDetection?
        public var regions: [String: Cloudflare.ZeroTrustGatewayRegionSetting]?
        public var sandbox: Cloudflare.ZeroTrustGatewaySandbox?
        public var tlsDecrypt: Cloudflare.ZeroTrustGatewayTlsSettings?

        public init(
            activityLog: Cloudflare.ZeroTrustGatewayActivityLogSettings? = nil,
            antivirus: Cloudflare.ZeroTrustGatewayAntiVirusSettings? = nil,
            blockPage: Cloudflare.ZeroTrustGatewayBlockPageSettings? = nil,
            bodyScanning: Cloudflare.ZeroTrustGatewayBodyScanningSettings? = nil,
            browserIsolation: Cloudflare.ZeroTrustGatewayBrowserIsolationSettings? = nil,
            certificate: Cloudflare.ZeroTrustGatewayCertificateSettings? = nil,
            customCertificate: Cloudflare.ZeroTrustGatewayCustomCertificateSettings? = nil,
            extendedEmailMatching: Cloudflare.ZeroTrustGatewayExtendedEmailMatching? = nil,
            fips: Cloudflare.ZeroTrustGatewayFipsSettings? = nil,
            hostSelector: Cloudflare.ZeroTrustGatewayHostSelectorSettings? = nil,
            inspection: Cloudflare.ZeroTrustGatewayInspectionSettings? = nil,
            maxTtlSecs: Int64? = nil,
            protocolDetection: Cloudflare.ZeroTrustGatewayProtocolDetection? = nil,
            regions: [String: Cloudflare.ZeroTrustGatewayRegionSetting]? = nil,
            sandbox: Cloudflare.ZeroTrustGatewaySandbox? = nil,
            tlsDecrypt: Cloudflare.ZeroTrustGatewayTlsSettings? = nil
        ) {
            self.activityLog = activityLog
            self.antivirus = antivirus
            self.blockPage = blockPage
            self.bodyScanning = bodyScanning
            self.browserIsolation = browserIsolation
            self.certificate = certificate
            self.customCertificate = customCertificate
            self.extendedEmailMatching = extendedEmailMatching
            self.fips = fips
            self.hostSelector = hostSelector
            self.inspection = inspection
            self.maxTtlSecs = maxTtlSecs
            self.protocolDetection = protocolDetection
            self.regions = regions
            self.sandbox = sandbox
            self.tlsDecrypt = tlsDecrypt
        }
    }
}

extension CloudflareContracts20.Accounts.Gateway {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DnsDestinationIps: DnsDestinationIps.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewayResponseCollection2
        }
    }
}

extension CloudflareContracts20.Accounts.Gateway.DnsDestinationIps: HTTP.Interface {}

extension CloudflareContracts20.Accounts.Gateway.DnsDestinationIps.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "gateway/dns_destination_ips"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZeroTrustGatewayResponseCollection2.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZeroTrustGatewayResponseCollection2.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Gateway {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EgressCidrPairs: EgressCidrPairs.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewayGatewayAccountEgressCidrPairListResponse
        }
    }
}

extension CloudflareContracts20.Accounts.Gateway.EgressCidrPairs: HTTP.Interface {}

extension CloudflareContracts20.Accounts.Gateway.EgressCidrPairs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "gateway/egress_cidr_pairs"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZeroTrustGatewayGatewayAccountEgressCidrPairListResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZeroTrustGatewayGatewayAccountEgressCidrPairListResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}
