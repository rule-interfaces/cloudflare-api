public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_2
public import Cloudflare_Types_7
public import Cloudflare_Types_8
public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension CloudflareContracts37.Zones.DcvDelegation {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Uuid: Uuid.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesDcvDelegationResponse
        }
    }
}

extension CloudflareContracts37.Zones.DcvDelegation.Uuid: HTTP.Interface {}

extension CloudflareContracts37.Zones.DcvDelegation.Uuid.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "dcv_delegation/uuid"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TlsCertificatesAndHostnamesDcvDelegationResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TlsCertificatesAndHostnamesDcvDelegationResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DcvDelegation: DcvDelegation.Interface, Sendable {
        public protocol Interface {
            var uuid: CloudflareContracts37.Zones.DcvDelegation.Uuid { get }
        }
    }
}

extension CloudflareContracts37.Zones.DcvDelegation: HTTP.Interface {}

extension CloudflareContracts37.Zones.Devices.Policy {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Certificates: Certificates.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesDevicesPolicyCertificatesSingle
            func update(
                zoneId: String,
                _ request: CloudflareContracts37.Zones.Devices.Policy.Certificates.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesDevicesPolicyCertificatesSingle
        }
    }
}

extension CloudflareContracts37.Zones.Devices.Policy.Certificates: HTTP.Interface {}

extension CloudflareContracts37.Zones.Devices.Policy.Certificates.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "devices/policy/certificates"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TeamsDevicesDevicesPolicyCertificatesSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TeamsDevicesDevicesPolicyCertificatesSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.Devices.Policy.Certificates.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/zones"
        \.zoneId
        "devices/policy/certificates"
        HTTP.Body.json(CloudflareContracts37.Zones.Devices.Policy.Certificates.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TeamsDevicesDevicesPolicyCertificatesSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TeamsDevicesDevicesPolicyCertificatesSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.Devices.Policy.Certificates {
    public enum Request {}
}

extension CloudflareContracts37.Zones.Devices.Policy.Certificates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
        }
    }
}

extension CloudflareContracts37.Zones.Devices {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Policy: Policy.Interface, Sendable {
        public protocol Interface {
            var certificates: CloudflareContracts37.Zones.Devices.Policy.Certificates { get }
        }
    }
}

extension CloudflareContracts37.Zones.Devices.Policy: HTTP.Interface {}

extension CloudflareContracts37.Zones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Devices: Devices.Interface, Sendable {
        public protocol Interface {
            var policy: CloudflareContracts37.Zones.Devices.Policy { get }
        }
    }
}

extension CloudflareContracts37.Zones.Devices: HTTP.Interface {}

extension CloudflareContracts37.Zones.DnsAnalytics.Report {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bytime: Bytime.Interface, Sendable {
        public protocol Interface {
            func get(
                zoneId: String,
                _ query: CloudflareContracts37.Zones.DnsAnalytics.Report.Bytime.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts37.Zones.DnsAnalytics.Report.Bytime.Reply.Get
        }
    }
}

extension CloudflareContracts37.Zones.DnsAnalytics.Report.Bytime: HTTP.Interface {}

extension CloudflareContracts37.Zones.DnsAnalytics.Report.Bytime.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "dns_analytics/report/bytime"
        HTTP.Query.form(CloudflareContracts37.Zones.DnsAnalytics.Report.Bytime.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts37.Zones.DnsAnalytics.Report.Bytime.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts37.Zones.DnsAnalytics.Report.Bytime.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.DnsAnalytics.Report.Bytime {
    public enum Request {}
}

extension CloudflareContracts37.Zones.DnsAnalytics.Report.Bytime.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var metrics: String?
        public var dimensions: String?
        public var since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var limit: Int64?
        public var sort: String?
        public var filters: String?
        public var timeDelta: CloudflareContracts37.Zones.DnsAnalytics.Report.Bytime.Request.GetQuery.TimeDelta?

        public init(
            metrics: String? = nil,
            dimensions: String? = nil,
            since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            limit: Int64? = nil,
            sort: String? = nil,
            filters: String? = nil,
            timeDelta: CloudflareContracts37.Zones.DnsAnalytics.Report.Bytime.Request.GetQuery.TimeDelta? = nil
        ) {
            self.metrics = metrics
            self.dimensions = dimensions
            self.since = since
            self.until = until
            self.limit = limit
            self.sort = sort
            self.filters = filters
            self.timeDelta = timeDelta
        }
    }
}

extension CloudflareContracts37.Zones.DnsAnalytics.Report.Bytime {
    public enum Reply {}
}

extension CloudflareContracts37.Zones.DnsAnalytics.Report.Bytime.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts37.Zones.DnsAnalytics.Report.Bytime.Reply.Get.Success
        public var result: Cloudflare.DnsAnalyticsReportBytime?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.DnsAnalyticsReportBytime? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts37.Zones.DnsAnalytics.Report.Bytime.Reply.Get.Success,
            result: Cloudflare.DnsAnalyticsReportBytime?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts37.Zones.DnsAnalytics.Report.Bytime.Request.GetQuery.TimeDelta {
    public var description: String { rawValue }
}

extension CloudflareContracts37.Zones.DnsAnalytics.Report.Bytime.Request.GetQuery {
    public enum TimeDelta: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case all
        case auto
        case year
        case quarter
        case month
        case week
        case day
        case hour
        case dekaminute
        case minute
    }
}

extension CloudflareContracts37.Zones.DnsAnalytics.Report.Bytime.Reply.Get.Success {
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

extension CloudflareContracts37.Zones.DnsAnalytics.Report.Bytime.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts37.Zones.DnsAnalytics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Report: Report.Interface, Sendable {
        public protocol Interface {
            var bytime: CloudflareContracts37.Zones.DnsAnalytics.Report.Bytime { get }
            func get(
                zoneId: String,
                _ query: CloudflareContracts37.Zones.DnsAnalytics.Report.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts37.Zones.DnsAnalytics.Report.Reply.Get
        }
    }
}

extension CloudflareContracts37.Zones.DnsAnalytics.Report: HTTP.Interface {}

extension CloudflareContracts37.Zones.DnsAnalytics.Report.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "dns_analytics/report"
        HTTP.Query.form(CloudflareContracts37.Zones.DnsAnalytics.Report.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts37.Zones.DnsAnalytics.Report.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts37.Zones.DnsAnalytics.Report.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.DnsAnalytics.Report {
    public enum Request {}
}

extension CloudflareContracts37.Zones.DnsAnalytics.Report.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var metrics: String?
        public var dimensions: String?
        public var since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var limit: Int64?
        public var sort: String?
        public var filters: String?

        public init(
            metrics: String? = nil,
            dimensions: String? = nil,
            since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            limit: Int64? = nil,
            sort: String? = nil,
            filters: String? = nil
        ) {
            self.metrics = metrics
            self.dimensions = dimensions
            self.since = since
            self.until = until
            self.limit = limit
            self.sort = sort
            self.filters = filters
        }
    }
}

extension CloudflareContracts37.Zones.DnsAnalytics.Report {
    public enum Reply {}
}

extension CloudflareContracts37.Zones.DnsAnalytics.Report.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts37.Zones.DnsAnalytics.Report.Reply.Get.Success
        public var result: Cloudflare.DnsAnalyticsReport?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.DnsAnalyticsReport? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: CloudflareContracts37.Zones.DnsAnalytics.Report.Reply.Get.Success, result: Cloudflare.DnsAnalyticsReport?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts37.Zones.DnsAnalytics.Report.Reply.Get.Success {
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

extension CloudflareContracts37.Zones.DnsAnalytics.Report.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
