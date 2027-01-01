public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_5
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

extension CloudflareContracts42.Zones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct WaitingRooms: WaitingRooms.Interface, Sendable {
        public protocol Interface {
            var preview: CloudflareContracts42.Zones.WaitingRooms.Preview { get }
            var settings: CloudflareContracts42.Zones.WaitingRooms.Settings { get }
            var events: CloudflareContracts42.Zones.WaitingRooms.Events { get }
            var rules: CloudflareContracts42.Zones.WaitingRooms.Rules { get }
            var status: CloudflareContracts42.Zones.WaitingRooms.Status { get }
            func list(zoneId: String, _ query: CloudflareContracts42.Zones.WaitingRooms.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.WaitingroomResponseCollection
            func create(zoneId: String, _ request: CloudflareContracts42.Zones.WaitingRooms.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.WaitingroomSingleResponse
            func get(zoneId: String, waitingRoomId: String) async throws(Cloudflare.Failure) -> Cloudflare.WaitingroomSingleResponse
            func replace(
                zoneId: String,
                waitingRoomId: String,
                _ request: CloudflareContracts42.Zones.WaitingRooms.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.WaitingroomSingleResponse
            func update(
                zoneId: String,
                waitingRoomId: String,
                _ request: CloudflareContracts42.Zones.WaitingRooms.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.WaitingroomSingleResponse
            func delete(zoneId: String, waitingRoomId: String) async throws(Cloudflare.Failure) -> Cloudflare.WaitingroomWaitingRoomIdResponse
        }
    }
}

extension CloudflareContracts42.Zones.WaitingRooms: HTTP.Interface {}

extension CloudflareContracts42.Zones.WaitingRooms.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "waiting_rooms"
        HTTP.Query.form(CloudflareContracts42.Zones.WaitingRooms.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WaitingroomResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WaitingroomResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Zones.WaitingRooms.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "waiting_rooms"
        HTTP.Body.json(CloudflareContracts42.Zones.WaitingRooms.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WaitingroomSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WaitingroomSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Zones.WaitingRooms.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/zones/{}/waiting_rooms/settings")
        "client/v4/zones"
        \.zoneId
        "waiting_rooms"
        \.waitingRoomId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WaitingroomSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WaitingroomSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Zones.WaitingRooms.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("client/v4/zones/{}/waiting_rooms/settings")
        "client/v4/zones"
        \.zoneId
        "waiting_rooms"
        \.waitingRoomId
        HTTP.Body.json(CloudflareContracts42.Zones.WaitingRooms.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WaitingroomSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WaitingroomSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Zones.WaitingRooms.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        HTTP.Segments.Except("client/v4/zones/{}/waiting_rooms/settings")
        "client/v4/zones"
        \.zoneId
        "waiting_rooms"
        \.waitingRoomId
        HTTP.Body.json(CloudflareContracts42.Zones.WaitingRooms.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WaitingroomSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WaitingroomSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Zones.WaitingRooms.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "waiting_rooms"
        \.waitingRoomId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WaitingroomWaitingRoomIdResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WaitingroomWaitingRoomIdResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Zones.WaitingRooms {
    public enum Request {}
}

extension CloudflareContracts42.Zones.WaitingRooms.Request {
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

extension CloudflareContracts42.Zones.WaitingRooms.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var host: String
        public var name: String
        public var newUsersPerMinute: Int64
        public var totalActiveUsers: Int64
        public var additionalRoutes: [CloudflareContracts42.Zones.WaitingRooms.Request.Create.AdditionalRoutes]?
        public var cookieAttributes: Cloudflare.WaitingroomCookieAttributes?
        public var cookieSuffix: String?
        public var customPageHtml: String?
        public var defaultTemplateLanguage: CloudflareContracts42.Zones.WaitingRooms.Request.Create.DefaultTemplateLanguage?
        public var description: String?
        public var disableSessionRenewal: Bool?
        public var enabledOriginCommands: [String]?
        public var jsonResponseEnabled: Bool?
        public var path: String?
        public var queueAll: Bool?
        public var queueingMethod: CloudflareContracts42.Zones.WaitingRooms.Request.Create.QueueingMethod?
        public var queueingStatusCode: Int64?
        public var sessionDuration: Int64?
        public var suspended: Bool?
        public var turnstileAction: CloudflareContracts42.Zones.WaitingRooms.Request.Create.TurnstileAction?
        public var turnstileMode: CloudflareContracts42.Zones.WaitingRooms.Request.Create.TurnstileMode?

        public init(
            host: String,
            name: String,
            newUsersPerMinute: Int64,
            totalActiveUsers: Int64,
            additionalRoutes: [CloudflareContracts42.Zones.WaitingRooms.Request.Create.AdditionalRoutes]? = nil,
            cookieAttributes: Cloudflare.WaitingroomCookieAttributes? = nil,
            cookieSuffix: String? = nil,
            customPageHtml: String? = nil,
            defaultTemplateLanguage: CloudflareContracts42.Zones.WaitingRooms.Request.Create.DefaultTemplateLanguage? = nil,
            description: String? = nil,
            disableSessionRenewal: Bool? = nil,
            enabledOriginCommands: [String]? = nil,
            jsonResponseEnabled: Bool? = nil,
            path: String? = nil,
            queueAll: Bool? = nil,
            queueingMethod: CloudflareContracts42.Zones.WaitingRooms.Request.Create.QueueingMethod? = nil,
            queueingStatusCode: Int64? = nil,
            sessionDuration: Int64? = nil,
            suspended: Bool? = nil,
            turnstileAction: CloudflareContracts42.Zones.WaitingRooms.Request.Create.TurnstileAction? = nil,
            turnstileMode: CloudflareContracts42.Zones.WaitingRooms.Request.Create.TurnstileMode? = nil
        ) {
            self.host = host
            self.name = name
            self.newUsersPerMinute = newUsersPerMinute
            self.totalActiveUsers = totalActiveUsers
            self.additionalRoutes = additionalRoutes
            self.cookieAttributes = cookieAttributes
            self.cookieSuffix = cookieSuffix
            self.customPageHtml = customPageHtml
            self.defaultTemplateLanguage = defaultTemplateLanguage
            self.description = description
            self.disableSessionRenewal = disableSessionRenewal
            self.enabledOriginCommands = enabledOriginCommands
            self.jsonResponseEnabled = jsonResponseEnabled
            self.path = path
            self.queueAll = queueAll
            self.queueingMethod = queueingMethod
            self.queueingStatusCode = queueingStatusCode
            self.sessionDuration = sessionDuration
            self.suspended = suspended
            self.turnstileAction = turnstileAction
            self.turnstileMode = turnstileMode
        }
    }
}

extension CloudflareContracts42.Zones.WaitingRooms.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var host: String
        public var name: String
        public var newUsersPerMinute: Int64
        public var totalActiveUsers: Int64
        public var additionalRoutes: [CloudflareContracts42.Zones.WaitingRooms.Request.Replace.AdditionalRoutes]?
        public var cookieAttributes: Cloudflare.WaitingroomCookieAttributes?
        public var cookieSuffix: String?
        public var customPageHtml: String?
        public var defaultTemplateLanguage: CloudflareContracts42.Zones.WaitingRooms.Request.Replace.DefaultTemplateLanguage?
        public var description: String?
        public var disableSessionRenewal: Bool?
        public var enabledOriginCommands: [String]?
        public var jsonResponseEnabled: Bool?
        public var path: String?
        public var queueAll: Bool?
        public var queueingMethod: CloudflareContracts42.Zones.WaitingRooms.Request.Replace.QueueingMethod?
        public var queueingStatusCode: Int64?
        public var sessionDuration: Int64?
        public var suspended: Bool?
        public var turnstileAction: CloudflareContracts42.Zones.WaitingRooms.Request.Replace.TurnstileAction?
        public var turnstileMode: CloudflareContracts42.Zones.WaitingRooms.Request.Replace.TurnstileMode?

        public init(
            host: String,
            name: String,
            newUsersPerMinute: Int64,
            totalActiveUsers: Int64,
            additionalRoutes: [CloudflareContracts42.Zones.WaitingRooms.Request.Replace.AdditionalRoutes]? = nil,
            cookieAttributes: Cloudflare.WaitingroomCookieAttributes? = nil,
            cookieSuffix: String? = nil,
            customPageHtml: String? = nil,
            defaultTemplateLanguage: CloudflareContracts42.Zones.WaitingRooms.Request.Replace.DefaultTemplateLanguage? = nil,
            description: String? = nil,
            disableSessionRenewal: Bool? = nil,
            enabledOriginCommands: [String]? = nil,
            jsonResponseEnabled: Bool? = nil,
            path: String? = nil,
            queueAll: Bool? = nil,
            queueingMethod: CloudflareContracts42.Zones.WaitingRooms.Request.Replace.QueueingMethod? = nil,
            queueingStatusCode: Int64? = nil,
            sessionDuration: Int64? = nil,
            suspended: Bool? = nil,
            turnstileAction: CloudflareContracts42.Zones.WaitingRooms.Request.Replace.TurnstileAction? = nil,
            turnstileMode: CloudflareContracts42.Zones.WaitingRooms.Request.Replace.TurnstileMode? = nil
        ) {
            self.host = host
            self.name = name
            self.newUsersPerMinute = newUsersPerMinute
            self.totalActiveUsers = totalActiveUsers
            self.additionalRoutes = additionalRoutes
            self.cookieAttributes = cookieAttributes
            self.cookieSuffix = cookieSuffix
            self.customPageHtml = customPageHtml
            self.defaultTemplateLanguage = defaultTemplateLanguage
            self.description = description
            self.disableSessionRenewal = disableSessionRenewal
            self.enabledOriginCommands = enabledOriginCommands
            self.jsonResponseEnabled = jsonResponseEnabled
            self.path = path
            self.queueAll = queueAll
            self.queueingMethod = queueingMethod
            self.queueingStatusCode = queueingStatusCode
            self.sessionDuration = sessionDuration
            self.suspended = suspended
            self.turnstileAction = turnstileAction
            self.turnstileMode = turnstileMode
        }
    }
}

extension CloudflareContracts42.Zones.WaitingRooms.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var host: String
        public var name: String
        public var newUsersPerMinute: Int64
        public var totalActiveUsers: Int64
        public var additionalRoutes: [CloudflareContracts42.Zones.WaitingRooms.Request.Update.AdditionalRoutes]?
        public var cookieAttributes: Cloudflare.WaitingroomCookieAttributes?
        public var cookieSuffix: String?
        public var customPageHtml: String?
        public var defaultTemplateLanguage: CloudflareContracts42.Zones.WaitingRooms.Request.Update.DefaultTemplateLanguage?
        public var description: String?
        public var disableSessionRenewal: Bool?
        public var enabledOriginCommands: [String]?
        public var jsonResponseEnabled: Bool?
        public var path: String?
        public var queueAll: Bool?
        public var queueingMethod: CloudflareContracts42.Zones.WaitingRooms.Request.Update.QueueingMethod?
        public var queueingStatusCode: Int64?
        public var sessionDuration: Int64?
        public var suspended: Bool?
        public var turnstileAction: CloudflareContracts42.Zones.WaitingRooms.Request.Update.TurnstileAction?
        public var turnstileMode: CloudflareContracts42.Zones.WaitingRooms.Request.Update.TurnstileMode?

        public init(
            host: String,
            name: String,
            newUsersPerMinute: Int64,
            totalActiveUsers: Int64,
            additionalRoutes: [CloudflareContracts42.Zones.WaitingRooms.Request.Update.AdditionalRoutes]? = nil,
            cookieAttributes: Cloudflare.WaitingroomCookieAttributes? = nil,
            cookieSuffix: String? = nil,
            customPageHtml: String? = nil,
            defaultTemplateLanguage: CloudflareContracts42.Zones.WaitingRooms.Request.Update.DefaultTemplateLanguage? = nil,
            description: String? = nil,
            disableSessionRenewal: Bool? = nil,
            enabledOriginCommands: [String]? = nil,
            jsonResponseEnabled: Bool? = nil,
            path: String? = nil,
            queueAll: Bool? = nil,
            queueingMethod: CloudflareContracts42.Zones.WaitingRooms.Request.Update.QueueingMethod? = nil,
            queueingStatusCode: Int64? = nil,
            sessionDuration: Int64? = nil,
            suspended: Bool? = nil,
            turnstileAction: CloudflareContracts42.Zones.WaitingRooms.Request.Update.TurnstileAction? = nil,
            turnstileMode: CloudflareContracts42.Zones.WaitingRooms.Request.Update.TurnstileMode? = nil
        ) {
            self.host = host
            self.name = name
            self.newUsersPerMinute = newUsersPerMinute
            self.totalActiveUsers = totalActiveUsers
            self.additionalRoutes = additionalRoutes
            self.cookieAttributes = cookieAttributes
            self.cookieSuffix = cookieSuffix
            self.customPageHtml = customPageHtml
            self.defaultTemplateLanguage = defaultTemplateLanguage
            self.description = description
            self.disableSessionRenewal = disableSessionRenewal
            self.enabledOriginCommands = enabledOriginCommands
            self.jsonResponseEnabled = jsonResponseEnabled
            self.path = path
            self.queueAll = queueAll
            self.queueingMethod = queueingMethod
            self.queueingStatusCode = queueingStatusCode
            self.sessionDuration = sessionDuration
            self.suspended = suspended
            self.turnstileAction = turnstileAction
            self.turnstileMode = turnstileMode
        }
    }
}

extension CloudflareContracts42.Zones.WaitingRooms.Request.Create.DefaultTemplateLanguage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "en-US": .enUs
            case "es-ES": .esEs
            case "de-DE": .deDe
            case "fr-FR": .frFr
            case "it-IT": .itIt
            case "ja-JP": .jaJp
            case "ko-KR": .koKr
            case "pt-BR": .ptBr
            case "zh-CN": .zhCn
            case "zh-TW": .zhTw
            case "nl-NL": .nlNl
            case "pl-PL": .plPl
            case "id-ID": .idId
            case "tr-TR": .trTr
            case "ar-EG": .arEg
            case "ru-RU": .ruRu
            case "fa-IR": .faIr
            case "bg-BG": .bgBg
            case "hr-HR": .hrHr
            case "cs-CZ": .csCz
            case "da-DK": .daDk
            case "fi-FI": .fiFi
            case "lt-LT": .ltLt
            case "lv-LV": .lvLv
            case "ms-MY": .msMy
            case "nb-NO": .nbNo
            case "ro-RO": .roRo
            case "el-GR": .elGr
            case "he-IL": .heIl
            case "hi-IN": .hiIn
            case "hu-HU": .huHu
            case "sr-BA": .srBa
            case "sk-SK": .skSk
            case "sl-SI": .slSi
            case "sv-SE": .svSe
            case "tl-PH": .tlPh
            case "th-TH": .thTh
            case "uk-UA": .ukUa
            case "vi-VN": .viVn
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enUs: "en-US"
        case .esEs: "es-ES"
        case .deDe: "de-DE"
        case .frFr: "fr-FR"
        case .itIt: "it-IT"
        case .jaJp: "ja-JP"
        case .koKr: "ko-KR"
        case .ptBr: "pt-BR"
        case .zhCn: "zh-CN"
        case .zhTw: "zh-TW"
        case .nlNl: "nl-NL"
        case .plPl: "pl-PL"
        case .idId: "id-ID"
        case .trTr: "tr-TR"
        case .arEg: "ar-EG"
        case .ruRu: "ru-RU"
        case .faIr: "fa-IR"
        case .bgBg: "bg-BG"
        case .hrHr: "hr-HR"
        case .csCz: "cs-CZ"
        case .daDk: "da-DK"
        case .fiFi: "fi-FI"
        case .ltLt: "lt-LT"
        case .lvLv: "lv-LV"
        case .msMy: "ms-MY"
        case .nbNo: "nb-NO"
        case .roRo: "ro-RO"
        case .elGr: "el-GR"
        case .heIl: "he-IL"
        case .hiIn: "hi-IN"
        case .huHu: "hu-HU"
        case .srBa: "sr-BA"
        case .skSk: "sk-SK"
        case .slSi: "sl-SI"
        case .svSe: "sv-SE"
        case .tlPh: "tl-PH"
        case .thTh: "th-TH"
        case .ukUa: "uk-UA"
        case .viVn: "vi-VN"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts42.Zones.WaitingRooms.Request.Create.QueueingMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fifo": .fifo
            case "random": .random
            case "passthrough": .passthrough
            case "reject": .reject
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fifo: "fifo"
        case .random: "random"
        case .passthrough: "passthrough"
        case .reject: "reject"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts42.Zones.WaitingRooms.Request.Create.TurnstileAction {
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

extension CloudflareContracts42.Zones.WaitingRooms.Request.Create.TurnstileMode {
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

extension CloudflareContracts42.Zones.WaitingRooms.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdditionalRoutes: Hashable, Sendable, JSON.Coded {
        public var host: String?
        public var path: String?

        public init(host: String? = nil, path: String? = nil) {
            self.host = host
            self.path = path
        }
    }
}

extension CloudflareContracts42.Zones.WaitingRooms.Request.Create {
    public enum DefaultTemplateLanguage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enUs
        case esEs
        case deDe
        case frFr
        case itIt
        case jaJp
        case koKr
        case ptBr
        case zhCn
        case zhTw
        case nlNl
        case plPl
        case idId
        case trTr
        case arEg
        case ruRu
        case faIr
        case bgBg
        case hrHr
        case csCz
        case daDk
        case fiFi
        case ltLt
        case lvLv
        case msMy
        case nbNo
        case roRo
        case elGr
        case heIl
        case hiIn
        case huHu
        case srBa
        case skSk
        case slSi
        case svSe
        case tlPh
        case thTh
        case ukUa
        case viVn
        case other(String)
    }
}

extension CloudflareContracts42.Zones.WaitingRooms.Request.Create {
    public enum QueueingMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fifo
        case random
        case passthrough
        case reject
        case other(String)
    }
}

extension CloudflareContracts42.Zones.WaitingRooms.Request.Create {
    public enum TurnstileAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case log
        case infiniteQueue
        case other(String)
    }
}

extension CloudflareContracts42.Zones.WaitingRooms.Request.Create {
    public enum TurnstileMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case invisible
        case visibleNonInteractive
        case visibleManaged
        case other(String)
    }
}

extension CloudflareContracts42.Zones.WaitingRooms.Request.Replace.DefaultTemplateLanguage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "en-US": .enUs
            case "es-ES": .esEs
            case "de-DE": .deDe
            case "fr-FR": .frFr
            case "it-IT": .itIt
            case "ja-JP": .jaJp
            case "ko-KR": .koKr
            case "pt-BR": .ptBr
            case "zh-CN": .zhCn
            case "zh-TW": .zhTw
            case "nl-NL": .nlNl
            case "pl-PL": .plPl
            case "id-ID": .idId
            case "tr-TR": .trTr
            case "ar-EG": .arEg
            case "ru-RU": .ruRu
            case "fa-IR": .faIr
            case "bg-BG": .bgBg
            case "hr-HR": .hrHr
            case "cs-CZ": .csCz
            case "da-DK": .daDk
            case "fi-FI": .fiFi
            case "lt-LT": .ltLt
            case "lv-LV": .lvLv
            case "ms-MY": .msMy
            case "nb-NO": .nbNo
            case "ro-RO": .roRo
            case "el-GR": .elGr
            case "he-IL": .heIl
            case "hi-IN": .hiIn
            case "hu-HU": .huHu
            case "sr-BA": .srBa
            case "sk-SK": .skSk
            case "sl-SI": .slSi
            case "sv-SE": .svSe
            case "tl-PH": .tlPh
            case "th-TH": .thTh
            case "uk-UA": .ukUa
            case "vi-VN": .viVn
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enUs: "en-US"
        case .esEs: "es-ES"
        case .deDe: "de-DE"
        case .frFr: "fr-FR"
        case .itIt: "it-IT"
        case .jaJp: "ja-JP"
        case .koKr: "ko-KR"
        case .ptBr: "pt-BR"
        case .zhCn: "zh-CN"
        case .zhTw: "zh-TW"
        case .nlNl: "nl-NL"
        case .plPl: "pl-PL"
        case .idId: "id-ID"
        case .trTr: "tr-TR"
        case .arEg: "ar-EG"
        case .ruRu: "ru-RU"
        case .faIr: "fa-IR"
        case .bgBg: "bg-BG"
        case .hrHr: "hr-HR"
        case .csCz: "cs-CZ"
        case .daDk: "da-DK"
        case .fiFi: "fi-FI"
        case .ltLt: "lt-LT"
        case .lvLv: "lv-LV"
        case .msMy: "ms-MY"
        case .nbNo: "nb-NO"
        case .roRo: "ro-RO"
        case .elGr: "el-GR"
        case .heIl: "he-IL"
        case .hiIn: "hi-IN"
        case .huHu: "hu-HU"
        case .srBa: "sr-BA"
        case .skSk: "sk-SK"
        case .slSi: "sl-SI"
        case .svSe: "sv-SE"
        case .tlPh: "tl-PH"
        case .thTh: "th-TH"
        case .ukUa: "uk-UA"
        case .viVn: "vi-VN"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts42.Zones.WaitingRooms.Request.Replace.QueueingMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fifo": .fifo
            case "random": .random
            case "passthrough": .passthrough
            case "reject": .reject
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fifo: "fifo"
        case .random: "random"
        case .passthrough: "passthrough"
        case .reject: "reject"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts42.Zones.WaitingRooms.Request.Replace.TurnstileAction {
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

extension CloudflareContracts42.Zones.WaitingRooms.Request.Replace.TurnstileMode {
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

extension CloudflareContracts42.Zones.WaitingRooms.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdditionalRoutes: Hashable, Sendable, JSON.Coded {
        public var host: String?
        public var path: String?

        public init(host: String? = nil, path: String? = nil) {
            self.host = host
            self.path = path
        }
    }
}

extension CloudflareContracts42.Zones.WaitingRooms.Request.Replace {
    public enum DefaultTemplateLanguage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enUs
        case esEs
        case deDe
        case frFr
        case itIt
        case jaJp
        case koKr
        case ptBr
        case zhCn
        case zhTw
        case nlNl
        case plPl
        case idId
        case trTr
        case arEg
        case ruRu
        case faIr
        case bgBg
        case hrHr
        case csCz
        case daDk
        case fiFi
        case ltLt
        case lvLv
        case msMy
        case nbNo
        case roRo
        case elGr
        case heIl
        case hiIn
        case huHu
        case srBa
        case skSk
        case slSi
        case svSe
        case tlPh
        case thTh
        case ukUa
        case viVn
        case other(String)
    }
}

extension CloudflareContracts42.Zones.WaitingRooms.Request.Replace {
    public enum QueueingMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fifo
        case random
        case passthrough
        case reject
        case other(String)
    }
}

extension CloudflareContracts42.Zones.WaitingRooms.Request.Replace {
    public enum TurnstileAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case log
        case infiniteQueue
        case other(String)
    }
}

extension CloudflareContracts42.Zones.WaitingRooms.Request.Replace {
    public enum TurnstileMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case invisible
        case visibleNonInteractive
        case visibleManaged
        case other(String)
    }
}

extension CloudflareContracts42.Zones.WaitingRooms.Request.Update.DefaultTemplateLanguage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "en-US": .enUs
            case "es-ES": .esEs
            case "de-DE": .deDe
            case "fr-FR": .frFr
            case "it-IT": .itIt
            case "ja-JP": .jaJp
            case "ko-KR": .koKr
            case "pt-BR": .ptBr
            case "zh-CN": .zhCn
            case "zh-TW": .zhTw
            case "nl-NL": .nlNl
            case "pl-PL": .plPl
            case "id-ID": .idId
            case "tr-TR": .trTr
            case "ar-EG": .arEg
            case "ru-RU": .ruRu
            case "fa-IR": .faIr
            case "bg-BG": .bgBg
            case "hr-HR": .hrHr
            case "cs-CZ": .csCz
            case "da-DK": .daDk
            case "fi-FI": .fiFi
            case "lt-LT": .ltLt
            case "lv-LV": .lvLv
            case "ms-MY": .msMy
            case "nb-NO": .nbNo
            case "ro-RO": .roRo
            case "el-GR": .elGr
            case "he-IL": .heIl
            case "hi-IN": .hiIn
            case "hu-HU": .huHu
            case "sr-BA": .srBa
            case "sk-SK": .skSk
            case "sl-SI": .slSi
            case "sv-SE": .svSe
            case "tl-PH": .tlPh
            case "th-TH": .thTh
            case "uk-UA": .ukUa
            case "vi-VN": .viVn
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enUs: "en-US"
        case .esEs: "es-ES"
        case .deDe: "de-DE"
        case .frFr: "fr-FR"
        case .itIt: "it-IT"
        case .jaJp: "ja-JP"
        case .koKr: "ko-KR"
        case .ptBr: "pt-BR"
        case .zhCn: "zh-CN"
        case .zhTw: "zh-TW"
        case .nlNl: "nl-NL"
        case .plPl: "pl-PL"
        case .idId: "id-ID"
        case .trTr: "tr-TR"
        case .arEg: "ar-EG"
        case .ruRu: "ru-RU"
        case .faIr: "fa-IR"
        case .bgBg: "bg-BG"
        case .hrHr: "hr-HR"
        case .csCz: "cs-CZ"
        case .daDk: "da-DK"
        case .fiFi: "fi-FI"
        case .ltLt: "lt-LT"
        case .lvLv: "lv-LV"
        case .msMy: "ms-MY"
        case .nbNo: "nb-NO"
        case .roRo: "ro-RO"
        case .elGr: "el-GR"
        case .heIl: "he-IL"
        case .hiIn: "hi-IN"
        case .huHu: "hu-HU"
        case .srBa: "sr-BA"
        case .skSk: "sk-SK"
        case .slSi: "sl-SI"
        case .svSe: "sv-SE"
        case .tlPh: "tl-PH"
        case .thTh: "th-TH"
        case .ukUa: "uk-UA"
        case .viVn: "vi-VN"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts42.Zones.WaitingRooms.Request.Update.QueueingMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fifo": .fifo
            case "random": .random
            case "passthrough": .passthrough
            case "reject": .reject
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fifo: "fifo"
        case .random: "random"
        case .passthrough: "passthrough"
        case .reject: "reject"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts42.Zones.WaitingRooms.Request.Update.TurnstileAction {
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

extension CloudflareContracts42.Zones.WaitingRooms.Request.Update.TurnstileMode {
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

extension CloudflareContracts42.Zones.WaitingRooms.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdditionalRoutes: Hashable, Sendable, JSON.Coded {
        public var host: String?
        public var path: String?

        public init(host: String? = nil, path: String? = nil) {
            self.host = host
            self.path = path
        }
    }
}

extension CloudflareContracts42.Zones.WaitingRooms.Request.Update {
    public enum DefaultTemplateLanguage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enUs
        case esEs
        case deDe
        case frFr
        case itIt
        case jaJp
        case koKr
        case ptBr
        case zhCn
        case zhTw
        case nlNl
        case plPl
        case idId
        case trTr
        case arEg
        case ruRu
        case faIr
        case bgBg
        case hrHr
        case csCz
        case daDk
        case fiFi
        case ltLt
        case lvLv
        case msMy
        case nbNo
        case roRo
        case elGr
        case heIl
        case hiIn
        case huHu
        case srBa
        case skSk
        case slSi
        case svSe
        case tlPh
        case thTh
        case ukUa
        case viVn
        case other(String)
    }
}

extension CloudflareContracts42.Zones.WaitingRooms.Request.Update {
    public enum QueueingMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fifo
        case random
        case passthrough
        case reject
        case other(String)
    }
}

extension CloudflareContracts42.Zones.WaitingRooms.Request.Update {
    public enum TurnstileAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case log
        case infiniteQueue
        case other(String)
    }
}

extension CloudflareContracts42.Zones.WaitingRooms.Request.Update {
    public enum TurnstileMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case invisible
        case visibleNonInteractive
        case visibleManaged
        case other(String)
    }
}
