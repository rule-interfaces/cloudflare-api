public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts42.Zones.WaitingRooms {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            var details: CloudflareContracts42.Zones.WaitingRooms.Events.Details { get }
            func list(
                zoneId: String,
                waitingRoomId: String,
                _ query: CloudflareContracts42.Zones.WaitingRooms.Events.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.WaitingroomEventResponseCollection
            func create(
                zoneId: String,
                waitingRoomId: String,
                _ request: CloudflareContracts42.Zones.WaitingRooms.Events.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.WaitingroomEventResponse
            func get(zoneId: String, waitingRoomId: String, eventId: String) async throws(Cloudflare.Failure) -> Cloudflare.WaitingroomEventResponse
            func replace(
                zoneId: String,
                waitingRoomId: String,
                eventId: String,
                _ request: CloudflareContracts42.Zones.WaitingRooms.Events.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.WaitingroomEventResponse
            func update(
                zoneId: String,
                waitingRoomId: String,
                eventId: String,
                _ request: CloudflareContracts42.Zones.WaitingRooms.Events.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.WaitingroomEventResponse
            func delete(zoneId: String, waitingRoomId: String, eventId: String) async throws(Cloudflare.Failure) -> Cloudflare.WaitingroomEventIdResponse
        }
    }
}

extension CloudflareContracts42.Zones.WaitingRooms.Events: HTTP.Interface {}

extension CloudflareContracts42.Zones.WaitingRooms.Events.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "waiting_rooms"
        \.waitingRoomId
        "events"
        HTTP.Query.form(CloudflareContracts42.Zones.WaitingRooms.Events.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WaitingroomEventResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WaitingroomEventResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Zones.WaitingRooms.Events.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "waiting_rooms"
        \.waitingRoomId
        "events"
        HTTP.Body.json(CloudflareContracts42.Zones.WaitingRooms.Events.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WaitingroomEventResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WaitingroomEventResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Zones.WaitingRooms.Events.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "waiting_rooms"
        \.waitingRoomId
        "events"
        \.eventId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WaitingroomEventResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WaitingroomEventResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Zones.WaitingRooms.Events.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "waiting_rooms"
        \.waitingRoomId
        "events"
        \.eventId
        HTTP.Body.json(CloudflareContracts42.Zones.WaitingRooms.Events.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WaitingroomEventResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WaitingroomEventResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Zones.WaitingRooms.Events.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/zones"
        \.zoneId
        "waiting_rooms"
        \.waitingRoomId
        "events"
        \.eventId
        HTTP.Body.json(CloudflareContracts42.Zones.WaitingRooms.Events.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WaitingroomEventResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WaitingroomEventResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Zones.WaitingRooms.Events.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "waiting_rooms"
        \.waitingRoomId
        "events"
        \.eventId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WaitingroomEventIdResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WaitingroomEventIdResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Zones.WaitingRooms.Events {
    public enum Request {}
}

extension CloudflareContracts42.Zones.WaitingRooms.Events.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?

        public init(page: Int64? = nil, perPage: Int64? = nil) {
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts42.Zones.WaitingRooms.Events.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var eventEndTime: String
        public var eventStartTime: String
        public var name: String
        public var customPageHtml: String?
        public var description: String?
        public var disableSessionRenewal: Bool?
        public var newUsersPerMinute: Int64?
        public var prequeueStartTime: String?
        public var queueingMethod: String?
        public var sessionDuration: Int64?
        public var shuffleAtEventStart: Bool?
        public var suspended: Bool?
        public var totalActiveUsers: Int64?
        public var turnstileAction: CloudflareContracts42.Zones.WaitingRooms.Events.Request.Create.TurnstileAction?
        public var turnstileMode: CloudflareContracts42.Zones.WaitingRooms.Events.Request.Create.TurnstileMode?

        public init(
            eventEndTime: String,
            eventStartTime: String,
            name: String,
            customPageHtml: String? = nil,
            description: String? = nil,
            disableSessionRenewal: Bool? = nil,
            newUsersPerMinute: Int64? = nil,
            prequeueStartTime: String? = nil,
            queueingMethod: String? = nil,
            sessionDuration: Int64? = nil,
            shuffleAtEventStart: Bool? = nil,
            suspended: Bool? = nil,
            totalActiveUsers: Int64? = nil,
            turnstileAction: CloudflareContracts42.Zones.WaitingRooms.Events.Request.Create.TurnstileAction? = nil,
            turnstileMode: CloudflareContracts42.Zones.WaitingRooms.Events.Request.Create.TurnstileMode? = nil
        ) {
            self.eventEndTime = eventEndTime
            self.eventStartTime = eventStartTime
            self.name = name
            self.customPageHtml = customPageHtml
            self.description = description
            self.disableSessionRenewal = disableSessionRenewal
            self.newUsersPerMinute = newUsersPerMinute
            self.prequeueStartTime = prequeueStartTime
            self.queueingMethod = queueingMethod
            self.sessionDuration = sessionDuration
            self.shuffleAtEventStart = shuffleAtEventStart
            self.suspended = suspended
            self.totalActiveUsers = totalActiveUsers
            self.turnstileAction = turnstileAction
            self.turnstileMode = turnstileMode
        }
    }
}

extension CloudflareContracts42.Zones.WaitingRooms.Events.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var eventEndTime: String
        public var eventStartTime: String
        public var name: String
        public var customPageHtml: String?
        public var description: String?
        public var disableSessionRenewal: Bool?
        public var newUsersPerMinute: Int64?
        public var prequeueStartTime: String?
        public var queueingMethod: String?
        public var sessionDuration: Int64?
        public var shuffleAtEventStart: Bool?
        public var suspended: Bool?
        public var totalActiveUsers: Int64?
        public var turnstileAction: CloudflareContracts42.Zones.WaitingRooms.Events.Request.Replace.TurnstileAction?
        public var turnstileMode: CloudflareContracts42.Zones.WaitingRooms.Events.Request.Replace.TurnstileMode?

        public init(
            eventEndTime: String,
            eventStartTime: String,
            name: String,
            customPageHtml: String? = nil,
            description: String? = nil,
            disableSessionRenewal: Bool? = nil,
            newUsersPerMinute: Int64? = nil,
            prequeueStartTime: String? = nil,
            queueingMethod: String? = nil,
            sessionDuration: Int64? = nil,
            shuffleAtEventStart: Bool? = nil,
            suspended: Bool? = nil,
            totalActiveUsers: Int64? = nil,
            turnstileAction: CloudflareContracts42.Zones.WaitingRooms.Events.Request.Replace.TurnstileAction? = nil,
            turnstileMode: CloudflareContracts42.Zones.WaitingRooms.Events.Request.Replace.TurnstileMode? = nil
        ) {
            self.eventEndTime = eventEndTime
            self.eventStartTime = eventStartTime
            self.name = name
            self.customPageHtml = customPageHtml
            self.description = description
            self.disableSessionRenewal = disableSessionRenewal
            self.newUsersPerMinute = newUsersPerMinute
            self.prequeueStartTime = prequeueStartTime
            self.queueingMethod = queueingMethod
            self.sessionDuration = sessionDuration
            self.shuffleAtEventStart = shuffleAtEventStart
            self.suspended = suspended
            self.totalActiveUsers = totalActiveUsers
            self.turnstileAction = turnstileAction
            self.turnstileMode = turnstileMode
        }
    }
}

extension CloudflareContracts42.Zones.WaitingRooms.Events.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var eventEndTime: String
        public var eventStartTime: String
        public var name: String
        public var customPageHtml: String?
        public var description: String?
        public var disableSessionRenewal: Bool?
        public var newUsersPerMinute: Int64?
        public var prequeueStartTime: String?
        public var queueingMethod: String?
        public var sessionDuration: Int64?
        public var shuffleAtEventStart: Bool?
        public var suspended: Bool?
        public var totalActiveUsers: Int64?
        public var turnstileAction: CloudflareContracts42.Zones.WaitingRooms.Events.Request.Update.TurnstileAction?
        public var turnstileMode: CloudflareContracts42.Zones.WaitingRooms.Events.Request.Update.TurnstileMode?

        public init(
            eventEndTime: String,
            eventStartTime: String,
            name: String,
            customPageHtml: String? = nil,
            description: String? = nil,
            disableSessionRenewal: Bool? = nil,
            newUsersPerMinute: Int64? = nil,
            prequeueStartTime: String? = nil,
            queueingMethod: String? = nil,
            sessionDuration: Int64? = nil,
            shuffleAtEventStart: Bool? = nil,
            suspended: Bool? = nil,
            totalActiveUsers: Int64? = nil,
            turnstileAction: CloudflareContracts42.Zones.WaitingRooms.Events.Request.Update.TurnstileAction? = nil,
            turnstileMode: CloudflareContracts42.Zones.WaitingRooms.Events.Request.Update.TurnstileMode? = nil
        ) {
            self.eventEndTime = eventEndTime
            self.eventStartTime = eventStartTime
            self.name = name
            self.customPageHtml = customPageHtml
            self.description = description
            self.disableSessionRenewal = disableSessionRenewal
            self.newUsersPerMinute = newUsersPerMinute
            self.prequeueStartTime = prequeueStartTime
            self.queueingMethod = queueingMethod
            self.sessionDuration = sessionDuration
            self.shuffleAtEventStart = shuffleAtEventStart
            self.suspended = suspended
            self.totalActiveUsers = totalActiveUsers
            self.turnstileAction = turnstileAction
            self.turnstileMode = turnstileMode
        }
    }
}

extension CloudflareContracts42.Zones.WaitingRooms.Events.Request.Create.TurnstileAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "log": .log
            case "infinite_queue": .infiniteQueue
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .log: "log"
        case .infiniteQueue: "infinite_queue"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts42.Zones.WaitingRooms.Events.Request.Create.TurnstileMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "off": .off
            case "invisible": .invisible
            case "visible_non_interactive": .visibleNonInteractive
            case "visible_managed": .visibleManaged
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .off: "off"
        case .invisible: "invisible"
        case .visibleNonInteractive: "visible_non_interactive"
        case .visibleManaged: "visible_managed"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts42.Zones.WaitingRooms.Events.Request.Create {
    public enum TurnstileAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case log
        case infiniteQueue
        case other(String)
    }
}

extension CloudflareContracts42.Zones.WaitingRooms.Events.Request.Create {
    public enum TurnstileMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case invisible
        case visibleNonInteractive
        case visibleManaged
        case other(String)
    }
}

extension CloudflareContracts42.Zones.WaitingRooms.Events.Request.Replace.TurnstileAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "log": .log
            case "infinite_queue": .infiniteQueue
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .log: "log"
        case .infiniteQueue: "infinite_queue"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts42.Zones.WaitingRooms.Events.Request.Replace.TurnstileMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "off": .off
            case "invisible": .invisible
            case "visible_non_interactive": .visibleNonInteractive
            case "visible_managed": .visibleManaged
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .off: "off"
        case .invisible: "invisible"
        case .visibleNonInteractive: "visible_non_interactive"
        case .visibleManaged: "visible_managed"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts42.Zones.WaitingRooms.Events.Request.Replace {
    public enum TurnstileAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case log
        case infiniteQueue
        case other(String)
    }
}

extension CloudflareContracts42.Zones.WaitingRooms.Events.Request.Replace {
    public enum TurnstileMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case invisible
        case visibleNonInteractive
        case visibleManaged
        case other(String)
    }
}

extension CloudflareContracts42.Zones.WaitingRooms.Events.Request.Update.TurnstileAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "log": .log
            case "infinite_queue": .infiniteQueue
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .log: "log"
        case .infiniteQueue: "infinite_queue"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts42.Zones.WaitingRooms.Events.Request.Update.TurnstileMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "off": .off
            case "invisible": .invisible
            case "visible_non_interactive": .visibleNonInteractive
            case "visible_managed": .visibleManaged
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .off: "off"
        case .invisible: "invisible"
        case .visibleNonInteractive: "visible_non_interactive"
        case .visibleManaged: "visible_managed"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts42.Zones.WaitingRooms.Events.Request.Update {
    public enum TurnstileAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case log
        case infiniteQueue
        case other(String)
    }
}

extension CloudflareContracts42.Zones.WaitingRooms.Events.Request.Update {
    public enum TurnstileMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case invisible
        case visibleNonInteractive
        case visibleManaged
        case other(String)
    }
}
