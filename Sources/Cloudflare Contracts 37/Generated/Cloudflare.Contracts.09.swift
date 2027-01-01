public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_13
public import Cloudflare_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts37.Zones.DnsRecords.Scan {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Review: Review.Interface, Sendable {
        public protocol Interface {
            func list(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.DnsRecordsDnsResponseCollection
            func create(zoneId: String, _ request: CloudflareContracts37.Zones.DnsRecords.Scan.Review.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.DnsRecordsDnsResponseReviewScan
        }
    }
}

extension CloudflareContracts37.Zones.DnsRecords.Scan.Review: HTTP.Interface {}

extension CloudflareContracts37.Zones.DnsRecords.Scan.Review.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "dns_records/scan/review"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DnsRecordsDnsResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DnsRecordsDnsResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.DnsRecords.Scan.Review.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "dns_records/scan/review"
        HTTP.Body.json(CloudflareContracts37.Zones.DnsRecords.Scan.Review.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DnsRecordsDnsResponseReviewScan.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DnsRecordsDnsResponseReviewScan.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.DnsRecords.Scan.Review {
    public enum Request {}
}

extension CloudflareContracts37.Zones.DnsRecords.Scan.Review.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var accepts: [Cloudflare.DnsRecordsDnsRecordScanBatchAccept]?
        public var rejects: [Cloudflare.DnsRecordsDnsRecordScanBatchReject]?

        public init(accepts: [Cloudflare.DnsRecordsDnsRecordScanBatchAccept]? = nil, rejects: [Cloudflare.DnsRecordsDnsRecordScanBatchReject]? = nil) {
            self.accepts = accepts
            self.rejects = rejects
        }
    }
}

extension CloudflareContracts37.Zones.DnsRecords.Scan {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Trigger: Trigger.Interface, Sendable {
        public protocol Interface {
            func create(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.DnsRecordsDnsResponseTriggerScan
        }
    }
}

extension CloudflareContracts37.Zones.DnsRecords.Scan.Trigger: HTTP.Interface {}

extension CloudflareContracts37.Zones.DnsRecords.Scan.Trigger.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "dns_records/scan/trigger"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DnsRecordsDnsResponseTriggerScan.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DnsRecordsDnsResponseTriggerScan.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.DnsRecords {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Scan: Scan.Interface, Sendable {
        public protocol Interface {
            var review: CloudflareContracts37.Zones.DnsRecords.Scan.Review { get }
            var trigger: CloudflareContracts37.Zones.DnsRecords.Scan.Trigger { get }
            func create(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.DnsRecordsDnsResponseImportScan
        }
    }
}

extension CloudflareContracts37.Zones.DnsRecords.Scan: HTTP.Interface {}

extension CloudflareContracts37.Zones.DnsRecords.Scan.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "dns_records/scan"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DnsRecordsDnsResponseImportScan.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DnsRecordsDnsResponseImportScan.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.DnsRecords {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Usage: Usage.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.DnsRecordsDnsResponseZoneUsage
        }
    }
}

extension CloudflareContracts37.Zones.DnsRecords.Usage: HTTP.Interface {}

extension CloudflareContracts37.Zones.DnsRecords.Usage.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "dns_records/usage"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DnsRecordsDnsResponseZoneUsage.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DnsRecordsDnsResponseZoneUsage.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}
