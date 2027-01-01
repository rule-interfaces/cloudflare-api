public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_5
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts42.Zones.WaitingRooms {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rules: Rules.Interface, Sendable {
        public protocol Interface {
            func list(zoneId: String, waitingRoomId: String) async throws(Cloudflare.Failure) -> Cloudflare.WaitingroomRulesResponseCollection
            func create(
                zoneId: String,
                waitingRoomId: String,
                _ request: CloudflareContracts42.Zones.WaitingRooms.Rules.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.WaitingroomRulesResponseCollection
            func replace(zoneId: String, waitingRoomId: String, _ request: [Cloudflare.WaitingroomCreateRule]) async throws(Cloudflare.Failure) -> Cloudflare.WaitingroomRulesResponseCollection
            func update(
                zoneId: String,
                waitingRoomId: String,
                ruleId: String,
                _ request: CloudflareContracts42.Zones.WaitingRooms.Rules.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.WaitingroomRulesResponseCollection
            func delete(zoneId: String, waitingRoomId: String, ruleId: String) async throws(Cloudflare.Failure) -> Cloudflare.WaitingroomRulesResponseCollection
        }
    }
}

extension CloudflareContracts42.Zones.WaitingRooms.Rules: HTTP.Interface {}

extension CloudflareContracts42.Zones.WaitingRooms.Rules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "waiting_rooms"
        \.waitingRoomId
        "rules"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WaitingroomRulesResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WaitingroomRulesResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Zones.WaitingRooms.Rules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "waiting_rooms"
        \.waitingRoomId
        "rules"
        HTTP.Body.json(CloudflareContracts42.Zones.WaitingRooms.Rules.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WaitingroomRulesResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WaitingroomRulesResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Zones.WaitingRooms.Rules.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "waiting_rooms"
        \.waitingRoomId
        "rules"
        HTTP.Body.json([Cloudflare.WaitingroomCreateRule].self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WaitingroomRulesResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WaitingroomRulesResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Zones.WaitingRooms.Rules.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/zones"
        \.zoneId
        "waiting_rooms"
        \.waitingRoomId
        "rules"
        \.ruleId
        HTTP.Body.json(CloudflareContracts42.Zones.WaitingRooms.Rules.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WaitingroomRulesResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WaitingroomRulesResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Zones.WaitingRooms.Rules.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "waiting_rooms"
        \.waitingRoomId
        "rules"
        \.ruleId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WaitingroomRulesResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WaitingroomRulesResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Zones.WaitingRooms.Rules {
    public enum Request {}
}

extension CloudflareContracts42.Zones.WaitingRooms.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public let action: CloudflareContracts42.Zones.WaitingRooms.Rules.Request.Create.Action
        public var expression: String
        public var description: String?
        public var enabled: Bool?

        public init(expression: String, description: String? = nil, enabled: Bool? = nil) {
            self.expression = expression
            self.description = description
            self.enabled = enabled
            self.action = .bypassWaitingRoom
        }

        private init(action: CloudflareContracts42.Zones.WaitingRooms.Rules.Request.Create.Action, expression: String, description: String?, enabled: Bool?) {
            self.action = action
            self.expression = expression
            self.description = description
            self.enabled = enabled
        }
    }
}

extension CloudflareContracts42.Zones.WaitingRooms.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public let action: CloudflareContracts42.Zones.WaitingRooms.Rules.Request.Update.Action
        public var expression: String
        public var description: String?
        public var enabled: Bool?
        public var position: Cloudflare.WaitingroomRulePosition?

        public init(expression: String, description: String? = nil, enabled: Bool? = nil, position: Cloudflare.WaitingroomRulePosition? = nil) {
            self.expression = expression
            self.description = description
            self.enabled = enabled
            self.position = position
            self.action = .bypassWaitingRoom
        }

        private init(
            action: CloudflareContracts42.Zones.WaitingRooms.Rules.Request.Update.Action,
            expression: String,
            description: String?,
            enabled: Bool?,
            position: Cloudflare.WaitingroomRulePosition?
        ) {
            self.action = action
            self.expression = expression
            self.description = description
            self.enabled = enabled
            self.position = position
        }
    }
}

extension CloudflareContracts42.Zones.WaitingRooms.Rules.Request.Create.Action {
    public var description: String { rawValue }
}

extension CloudflareContracts42.Zones.WaitingRooms.Rules.Request.Create {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bypassWaitingRoom = "bypass_waiting_room"
    }
}

extension CloudflareContracts42.Zones.WaitingRooms.Rules.Request.Update.Action {
    public var description: String { rawValue }
}

extension CloudflareContracts42.Zones.WaitingRooms.Rules.Request.Update {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bypassWaitingRoom = "bypass_waiting_room"
    }
}

extension CloudflareContracts42.Zones.WaitingRooms {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Status: Status.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String, waitingRoomId: String) async throws(Cloudflare.Failure) -> Cloudflare.WaitingroomStatusResponse
        }
    }
}

extension CloudflareContracts42.Zones.WaitingRooms.Status: HTTP.Interface {}

extension CloudflareContracts42.Zones.WaitingRooms.Status.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "waiting_rooms"
        \.waitingRoomId
        "status"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WaitingroomStatusResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WaitingroomStatusResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}
