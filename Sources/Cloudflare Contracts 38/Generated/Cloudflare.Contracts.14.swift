public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts38.Zones.Logpush.Datasets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Fields: Fields.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String, datasetId: String) async throws(Cloudflare.Failure) -> Cloudflare.LogpushLogpushFieldResponseCollection
        }
    }
}

extension CloudflareContracts38.Zones.Logpush.Datasets.Fields: HTTP.Interface {}

extension CloudflareContracts38.Zones.Logpush.Datasets.Fields.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "logpush/datasets"
        \.datasetId
        "fields"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LogpushLogpushFieldResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LogpushLogpushFieldResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts38.Zones.Logpush.Datasets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Jobs: Jobs.Interface, Sendable {
        public protocol Interface {
            func list(zoneId: String, datasetId: String) async throws(Cloudflare.Failure) -> Cloudflare.LogpushLogpushJobResponseCollection
        }
    }
}

extension CloudflareContracts38.Zones.Logpush.Datasets.Jobs: HTTP.Interface {}

extension CloudflareContracts38.Zones.Logpush.Datasets.Jobs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "logpush/datasets"
        \.datasetId
        "jobs"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LogpushLogpushJobResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LogpushLogpushJobResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts38.Zones.Logpush {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Datasets: Datasets.Interface, Sendable {
        public protocol Interface {
            var fields: CloudflareContracts38.Zones.Logpush.Datasets.Fields { get }
            var jobs: CloudflareContracts38.Zones.Logpush.Datasets.Jobs { get }
        }
    }
}

extension CloudflareContracts38.Zones.Logpush.Datasets: HTTP.Interface {}

extension CloudflareContracts38.Zones.Logpush.Edge {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Jobs: Jobs.Interface, Sendable {
        public protocol Interface {
            func list(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.LogpushInstantLogsJobResponseCollection
            func create(zoneId: String, _ request: CloudflareContracts38.Zones.Logpush.Edge.Jobs.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.LogpushInstantLogsJobResponseSingle
        }
    }
}

extension CloudflareContracts38.Zones.Logpush.Edge.Jobs: HTTP.Interface {}

extension CloudflareContracts38.Zones.Logpush.Edge.Jobs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "logpush/edge/jobs"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LogpushInstantLogsJobResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LogpushInstantLogsJobResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts38.Zones.Logpush.Edge.Jobs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "logpush/edge/jobs"
        HTTP.Body.json(CloudflareContracts38.Zones.Logpush.Edge.Jobs.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LogpushInstantLogsJobResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LogpushInstantLogsJobResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts38.Zones.Logpush.Edge.Jobs {
    public enum Request {}
}

extension CloudflareContracts38.Zones.Logpush.Edge.Jobs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var fields: String?
        public var filter: String?
        public var sample: Int64?

        public init(fields: String? = nil, filter: String? = nil, sample: Int64? = nil) {
            self.fields = fields
            self.filter = filter
            self.sample = sample
        }
    }
}

extension CloudflareContracts38.Zones.Logpush {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Edge: Edge.Interface, Sendable {
        public protocol Interface {
            var jobs: CloudflareContracts38.Zones.Logpush.Edge.Jobs { get }
        }
    }
}

extension CloudflareContracts38.Zones.Logpush.Edge: HTTP.Interface {}
