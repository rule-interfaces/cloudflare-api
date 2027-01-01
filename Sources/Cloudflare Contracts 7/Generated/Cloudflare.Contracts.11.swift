public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_13
public import Cloudflare_Types_14
public import Cloudflare_Types_4
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts7.Accounts.Magic.Connectors {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Interrupts: Interrupts.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, connectorId: String) async throws(Cloudflare.Failure) -> Cloudflare.MconnConnectorInterruptsListResponse
            func create(
                accountId: String,
                connectorId: String,
                _ request: CloudflareContracts7.Accounts.Magic.Connectors.Interrupts.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.MconnConnectorInterruptsCreateResponse
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.Connectors.Interrupts: HTTP.Interface {}

extension CloudflareContracts7.Accounts.Magic.Connectors.Interrupts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "magic/connectors"
        \.connectorId
        "interrupts"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MconnConnectorInterruptsListResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MconnConnectorInterruptsListResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.Connectors.Interrupts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "magic/connectors"
        \.connectorId
        "interrupts"
        HTTP.Body.json(CloudflareContracts7.Accounts.Magic.Connectors.Interrupts.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MconnConnectorInterruptsCreateResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MconnConnectorInterruptsCreateResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.Connectors.Interrupts {
    public enum Request {}
}

extension CloudflareContracts7.Accounts.Magic.Connectors.Interrupts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var reboot: Cloudflare.Reboot?
        public var restart: Cloudflare.Reboot?
        public var shutdown: Cloudflare.Reboot?

        public init(reboot: Cloudflare.Reboot? = nil, restart: Cloudflare.Reboot? = nil, shutdown: Cloudflare.Reboot? = nil) {
            self.reboot = reboot
            self.restart = restart
            self.shutdown = shutdown
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.Connectors.Telemetry.Events {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Latest: Latest.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, connectorId: String) async throws(Cloudflare.Failure) -> Cloudflare.MconnTelemetryCustomerEventsLatestGetSuccess
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.Connectors.Telemetry.Events.Latest: HTTP.Interface {}

extension CloudflareContracts7.Accounts.Magic.Connectors.Telemetry.Events.Latest.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "magic/connectors"
        \.connectorId
        "telemetry/events/latest"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MconnTelemetryCustomerEventsLatestGetSuccess.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MconnTelemetryCustomerEventsLatestGetSuccess.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.Connectors.Telemetry {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            var latest: CloudflareContracts7.Accounts.Magic.Connectors.Telemetry.Events.Latest { get }
            func get(
                accountId: String,
                connectorId: String,
                _ query: CloudflareContracts7.Accounts.Magic.Connectors.Telemetry.Events.Request.GetAccountIdConnectorIdQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.MconnTelemetryCustomerEventsListSuccess
            func get(accountId: String, connectorId: String, event: String) async throws(Cloudflare.Failure) -> Cloudflare.MconnTelemetryCustomerEventsGetSuccess
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.Connectors.Telemetry.Events: HTTP.Interface {}

extension CloudflareContracts7.Accounts.Magic.Connectors.Telemetry.Events.GetAccountIdConnectorIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "magic/connectors"
        \.connectorId
        "telemetry/events"
        HTTP.Query.form(CloudflareContracts7.Accounts.Magic.Connectors.Telemetry.Events.Request.GetAccountIdConnectorIdQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MconnTelemetryCustomerEventsListSuccess.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MconnTelemetryCustomerEventsListSuccess.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.Connectors.Telemetry.Events.GetAccountIdConnectorIdEvent: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/magic/connectors/{}/telemetry/events/latest")
        "client/v4/accounts"
        \.accountId
        "magic/connectors"
        \.connectorId
        "telemetry/events"
        \.event
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MconnTelemetryCustomerEventsGetSuccess.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MconnTelemetryCustomerEventsGetSuccess.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.Connectors.Telemetry.Events {
    public enum Request {}
}

extension CloudflareContracts7.Accounts.Magic.Connectors.Telemetry.Events.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAccountIdConnectorIdQuery: Hashable, Sendable, Form.Coded {
        public var from: Int64
        public var to: Int64
        public var limit: Int64?
        public var cursor: String?
        public var k: String?

        public init(from: Int64, to: Int64, limit: Int64? = nil, cursor: String? = nil, k: String? = nil) {
            self.from = from
            self.to = to
            self.limit = limit
            self.cursor = cursor
            self.k = k
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.Connectors.Telemetry.Snapshots {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Latest: Latest.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, connectorId: String) async throws(Cloudflare.Failure) -> Cloudflare.MconnTelemetryCustomerSnapshotsLatestGetSuccess
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.Connectors.Telemetry.Snapshots.Latest: HTTP.Interface {}

extension CloudflareContracts7.Accounts.Magic.Connectors.Telemetry.Snapshots.Latest.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "magic/connectors"
        \.connectorId
        "telemetry/snapshots/latest"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MconnTelemetryCustomerSnapshotsLatestGetSuccess.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MconnTelemetryCustomerSnapshotsLatestGetSuccess.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.Connectors.Telemetry {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Snapshots: Snapshots.Interface, Sendable {
        public protocol Interface {
            var latest: CloudflareContracts7.Accounts.Magic.Connectors.Telemetry.Snapshots.Latest { get }
            func get(
                accountId: String,
                connectorId: String,
                _ query: CloudflareContracts7.Accounts.Magic.Connectors.Telemetry.Snapshots.Request.GetAccountIdConnectorIdQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.MconnTelemetryCustomerSnapshotsListSuccess
            func get(accountId: String, connectorId: String, snapshotT: Double) async throws(Cloudflare.Failure) -> Cloudflare.MconnTelemetryCustomerSnapshotsGetSuccess
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.Connectors.Telemetry.Snapshots: HTTP.Interface {}

extension CloudflareContracts7.Accounts.Magic.Connectors.Telemetry.Snapshots.GetAccountIdConnectorIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "magic/connectors"
        \.connectorId
        "telemetry/snapshots"
        HTTP.Query.form(CloudflareContracts7.Accounts.Magic.Connectors.Telemetry.Snapshots.Request.GetAccountIdConnectorIdQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MconnTelemetryCustomerSnapshotsListSuccess.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MconnTelemetryCustomerSnapshotsListSuccess.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.Connectors.Telemetry.Snapshots.GetAccountIdConnectorIdSnapshotT: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/magic/connectors/{}/telemetry/snapshots/latest")
        "client/v4/accounts"
        \.accountId
        "magic/connectors"
        \.connectorId
        "telemetry/snapshots"
        \.snapshotT
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MconnTelemetryCustomerSnapshotsGetSuccess.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MconnTelemetryCustomerSnapshotsGetSuccess.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.Connectors.Telemetry.Snapshots {
    public enum Request {}
}

extension CloudflareContracts7.Accounts.Magic.Connectors.Telemetry.Snapshots.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAccountIdConnectorIdQuery: Hashable, Sendable, Form.Coded {
        public var from: Int64
        public var to: Int64
        public var limit: Int64?
        public var cursor: String?

        public init(from: Int64, to: Int64, limit: Int64? = nil, cursor: String? = nil) {
            self.from = from
            self.to = to
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.Connectors {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Telemetry: Telemetry.Interface, Sendable {
        public protocol Interface {
            var events: CloudflareContracts7.Accounts.Magic.Connectors.Telemetry.Events { get }
            var snapshots: CloudflareContracts7.Accounts.Magic.Connectors.Telemetry.Snapshots { get }
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.Connectors.Telemetry: HTTP.Interface {}
