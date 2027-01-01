public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_3
public import Cloudflare_Types_7
public import Cloudflare_Types_9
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

extension CloudflareContracts39.Zones.Logs.Received {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Fields: Fields.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.LogshareFieldsResponse
        }
    }
}

extension CloudflareContracts39.Zones.Logs.Received.Fields: HTTP.Interface {}

extension CloudflareContracts39.Zones.Logs.Received.Fields.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "logs/received/fields"
    }
}

extension CloudflareContracts39.Zones.Logs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Received: Received.Interface, Sendable {
        public protocol Interface {
            var fields: CloudflareContracts39.Zones.Logs.Received.Fields { get }
            func get(zoneId: String, _ query: CloudflareContracts39.Zones.Logs.Received.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.LogshareLogsResponseJsonLines
        }
    }
}

extension CloudflareContracts39.Zones.Logs.Received: HTTP.Interface {}

extension CloudflareContracts39.Zones.Logs.Received.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "logs/received"
        HTTP.Query.form(CloudflareContracts39.Zones.Logs.Received.Request.GetQuery.self)
    }
}

extension CloudflareContracts39.Zones.Logs.Received {
    public enum Request {}
}

extension CloudflareContracts39.Zones.Logs.Received.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var end: Cloudflare.LogshareEndForm
        public var start: Cloudflare.LogshareStartForm?
        public var fields: String?
        public var sample: Double?
        public var count: Int64?
        public var timestamps: CloudflareContracts39.Zones.Logs.Received.Request.GetQuery.Timestamps?

        public init(
            end: Cloudflare.LogshareEndForm,
            start: Cloudflare.LogshareStartForm? = nil,
            fields: String? = nil,
            sample: Double? = nil,
            count: Int64? = nil,
            timestamps: CloudflareContracts39.Zones.Logs.Received.Request.GetQuery.Timestamps? = nil
        ) {
            self.end = end
            self.start = start
            self.fields = fields
            self.sample = sample
            self.count = count
            self.timestamps = timestamps
        }
    }
}

extension CloudflareContracts39.Zones.Logs.Received.Request.GetQuery.Timestamps {
    public var description: String { rawValue }
}

extension CloudflareContracts39.Zones.Logs.Received.Request.GetQuery {
    public enum Timestamps: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case unix
        case unixnano
        case rfc3339
    }
}

extension CloudflareContracts39.Zones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Logs: Logs.Interface, Sendable {
        public protocol Interface {
            var control: CloudflareContracts39.Zones.Logs.Control { get }
            var explorer: CloudflareContracts39.Zones.Logs.Explorer { get }
            var rayids: CloudflareContracts39.Zones.Logs.Rayids { get }
            var received: CloudflareContracts39.Zones.Logs.Received { get }
        }
    }
}

extension CloudflareContracts39.Zones.Logs: HTTP.Interface {}

extension CloudflareContracts39.Zones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ManagedHeaders: ManagedHeaders.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String) async throws(Cloudflare.Failure) -> CloudflareContracts39.Zones.ManagedHeaders.Reply.Get
            func update(
                zoneId: String,
                _ request: CloudflareContracts39.Zones.ManagedHeaders.Request.Update
            ) async throws(Cloudflare.Failure) -> CloudflareContracts39.Zones.ManagedHeaders.Reply.Update
            func delete(zoneId: String) async throws(Cloudflare.Failure)
        }
    }
}

extension CloudflareContracts39.Zones.ManagedHeaders: HTTP.Interface {}

extension CloudflareContracts39.Zones.ManagedHeaders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "managed_headers"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts39.Zones.ManagedHeaders.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts39.Zones.ManagedHeaders.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts39.Zones.ManagedHeaders.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/zones"
        \.zoneId
        "managed_headers"
        HTTP.Body.json(CloudflareContracts39.Zones.ManagedHeaders.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts39.Zones.ManagedHeaders.Reply.Update.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts39.Zones.ManagedHeaders.Reply.Update.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts39.Zones.ManagedHeaders.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "managed_headers"
    }
}

extension CloudflareContracts39.Zones.ManagedHeaders {
    public enum Request {}
}

extension CloudflareContracts39.Zones.ManagedHeaders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var managedRequestHeaders: [CloudflareContracts39.Zones.ManagedHeaders.Request.Update.ManagedRequestHeaders]?
        public var managedResponseHeaders: [CloudflareContracts39.Zones.ManagedHeaders.Request.Update.ManagedResponseHeaders]?

        public init(
            managedRequestHeaders: [CloudflareContracts39.Zones.ManagedHeaders.Request.Update.ManagedRequestHeaders]? = nil,
            managedResponseHeaders: [CloudflareContracts39.Zones.ManagedHeaders.Request.Update.ManagedResponseHeaders]? = nil
        ) {
            self.managedRequestHeaders = managedRequestHeaders
            self.managedResponseHeaders = managedResponseHeaders
        }
    }
}

extension CloudflareContracts39.Zones.ManagedHeaders {
    public enum Reply {}
}

extension CloudflareContracts39.Zones.ManagedHeaders.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ManagedTransformsMessage]
        public var messages: [Cloudflare.ManagedTransformsMessage]
        public var result: Cloudflare.ManagedTransformsManagedTransforms
        public let success: CloudflareContracts39.Zones.ManagedHeaders.Reply.Get.Success

        public init(errors: [Cloudflare.ManagedTransformsMessage], messages: [Cloudflare.ManagedTransformsMessage], result: Cloudflare.ManagedTransformsManagedTransforms) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.ManagedTransformsMessage],
            messages: [Cloudflare.ManagedTransformsMessage],
            result: Cloudflare.ManagedTransformsManagedTransforms,
            success: CloudflareContracts39.Zones.ManagedHeaders.Reply.Get.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts39.Zones.ManagedHeaders.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ManagedTransformsMessage]
        public var messages: [Cloudflare.ManagedTransformsMessage]
        public var result: Cloudflare.ManagedTransformsManagedTransforms
        public let success: CloudflareContracts39.Zones.ManagedHeaders.Reply.Update.Success

        public init(errors: [Cloudflare.ManagedTransformsMessage], messages: [Cloudflare.ManagedTransformsMessage], result: Cloudflare.ManagedTransformsManagedTransforms) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.ManagedTransformsMessage],
            messages: [Cloudflare.ManagedTransformsMessage],
            result: Cloudflare.ManagedTransformsManagedTransforms,
            success: CloudflareContracts39.Zones.ManagedHeaders.Reply.Update.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts39.Zones.ManagedHeaders.Reply.Get.Success {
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

extension CloudflareContracts39.Zones.ManagedHeaders.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts39.Zones.ManagedHeaders.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManagedRequestHeaders: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var hasConflict: Bool
        public var id: String
        public var conflictsWith: [String]?

        public init(enabled: Bool, hasConflict: Bool, id: String, conflictsWith: [String]? = nil) {
            self.enabled = enabled
            self.hasConflict = hasConflict
            self.id = id
            self.conflictsWith = conflictsWith
        }
    }
}

extension CloudflareContracts39.Zones.ManagedHeaders.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManagedResponseHeaders: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var hasConflict: Bool
        public var id: String
        public var conflictsWith: [String]?

        public init(enabled: Bool, hasConflict: Bool, id: String, conflictsWith: [String]? = nil) {
            self.enabled = enabled
            self.hasConflict = hasConflict
            self.id = id
            self.conflictsWith = conflictsWith
        }
    }
}

extension CloudflareContracts39.Zones.ManagedHeaders.Reply.Update.Success {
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

extension CloudflareContracts39.Zones.ManagedHeaders.Reply.Update {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts39.Zones.Media {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Usage: Usage.Interface, Sendable {
        public protocol Interface {
            func list(zoneId: String, _ query: CloudflareContracts39.Zones.Media.Usage.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.UsageAnalyticsStreamUsageResponse
        }
    }
}

extension CloudflareContracts39.Zones.Media.Usage: HTTP.Interface {}

extension CloudflareContracts39.Zones.Media.Usage.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "media/usage"
        HTTP.Query.form(CloudflareContracts39.Zones.Media.Usage.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.UsageAnalyticsStreamUsageResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.UsageAnalyticsStreamUsageResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts39.Zones.Media.Usage {
    public enum Request {}
}

extension CloudflareContracts39.Zones.Media.Usage.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var metrics: String?
        public var since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var timeDelta: CloudflareContracts39.Zones.Media.Usage.Request.ListQuery.TimeDelta?
        public var limit: Int64?
        public var filters: String?

        public init(
            metrics: String? = nil,
            since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            timeDelta: CloudflareContracts39.Zones.Media.Usage.Request.ListQuery.TimeDelta? = nil,
            limit: Int64? = nil,
            filters: String? = nil
        ) {
            self.metrics = metrics
            self.since = since
            self.until = until
            self.timeDelta = timeDelta
            self.limit = limit
            self.filters = filters
        }
    }
}

extension CloudflareContracts39.Zones.Media.Usage.Request.ListQuery.TimeDelta {
    public var description: String { rawValue }
}

extension CloudflareContracts39.Zones.Media.Usage.Request.ListQuery {
    public enum TimeDelta: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case hour
        case day
        case week
        case month
        case quarter
        case year
    }
}
