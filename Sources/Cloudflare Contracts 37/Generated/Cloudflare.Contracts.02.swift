public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_13
public import Cloudflare_Types_9
public import Coder
public import Email
import Email_JSON
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts37.Zones.ContentUploadScan {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.WadPublicResponseStatus2
            func replace(zoneId: String, _ request: CloudflareContracts37.Zones.ContentUploadScan.Settings.Request.Replace) async throws(Cloudflare.Failure) -> Cloudflare.WadPublicResponseStatus2
        }
    }
}

extension CloudflareContracts37.Zones.ContentUploadScan.Settings: HTTP.Interface {}

extension CloudflareContracts37.Zones.ContentUploadScan.Settings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "content-upload-scan/settings"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WadPublicResponseStatus2.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WadPublicResponseStatus2.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.ContentUploadScan.Settings.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "content-upload-scan/settings"
        HTTP.Body.json(CloudflareContracts37.Zones.ContentUploadScan.Settings.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WadPublicResponseStatus2.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WadPublicResponseStatus2.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.ContentUploadScan.Settings {
    public enum Request {}
}

extension CloudflareContracts37.Zones.ContentUploadScan.Settings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var value: CloudflareContracts37.Zones.ContentUploadScan.Settings.Request.Replace.Value

        public init(value: CloudflareContracts37.Zones.ContentUploadScan.Settings.Request.Replace.Value) {
            self.value = value
        }
    }
}

extension CloudflareContracts37.Zones.ContentUploadScan.Settings.Request.Replace.Value {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts37.Zones.ContentUploadScan.Settings.Request.Replace {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}

extension CloudflareContracts37.Zones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ContentUploadScan: ContentUploadScan.Interface, Sendable {
        public protocol Interface {
            var disable: CloudflareContracts37.Zones.ContentUploadScan.Disable { get }
            var enable: CloudflareContracts37.Zones.ContentUploadScan.Enable { get }
            var payloads: CloudflareContracts37.Zones.ContentUploadScan.Payloads { get }
            var settings: CloudflareContracts37.Zones.ContentUploadScan.Settings { get }
        }
    }
}

extension CloudflareContracts37.Zones.ContentUploadScan: HTTP.Interface {}

extension CloudflareContracts37.Zones.Ct {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Alerting: Alerting.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCtAlertingSubscriptionResponseSingle
            func update(
                zoneId: String,
                _ request: CloudflareContracts37.Zones.Ct.Alerting.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCtAlertingSubscriptionResponseSingle
        }
    }
}

extension CloudflareContracts37.Zones.Ct.Alerting: HTTP.Interface {}

extension CloudflareContracts37.Zones.Ct.Alerting.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "ct/alerting"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesCtAlertingSubscriptionResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesCtAlertingSubscriptionResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.Ct.Alerting.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/zones"
        \.zoneId
        "ct/alerting"
        HTTP.Body.json(CloudflareContracts37.Zones.Ct.Alerting.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesCtAlertingSubscriptionResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesCtAlertingSubscriptionResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.Ct.Alerting {
    public enum Request {}
}

extension CloudflareContracts37.Zones.Ct.Alerting.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var emails: [Coder::Coder.Text<Email::Email.Address>]?

        public init(enabled: Bool, emails: [Coder::Coder.Text<Email::Email.Address>]? = nil) {
            self.enabled = enabled
            self.emails = emails
        }
    }
}

extension CloudflareContracts37.Zones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ct: Ct.Interface, Sendable {
        public protocol Interface {
            var alerting: CloudflareContracts37.Zones.Ct.Alerting { get }
        }
    }
}

extension CloudflareContracts37.Zones.Ct: HTTP.Interface {}

extension CloudflareContracts37.Zones.CustomCertificates {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Prioritize: Prioritize.Interface, Sendable {
        public protocol Interface {
            func replace(
                zoneId: String,
                _ request: CloudflareContracts37.Zones.CustomCertificates.Prioritize.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCertificateResponseCollection
        }
    }
}

extension CloudflareContracts37.Zones.CustomCertificates.Prioritize: HTTP.Interface {}

extension CloudflareContracts37.Zones.CustomCertificates.Prioritize.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "custom_certificates/prioritize"
        HTTP.Body.json(CloudflareContracts37.Zones.CustomCertificates.Prioritize.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesCertificateResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesCertificateResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.CustomCertificates.Prioritize {
    public enum Request {}
}

extension CloudflareContracts37.Zones.CustomCertificates.Prioritize.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var certificates: [CloudflareContracts37.Zones.CustomCertificates.Prioritize.Request.Replace.Certificates]

        public init(certificates: [CloudflareContracts37.Zones.CustomCertificates.Prioritize.Request.Replace.Certificates]) {
            self.certificates = certificates
        }
    }
}

extension CloudflareContracts37.Zones.CustomCertificates.Prioritize.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Certificates: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var priority: Int64?

        public init(id: String? = nil, priority: Int64? = nil) {
            self.id = id
            self.priority = priority
        }
    }
}
