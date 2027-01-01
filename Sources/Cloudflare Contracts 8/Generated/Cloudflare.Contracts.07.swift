public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_4
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_3986
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_3986
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CloudflareContracts8.Accounts.Realtime.Kit {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Presets: Presets.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                appId: String,
                _ query: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.List
            func create(
                accountId: String,
                appId: String,
                _ request: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create
            func get(
                accountId: String,
                appId: String,
                presetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get
            func replace(
                accountId: String,
                appId: String,
                presetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace
            ) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace
            func update(
                accountId: String,
                appId: String,
                presetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update
            ) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update
            func delete(
                accountId: String,
                appId: String,
                presetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets: HTTP.Interface {}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/realtime/kit/apps/{}")
        "client/v4/accounts"
        \.accountId
        "realtime/kit"
        \.appId
        "presets"
        HTTP.Query.form(CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "realtime/kit"
        \.appId
        "presets"
        HTTP.Body.json(CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "realtime/kit"
        \.appId
        "presets"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "realtime/kit"
        \.appId
        "presets"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "realtime/kit"
        \.appId
        "presets"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "realtime/kit"
        \.appId
        "presets"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets {
    public enum Request {}
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var perPage: Int64?
        public var pageNo: Int64?
        public var search: String?

        public init(perPage: Int64? = nil, pageNo: Int64? = nil, search: String? = nil) {
            self.perPage = perPage
            self.pageNo = pageNo
            self.search = search
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var config: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Config
        public var name: String
        public var permissions: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Permissions
        public var ui: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Ui

        @inline(never)
        public init(
            config: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Config,
            name: String,
            permissions: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Permissions,
            ui: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Ui
        ) {
            self.config = config
            self.name = name
            self.permissions = permissions
            self.ui = ui
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var config: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Config
        public var name: String
        public var permissions: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Permissions
        public var ui: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Ui

        @inline(never)
        public init(
            config: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Config,
            name: String,
            permissions: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Permissions,
            ui: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Ui
        ) {
            self.config = config
            self.name = name
            self.permissions = permissions
            self.ui = ui
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var config: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Config?
        public var name: String?
        public var permissions: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Permissions?
        public var ui: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Ui?

        @inline(never)
        public init(
            config: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Config? = nil,
            name: String? = nil,
            permissions: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Permissions? = nil,
            ui: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Ui? = nil
        ) {
            self.config = config
            self.name = name
            self.permissions = permissions
            self.ui = ui
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets {
    public enum Reply {}
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Cloudflare.RealtimekitPresetListItem]
        public var paging: Cloudflare.RealtimekitPagingInfo
        public var success: Bool

        public init(data: [Cloudflare.RealtimekitPresetListItem], paging: Cloudflare.RealtimekitPagingInfo, success: Bool) {
            self.data = data
            self.paging = paging
            self.success = success
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data
        public var success: Bool

        @inline(never)
        public init(data: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data, success: Bool) {
            self.data = data
            self.success = success
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var data: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data
        public var success: Bool

        @inline(never)
        public init(data: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data, success: Bool) {
            self.data = data
            self.success = success
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data
        public var success: Bool

        @inline(never)
        public init(data: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data, success: Bool) {
            self.data = data
            self.success = success
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data
        public var success: Bool

        @inline(never)
        public init(data: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data, success: Bool) {
            self.data = data
            self.success = success
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var data: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data
        public var success: Bool

        @inline(never)
        public init(data: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data, success: Bool) {
            self.data = data
            self.success = success
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Config.Media.Screenshare.Quality {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "hd": .hd
            case "vga": .vga
            case "qvga": .qvga
            case "fhd": .fhd
            case "uhd": .uhd
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .hd: "hd"
        case .vga: "vga"
        case .qvga: "qvga"
        case .fhd: "fhd"
        case .uhd: "uhd"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Config.Media.Screenshare {
    public enum Quality: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hd
        case vga
        case qvga
        case fhd
        case uhd
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Config.Media.Video.Quality {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "hd": .hd
            case "vga": .vga
            case "qvga": .qvga
            case "fhd": .fhd
            case "uhd": .uhd
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .hd: "hd"
        case .vga: "vga"
        case .qvga: "qvga"
        case .fhd: "fhd"
        case .uhd: "uhd"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Config.Media.Video {
    public enum Quality: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hd
        case vga
        case qvga
        case fhd
        case uhd
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Config.Media {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Screenshare: Hashable, Sendable, JSON.Coded {
        public var frameRate: Double
        public var quality: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Config.Media.Screenshare.Quality

        public init(frameRate: Double, quality: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Config.Media.Screenshare.Quality) {
            self.frameRate = frameRate
            self.quality = quality
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Config.Media {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Video: Hashable, Sendable, JSON.Coded {
        public var frameRate: Double
        public var quality: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Config.Media.Video.Quality
        public var simulcast: Bool?

        public init(frameRate: Double, quality: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Config.Media.Video.Quality, simulcast: Bool? = nil) {
            self.frameRate = frameRate
            self.quality = quality
            self.simulcast = simulcast
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Config.ViewType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GROUP_CALL": .groupCall
            case "WEBINAR": .webinar
            case "AUDIO_ROOM": .audioRoom
            case "LIVESTREAM": .livestream
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .groupCall: "GROUP_CALL"
        case .webinar: "WEBINAR"
        case .audioRoom: "AUDIO_ROOM"
        case .livestream: "LIVESTREAM"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Config {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MaxVideoStreams: Hashable, Sendable, JSON.Coded {
        public var desktop: Double
        public var mobile: Double

        public init(desktop: Double, mobile: Double) {
            self.desktop = desktop
            self.mobile = mobile
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Config {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Media: Hashable, Sendable, JSON.Coded {
        public var screenshare: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Config.Media.Screenshare
        public var video: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Config.Media.Video
        public var audio: Cloudflare.Audio?

        public init(
            screenshare: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Config.Media.Screenshare,
            video: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Config.Media.Video,
            audio: Cloudflare.Audio? = nil
        ) {
            self.screenshare = screenshare
            self.video = video
            self.audio = audio
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Config {
    public enum ViewType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case groupCall
        case webinar
        case audioRoom
        case livestream
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Permissions.Chat {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Private: Hashable, Sendable, JSON.Coded {
        public var canReceive: Bool
        public var canSend: Bool
        public var files: Bool
        public var text: Bool

        public init(canReceive: Bool, canSend: Bool, files: Bool, text: Bool) {
            self.canReceive = canReceive
            self.canSend = canSend
            self.files = files
            self.text = text
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Permissions.Chat {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Public: Hashable, Sendable, JSON.Coded {
        public var canSend: Bool
        public var files: Bool
        public var text: Bool

        public init(canSend: Bool, files: Bool, text: Bool) {
            self.canSend = canSend
            self.files = files
            self.text = text
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Permissions.Plugins.Config.AccessControl {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FULL_ACCESS": .fullAccess
            case "VIEW_ONLY": .viewOnly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fullAccess: "FULL_ACCESS"
        case .viewOnly: "VIEW_ONLY"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Permissions.Plugins.Config {
    public enum AccessControl: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fullAccess
        case viewOnly
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Permissions.Plugins {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        public var accessControl: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Permissions.Plugins.Config.AccessControl?
        public var handlesViewOnly: Bool?
        @Rest
        public var additional: [String: JSON]

        public init(
            accessControl: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Permissions.Plugins.Config.AccessControl? = nil,
            handlesViewOnly: Bool? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.accessControl = accessControl
            self.handlesViewOnly = handlesViewOnly
            self.additional = additional
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Permissions.RecorderType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RECORDER": .recorder
            case "LIVESTREAMER": .livestreamer
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .recorder: "RECORDER"
        case .livestreamer: "LIVESTREAMER"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Permissions.StageAccess {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALLOWED": .allowed
            case "NOT_ALLOWED": .notAllowed
            case "CAN_REQUEST": .canRequest
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allowed: "ALLOWED"
        case .notAllowed: "NOT_ALLOWED"
        case .canRequest: "CAN_REQUEST"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Permissions.WaitingRoomType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SKIP": .skip
            case "ON_PRIVILEGED_USER_ENTRY": .onPrivilegedUserEntry
            case "SKIP_ON_ACCEPT": .skipOnAccept
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .skip: "SKIP"
        case .onPrivilegedUserEntry: "ON_PRIVILEGED_USER_ENTRY"
        case .skipOnAccept: "SKIP_ON_ACCEPT"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Permissions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Chat: Hashable, Sendable, JSON.Coded {
        public var `private`: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Permissions.Chat.Private
        public var `public`: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Permissions.Chat.Public

        public init(
            private: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Permissions.Chat.Private,
            public: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Permissions.Chat.Public
        ) {
            self.`private` = `private`
            self.`public` = `public`
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Permissions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectedMeetings: Hashable, Sendable, JSON.Coded {
        public var canAlterConnectedMeetings: Bool
        public var canSwitchConnectedMeetings: Bool
        public var canSwitchToParentMeeting: Bool

        public init(canAlterConnectedMeetings: Bool, canSwitchConnectedMeetings: Bool, canSwitchToParentMeeting: Bool) {
            self.canAlterConnectedMeetings = canAlterConnectedMeetings
            self.canSwitchConnectedMeetings = canSwitchConnectedMeetings
            self.canSwitchToParentMeeting = canSwitchToParentMeeting
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Permissions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Media: Hashable, Sendable, JSON.Coded {
        public var audio: Cloudflare.Audio2
        public var screenshare: Cloudflare.Audio2
        public var video: Cloudflare.Audio2

        public init(audio: Cloudflare.Audio2, screenshare: Cloudflare.Audio2, video: Cloudflare.Audio2) {
            self.audio = audio
            self.screenshare = screenshare
            self.video = video
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Permissions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Plugins: Hashable, Sendable, JSON.Coded {
        public var canClose: Bool
        public var canEditConfig: Bool
        public var canStart: Bool
        public var config: [String: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Permissions.Plugins.Config]

        public init(canClose: Bool, canEditConfig: Bool, canStart: Bool, config: [String: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Permissions.Plugins.Config]) {
            self.canClose = canClose
            self.canEditConfig = canEditConfig
            self.canStart = canStart
            self.config = config
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Permissions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Polls: Hashable, Sendable, JSON.Coded {
        public var canCreate: Bool
        public var canView: Bool
        public var canVote: Bool

        public init(canCreate: Bool, canView: Bool, canVote: Bool) {
            self.canCreate = canCreate
            self.canView = canView
            self.canVote = canVote
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Permissions {
    public enum RecorderType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case recorder
        case livestreamer
        case none
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Permissions {
    public enum StageAccess: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allowed
        case notAllowed
        case canRequest
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Permissions {
    public enum WaitingRoomType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case skip
        case onPrivilegedUserEntry
        case skipOnAccept
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Ui.DesignTokens.BorderRadius {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "sharp": .sharp
            case "rounded": .rounded
            case "extra-rounded": .extraRounded
            case "circular": .circular
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sharp: "sharp"
        case .rounded: "rounded"
        case .extraRounded: "extra-rounded"
        case .circular: "circular"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Ui.DesignTokens.BorderWidth {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "thin": .thin
            case "fat": .fat
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .thin: "thin"
        case .fat: "fat"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Ui.DesignTokens.Colors {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Background: Hashable, Sendable, JSON.Coded {
        @Named("600")
        public var _600: String
        @Named("700")
        public var _700: String
        @Named("800")
        public var _800: String
        @Named("900")
        public var _900: String
        @Named("1000")
        public var _1000: String

        public init(_600: String, _700: String, _800: String, _900: String, _1000: String) {
            self._600 = _600
            self._700 = _700
            self._800 = _800
            self._900 = _900
            self._1000 = _1000
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Ui.DesignTokens.Colors {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Brand: Hashable, Sendable, JSON.Coded {
        @Named("300")
        public var _300: String
        @Named("400")
        public var _400: String
        @Named("500")
        public var _500: String
        @Named("600")
        public var _600: String
        @Named("700")
        public var _700: String

        public init(_300: String, _400: String, _500: String, _600: String, _700: String) {
            self._300 = _300
            self._400 = _400
            self._500 = _500
            self._600 = _600
            self._700 = _700
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Ui.DesignTokens.Theme {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "darkest": .darkest
            case "dark": .dark
            case "light": .light
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .darkest: "darkest"
        case .dark: "dark"
        case .light: "light"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Ui.DesignTokens {
    public enum BorderRadius: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sharp
        case rounded
        case extraRounded
        case circular
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Ui.DesignTokens {
    public enum BorderWidth: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case thin
        case fat
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Ui.DesignTokens {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Colors: Hashable, Sendable, JSON.Coded {
        public var background: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Ui.DesignTokens.Colors.Background
        public var brand: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Ui.DesignTokens.Colors.Brand
        public var danger: String
        public var success: String
        public var text: String
        public var textOnBrand: String
        public var videoBg: String
        public var warning: String

        public init(
            background: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Ui.DesignTokens.Colors.Background,
            brand: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Ui.DesignTokens.Colors.Brand,
            danger: String,
            success: String,
            text: String,
            textOnBrand: String,
            videoBg: String,
            warning: String
        ) {
            self.background = background
            self.brand = brand
            self.danger = danger
            self.success = success
            self.text = text
            self.textOnBrand = textOnBrand
            self.videoBg = videoBg
            self.warning = warning
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Ui.DesignTokens {
    public enum Theme: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case darkest
        case dark
        case light
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Ui {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DesignTokens: Hashable, Sendable, JSON.Coded {
        public var borderRadius: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Ui.DesignTokens.BorderRadius
        public var borderWidth: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Ui.DesignTokens.BorderWidth
        public var colors: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Ui.DesignTokens.Colors
        public var spacingBase: Double
        public var theme: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Ui.DesignTokens.Theme
        public var fontFamily: String?
        public var googleFont: String?
        public var logo: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            borderRadius: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Ui.DesignTokens.BorderRadius,
            borderWidth: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Ui.DesignTokens.BorderWidth,
            colors: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Ui.DesignTokens.Colors,
            spacingBase: Double,
            theme: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Ui.DesignTokens.Theme,
            fontFamily: String? = nil,
            googleFont: String? = nil,
            logo: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.borderRadius = borderRadius
            self.borderWidth = borderWidth
            self.colors = colors
            self.spacingBase = spacingBase
            self.theme = theme
            self.fontFamily = fontFamily
            self.googleFont = googleFont
            self.logo = logo
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        public var maxScreenshareCount: Int64
        public var maxVideoStreams: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Config.MaxVideoStreams
        public var media: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Config.Media
        public var viewType: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Config.ViewType
        public var livestreamViewerQualities: [Int64]?

        public init(
            maxScreenshareCount: Int64,
            maxVideoStreams: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Config.MaxVideoStreams,
            media: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Config.Media,
            viewType: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Config.ViewType,
            livestreamViewerQualities: [Int64]? = nil
        ) {
            self.maxScreenshareCount = maxScreenshareCount
            self.maxVideoStreams = maxVideoStreams
            self.media = media
            self.viewType = viewType
            self.livestreamViewerQualities = livestreamViewerQualities
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Permissions: Hashable, Sendable, JSON.Coded {
        public var acceptWaitingRequests: Bool
        public var canAcceptProductionRequests: Bool
        public var canChangeParticipantPermissions: Bool
        public var canEditDisplayName: Bool
        public var canLivestream: Bool
        public var canRecord: Bool
        public var canSpotlight: Bool
        public var chat: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Permissions.Chat
        public var connectedMeetings: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Permissions.ConnectedMeetings
        public var disableParticipantAudio: Bool
        public var disableParticipantScreensharing: Bool
        public var disableParticipantVideo: Bool
        public var hiddenParticipant: Bool
        public var kickParticipant: Bool
        public var media: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Permissions.Media
        public var pinParticipant: Bool
        public var plugins: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Permissions.Plugins
        public var polls: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Permissions.Polls
        public var recorderType: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Permissions.RecorderType
        public var showParticipantList: Bool
        public var waitingRoomType: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Permissions.WaitingRoomType
        public var acceptStageRequests: Bool?
        public var canEditMeetingTitle: Bool?
        public var isRecorder: Bool?
        public var stageAccess: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Permissions.StageAccess?
        public var stageEnabled: Bool?
        public var transcriptionEnabled: Bool?

        public init(
            acceptWaitingRequests: Bool,
            canAcceptProductionRequests: Bool,
            canChangeParticipantPermissions: Bool,
            canEditDisplayName: Bool,
            canLivestream: Bool,
            canRecord: Bool,
            canSpotlight: Bool,
            chat: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Permissions.Chat,
            connectedMeetings: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Permissions.ConnectedMeetings,
            disableParticipantAudio: Bool,
            disableParticipantScreensharing: Bool,
            disableParticipantVideo: Bool,
            hiddenParticipant: Bool,
            kickParticipant: Bool,
            media: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Permissions.Media,
            pinParticipant: Bool,
            plugins: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Permissions.Plugins,
            polls: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Permissions.Polls,
            recorderType: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Permissions.RecorderType,
            showParticipantList: Bool,
            waitingRoomType: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Permissions.WaitingRoomType,
            acceptStageRequests: Bool? = nil,
            canEditMeetingTitle: Bool? = nil,
            isRecorder: Bool? = nil,
            stageAccess: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Permissions.StageAccess? = nil,
            stageEnabled: Bool? = nil,
            transcriptionEnabled: Bool? = nil
        ) {
            self.acceptWaitingRequests = acceptWaitingRequests
            self.canAcceptProductionRequests = canAcceptProductionRequests
            self.canChangeParticipantPermissions = canChangeParticipantPermissions
            self.canEditDisplayName = canEditDisplayName
            self.canLivestream = canLivestream
            self.canRecord = canRecord
            self.canSpotlight = canSpotlight
            self.chat = chat
            self.connectedMeetings = connectedMeetings
            self.disableParticipantAudio = disableParticipantAudio
            self.disableParticipantScreensharing = disableParticipantScreensharing
            self.disableParticipantVideo = disableParticipantVideo
            self.hiddenParticipant = hiddenParticipant
            self.kickParticipant = kickParticipant
            self.media = media
            self.pinParticipant = pinParticipant
            self.plugins = plugins
            self.polls = polls
            self.recorderType = recorderType
            self.showParticipantList = showParticipantList
            self.waitingRoomType = waitingRoomType
            self.acceptStageRequests = acceptStageRequests
            self.canEditMeetingTitle = canEditMeetingTitle
            self.isRecorder = isRecorder
            self.stageAccess = stageAccess
            self.stageEnabled = stageEnabled
            self.transcriptionEnabled = transcriptionEnabled
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ui: Hashable, Sendable, JSON.Coded {
        public var designTokens: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Ui.DesignTokens

        public init(designTokens: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Create.Ui.DesignTokens) {
            self.designTokens = designTokens
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Config.Media.Screenshare.Quality {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "hd": .hd
            case "vga": .vga
            case "qvga": .qvga
            case "fhd": .fhd
            case "uhd": .uhd
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .hd: "hd"
        case .vga: "vga"
        case .qvga: "qvga"
        case .fhd: "fhd"
        case .uhd: "uhd"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Config.Media.Screenshare {
    public enum Quality: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hd
        case vga
        case qvga
        case fhd
        case uhd
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Config.Media.Video.Quality {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "hd": .hd
            case "vga": .vga
            case "qvga": .qvga
            case "fhd": .fhd
            case "uhd": .uhd
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .hd: "hd"
        case .vga: "vga"
        case .qvga: "qvga"
        case .fhd: "fhd"
        case .uhd: "uhd"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Config.Media.Video {
    public enum Quality: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hd
        case vga
        case qvga
        case fhd
        case uhd
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Config.Media {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Screenshare: Hashable, Sendable, JSON.Coded {
        public var frameRate: Double
        public var quality: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Config.Media.Screenshare.Quality

        public init(frameRate: Double, quality: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Config.Media.Screenshare.Quality) {
            self.frameRate = frameRate
            self.quality = quality
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Config.Media {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Video: Hashable, Sendable, JSON.Coded {
        public var frameRate: Double
        public var quality: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Config.Media.Video.Quality
        public var simulcast: Bool?

        public init(frameRate: Double, quality: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Config.Media.Video.Quality, simulcast: Bool? = nil) {
            self.frameRate = frameRate
            self.quality = quality
            self.simulcast = simulcast
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Config.ViewType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GROUP_CALL": .groupCall
            case "WEBINAR": .webinar
            case "AUDIO_ROOM": .audioRoom
            case "LIVESTREAM": .livestream
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .groupCall: "GROUP_CALL"
        case .webinar: "WEBINAR"
        case .audioRoom: "AUDIO_ROOM"
        case .livestream: "LIVESTREAM"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Config {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MaxVideoStreams: Hashable, Sendable, JSON.Coded {
        public var desktop: Double
        public var mobile: Double

        public init(desktop: Double, mobile: Double) {
            self.desktop = desktop
            self.mobile = mobile
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Config {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Media: Hashable, Sendable, JSON.Coded {
        public var screenshare: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Config.Media.Screenshare
        public var video: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Config.Media.Video
        public var audio: Cloudflare.Audio?

        public init(
            screenshare: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Config.Media.Screenshare,
            video: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Config.Media.Video,
            audio: Cloudflare.Audio? = nil
        ) {
            self.screenshare = screenshare
            self.video = video
            self.audio = audio
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Config {
    public enum ViewType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case groupCall
        case webinar
        case audioRoom
        case livestream
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Permissions.Chat {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Private: Hashable, Sendable, JSON.Coded {
        public var canReceive: Bool
        public var canSend: Bool
        public var files: Bool
        public var text: Bool

        public init(canReceive: Bool, canSend: Bool, files: Bool, text: Bool) {
            self.canReceive = canReceive
            self.canSend = canSend
            self.files = files
            self.text = text
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Permissions.Chat {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Public: Hashable, Sendable, JSON.Coded {
        public var canSend: Bool
        public var files: Bool
        public var text: Bool

        public init(canSend: Bool, files: Bool, text: Bool) {
            self.canSend = canSend
            self.files = files
            self.text = text
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Permissions.Plugins.Config.AccessControl {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FULL_ACCESS": .fullAccess
            case "VIEW_ONLY": .viewOnly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fullAccess: "FULL_ACCESS"
        case .viewOnly: "VIEW_ONLY"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Permissions.Plugins.Config {
    public enum AccessControl: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fullAccess
        case viewOnly
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Permissions.Plugins {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        public var accessControl: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Permissions.Plugins.Config.AccessControl?
        public var handlesViewOnly: Bool?
        @Rest
        public var additional: [String: JSON]

        public init(
            accessControl: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Permissions.Plugins.Config.AccessControl? = nil,
            handlesViewOnly: Bool? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.accessControl = accessControl
            self.handlesViewOnly = handlesViewOnly
            self.additional = additional
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Permissions.RecorderType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RECORDER": .recorder
            case "LIVESTREAMER": .livestreamer
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .recorder: "RECORDER"
        case .livestreamer: "LIVESTREAMER"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Permissions.StageAccess {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALLOWED": .allowed
            case "NOT_ALLOWED": .notAllowed
            case "CAN_REQUEST": .canRequest
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allowed: "ALLOWED"
        case .notAllowed: "NOT_ALLOWED"
        case .canRequest: "CAN_REQUEST"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Permissions.WaitingRoomType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SKIP": .skip
            case "ON_PRIVILEGED_USER_ENTRY": .onPrivilegedUserEntry
            case "SKIP_ON_ACCEPT": .skipOnAccept
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .skip: "SKIP"
        case .onPrivilegedUserEntry: "ON_PRIVILEGED_USER_ENTRY"
        case .skipOnAccept: "SKIP_ON_ACCEPT"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Permissions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Chat: Hashable, Sendable, JSON.Coded {
        public var `private`: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Permissions.Chat.Private
        public var `public`: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Permissions.Chat.Public

        public init(
            private: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Permissions.Chat.Private,
            public: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Permissions.Chat.Public
        ) {
            self.`private` = `private`
            self.`public` = `public`
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Permissions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectedMeetings: Hashable, Sendable, JSON.Coded {
        public var canAlterConnectedMeetings: Bool
        public var canSwitchConnectedMeetings: Bool
        public var canSwitchToParentMeeting: Bool

        public init(canAlterConnectedMeetings: Bool, canSwitchConnectedMeetings: Bool, canSwitchToParentMeeting: Bool) {
            self.canAlterConnectedMeetings = canAlterConnectedMeetings
            self.canSwitchConnectedMeetings = canSwitchConnectedMeetings
            self.canSwitchToParentMeeting = canSwitchToParentMeeting
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Permissions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Media: Hashable, Sendable, JSON.Coded {
        public var audio: Cloudflare.Audio2
        public var screenshare: Cloudflare.Audio2
        public var video: Cloudflare.Audio2

        public init(audio: Cloudflare.Audio2, screenshare: Cloudflare.Audio2, video: Cloudflare.Audio2) {
            self.audio = audio
            self.screenshare = screenshare
            self.video = video
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Permissions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Plugins: Hashable, Sendable, JSON.Coded {
        public var canClose: Bool
        public var canEditConfig: Bool
        public var canStart: Bool
        public var config: [String: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Permissions.Plugins.Config]

        public init(canClose: Bool, canEditConfig: Bool, canStart: Bool, config: [String: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Permissions.Plugins.Config]) {
            self.canClose = canClose
            self.canEditConfig = canEditConfig
            self.canStart = canStart
            self.config = config
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Permissions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Polls: Hashable, Sendable, JSON.Coded {
        public var canCreate: Bool
        public var canView: Bool
        public var canVote: Bool

        public init(canCreate: Bool, canView: Bool, canVote: Bool) {
            self.canCreate = canCreate
            self.canView = canView
            self.canVote = canVote
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Permissions {
    public enum RecorderType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case recorder
        case livestreamer
        case none
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Permissions {
    public enum StageAccess: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allowed
        case notAllowed
        case canRequest
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Permissions {
    public enum WaitingRoomType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case skip
        case onPrivilegedUserEntry
        case skipOnAccept
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Ui.DesignTokens.BorderRadius {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "sharp": .sharp
            case "rounded": .rounded
            case "extra-rounded": .extraRounded
            case "circular": .circular
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sharp: "sharp"
        case .rounded: "rounded"
        case .extraRounded: "extra-rounded"
        case .circular: "circular"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Ui.DesignTokens.BorderWidth {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "thin": .thin
            case "fat": .fat
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .thin: "thin"
        case .fat: "fat"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Ui.DesignTokens.Colors {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Background: Hashable, Sendable, JSON.Coded {
        @Named("600")
        public var _600: String
        @Named("700")
        public var _700: String
        @Named("800")
        public var _800: String
        @Named("900")
        public var _900: String
        @Named("1000")
        public var _1000: String

        public init(_600: String, _700: String, _800: String, _900: String, _1000: String) {
            self._600 = _600
            self._700 = _700
            self._800 = _800
            self._900 = _900
            self._1000 = _1000
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Ui.DesignTokens.Colors {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Brand: Hashable, Sendable, JSON.Coded {
        @Named("300")
        public var _300: String
        @Named("400")
        public var _400: String
        @Named("500")
        public var _500: String
        @Named("600")
        public var _600: String
        @Named("700")
        public var _700: String

        public init(_300: String, _400: String, _500: String, _600: String, _700: String) {
            self._300 = _300
            self._400 = _400
            self._500 = _500
            self._600 = _600
            self._700 = _700
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Ui.DesignTokens.Theme {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "darkest": .darkest
            case "dark": .dark
            case "light": .light
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .darkest: "darkest"
        case .dark: "dark"
        case .light: "light"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Ui.DesignTokens {
    public enum BorderRadius: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sharp
        case rounded
        case extraRounded
        case circular
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Ui.DesignTokens {
    public enum BorderWidth: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case thin
        case fat
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Ui.DesignTokens {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Colors: Hashable, Sendable, JSON.Coded {
        public var background: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Ui.DesignTokens.Colors.Background
        public var brand: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Ui.DesignTokens.Colors.Brand
        public var danger: String
        public var success: String
        public var text: String
        public var textOnBrand: String
        public var videoBg: String
        public var warning: String

        public init(
            background: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Ui.DesignTokens.Colors.Background,
            brand: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Ui.DesignTokens.Colors.Brand,
            danger: String,
            success: String,
            text: String,
            textOnBrand: String,
            videoBg: String,
            warning: String
        ) {
            self.background = background
            self.brand = brand
            self.danger = danger
            self.success = success
            self.text = text
            self.textOnBrand = textOnBrand
            self.videoBg = videoBg
            self.warning = warning
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Ui.DesignTokens {
    public enum Theme: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case darkest
        case dark
        case light
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Ui {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DesignTokens: Hashable, Sendable, JSON.Coded {
        public var borderRadius: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Ui.DesignTokens.BorderRadius
        public var borderWidth: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Ui.DesignTokens.BorderWidth
        public var colors: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Ui.DesignTokens.Colors
        public var spacingBase: Double
        public var theme: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Ui.DesignTokens.Theme
        public var fontFamily: String?
        public var googleFont: String?
        public var logo: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            borderRadius: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Ui.DesignTokens.BorderRadius,
            borderWidth: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Ui.DesignTokens.BorderWidth,
            colors: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Ui.DesignTokens.Colors,
            spacingBase: Double,
            theme: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Ui.DesignTokens.Theme,
            fontFamily: String? = nil,
            googleFont: String? = nil,
            logo: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.borderRadius = borderRadius
            self.borderWidth = borderWidth
            self.colors = colors
            self.spacingBase = spacingBase
            self.theme = theme
            self.fontFamily = fontFamily
            self.googleFont = googleFont
            self.logo = logo
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        public var maxScreenshareCount: Int64
        public var maxVideoStreams: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Config.MaxVideoStreams
        public var media: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Config.Media
        public var viewType: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Config.ViewType
        public var livestreamViewerQualities: [Int64]?

        public init(
            maxScreenshareCount: Int64,
            maxVideoStreams: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Config.MaxVideoStreams,
            media: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Config.Media,
            viewType: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Config.ViewType,
            livestreamViewerQualities: [Int64]? = nil
        ) {
            self.maxScreenshareCount = maxScreenshareCount
            self.maxVideoStreams = maxVideoStreams
            self.media = media
            self.viewType = viewType
            self.livestreamViewerQualities = livestreamViewerQualities
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Permissions: Hashable, Sendable, JSON.Coded {
        public var acceptWaitingRequests: Bool
        public var canAcceptProductionRequests: Bool
        public var canChangeParticipantPermissions: Bool
        public var canEditDisplayName: Bool
        public var canLivestream: Bool
        public var canRecord: Bool
        public var canSpotlight: Bool
        public var chat: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Permissions.Chat
        public var connectedMeetings: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Permissions.ConnectedMeetings
        public var disableParticipantAudio: Bool
        public var disableParticipantScreensharing: Bool
        public var disableParticipantVideo: Bool
        public var hiddenParticipant: Bool
        public var kickParticipant: Bool
        public var media: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Permissions.Media
        public var pinParticipant: Bool
        public var plugins: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Permissions.Plugins
        public var polls: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Permissions.Polls
        public var recorderType: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Permissions.RecorderType
        public var showParticipantList: Bool
        public var waitingRoomType: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Permissions.WaitingRoomType
        public var acceptStageRequests: Bool?
        public var canEditMeetingTitle: Bool?
        public var isRecorder: Bool?
        public var stageAccess: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Permissions.StageAccess?
        public var stageEnabled: Bool?
        public var transcriptionEnabled: Bool?

        public init(
            acceptWaitingRequests: Bool,
            canAcceptProductionRequests: Bool,
            canChangeParticipantPermissions: Bool,
            canEditDisplayName: Bool,
            canLivestream: Bool,
            canRecord: Bool,
            canSpotlight: Bool,
            chat: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Permissions.Chat,
            connectedMeetings: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Permissions.ConnectedMeetings,
            disableParticipantAudio: Bool,
            disableParticipantScreensharing: Bool,
            disableParticipantVideo: Bool,
            hiddenParticipant: Bool,
            kickParticipant: Bool,
            media: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Permissions.Media,
            pinParticipant: Bool,
            plugins: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Permissions.Plugins,
            polls: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Permissions.Polls,
            recorderType: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Permissions.RecorderType,
            showParticipantList: Bool,
            waitingRoomType: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Permissions.WaitingRoomType,
            acceptStageRequests: Bool? = nil,
            canEditMeetingTitle: Bool? = nil,
            isRecorder: Bool? = nil,
            stageAccess: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Permissions.StageAccess? = nil,
            stageEnabled: Bool? = nil,
            transcriptionEnabled: Bool? = nil
        ) {
            self.acceptWaitingRequests = acceptWaitingRequests
            self.canAcceptProductionRequests = canAcceptProductionRequests
            self.canChangeParticipantPermissions = canChangeParticipantPermissions
            self.canEditDisplayName = canEditDisplayName
            self.canLivestream = canLivestream
            self.canRecord = canRecord
            self.canSpotlight = canSpotlight
            self.chat = chat
            self.connectedMeetings = connectedMeetings
            self.disableParticipantAudio = disableParticipantAudio
            self.disableParticipantScreensharing = disableParticipantScreensharing
            self.disableParticipantVideo = disableParticipantVideo
            self.hiddenParticipant = hiddenParticipant
            self.kickParticipant = kickParticipant
            self.media = media
            self.pinParticipant = pinParticipant
            self.plugins = plugins
            self.polls = polls
            self.recorderType = recorderType
            self.showParticipantList = showParticipantList
            self.waitingRoomType = waitingRoomType
            self.acceptStageRequests = acceptStageRequests
            self.canEditMeetingTitle = canEditMeetingTitle
            self.isRecorder = isRecorder
            self.stageAccess = stageAccess
            self.stageEnabled = stageEnabled
            self.transcriptionEnabled = transcriptionEnabled
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ui: Hashable, Sendable, JSON.Coded {
        public var designTokens: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Ui.DesignTokens

        public init(designTokens: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Ui.DesignTokens) {
            self.designTokens = designTokens
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var config: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Config
        public var name: String
        public var permissions: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Permissions
        public var ui: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Ui

        @inline(never)
        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            config: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Config,
            name: String,
            permissions: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Permissions,
            ui: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Create.Data.Ui
        ) {
            self.createdAt = createdAt
            self.id = id
            self.updatedAt = updatedAt
            self.config = config
            self.name = name
            self.permissions = permissions
            self.ui = ui
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Config.Media.Screenshare.Quality {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "hd": .hd
            case "vga": .vga
            case "qvga": .qvga
            case "fhd": .fhd
            case "uhd": .uhd
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .hd: "hd"
        case .vga: "vga"
        case .qvga: "qvga"
        case .fhd: "fhd"
        case .uhd: "uhd"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Config.Media.Screenshare {
    public enum Quality: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hd
        case vga
        case qvga
        case fhd
        case uhd
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Config.Media.Video.Quality {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "hd": .hd
            case "vga": .vga
            case "qvga": .qvga
            case "fhd": .fhd
            case "uhd": .uhd
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .hd: "hd"
        case .vga: "vga"
        case .qvga: "qvga"
        case .fhd: "fhd"
        case .uhd: "uhd"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Config.Media.Video {
    public enum Quality: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hd
        case vga
        case qvga
        case fhd
        case uhd
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Config.Media {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Screenshare: Hashable, Sendable, JSON.Coded {
        public var frameRate: Double
        public var quality: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Config.Media.Screenshare.Quality

        public init(frameRate: Double, quality: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Config.Media.Screenshare.Quality) {
            self.frameRate = frameRate
            self.quality = quality
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Config.Media {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Video: Hashable, Sendable, JSON.Coded {
        public var frameRate: Double
        public var quality: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Config.Media.Video.Quality
        public var simulcast: Bool?

        public init(frameRate: Double, quality: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Config.Media.Video.Quality, simulcast: Bool? = nil) {
            self.frameRate = frameRate
            self.quality = quality
            self.simulcast = simulcast
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Config.ViewType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GROUP_CALL": .groupCall
            case "WEBINAR": .webinar
            case "AUDIO_ROOM": .audioRoom
            case "LIVESTREAM": .livestream
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .groupCall: "GROUP_CALL"
        case .webinar: "WEBINAR"
        case .audioRoom: "AUDIO_ROOM"
        case .livestream: "LIVESTREAM"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Config {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MaxVideoStreams: Hashable, Sendable, JSON.Coded {
        public var desktop: Double
        public var mobile: Double

        public init(desktop: Double, mobile: Double) {
            self.desktop = desktop
            self.mobile = mobile
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Config {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Media: Hashable, Sendable, JSON.Coded {
        public var screenshare: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Config.Media.Screenshare
        public var video: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Config.Media.Video
        public var audio: Cloudflare.Audio?

        public init(
            screenshare: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Config.Media.Screenshare,
            video: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Config.Media.Video,
            audio: Cloudflare.Audio? = nil
        ) {
            self.screenshare = screenshare
            self.video = video
            self.audio = audio
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Config {
    public enum ViewType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case groupCall
        case webinar
        case audioRoom
        case livestream
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Permissions.Chat {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Private: Hashable, Sendable, JSON.Coded {
        public var canReceive: Bool
        public var canSend: Bool
        public var files: Bool
        public var text: Bool

        public init(canReceive: Bool, canSend: Bool, files: Bool, text: Bool) {
            self.canReceive = canReceive
            self.canSend = canSend
            self.files = files
            self.text = text
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Permissions.Chat {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Public: Hashable, Sendable, JSON.Coded {
        public var canSend: Bool
        public var files: Bool
        public var text: Bool

        public init(canSend: Bool, files: Bool, text: Bool) {
            self.canSend = canSend
            self.files = files
            self.text = text
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Permissions.Plugins.Config.AccessControl {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FULL_ACCESS": .fullAccess
            case "VIEW_ONLY": .viewOnly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fullAccess: "FULL_ACCESS"
        case .viewOnly: "VIEW_ONLY"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Permissions.Plugins.Config {
    public enum AccessControl: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fullAccess
        case viewOnly
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Permissions.Plugins {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        public var accessControl: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Permissions.Plugins.Config.AccessControl?
        public var handlesViewOnly: Bool?
        @Rest
        public var additional: [String: JSON]

        public init(
            accessControl: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Permissions.Plugins.Config.AccessControl? = nil,
            handlesViewOnly: Bool? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.accessControl = accessControl
            self.handlesViewOnly = handlesViewOnly
            self.additional = additional
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Permissions.RecorderType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RECORDER": .recorder
            case "LIVESTREAMER": .livestreamer
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .recorder: "RECORDER"
        case .livestreamer: "LIVESTREAMER"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Permissions.StageAccess {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALLOWED": .allowed
            case "NOT_ALLOWED": .notAllowed
            case "CAN_REQUEST": .canRequest
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allowed: "ALLOWED"
        case .notAllowed: "NOT_ALLOWED"
        case .canRequest: "CAN_REQUEST"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Permissions.WaitingRoomType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SKIP": .skip
            case "ON_PRIVILEGED_USER_ENTRY": .onPrivilegedUserEntry
            case "SKIP_ON_ACCEPT": .skipOnAccept
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .skip: "SKIP"
        case .onPrivilegedUserEntry: "ON_PRIVILEGED_USER_ENTRY"
        case .skipOnAccept: "SKIP_ON_ACCEPT"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Permissions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Chat: Hashable, Sendable, JSON.Coded {
        public var `private`: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Permissions.Chat.Private
        public var `public`: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Permissions.Chat.Public

        public init(
            private: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Permissions.Chat.Private,
            public: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Permissions.Chat.Public
        ) {
            self.`private` = `private`
            self.`public` = `public`
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Permissions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectedMeetings: Hashable, Sendable, JSON.Coded {
        public var canAlterConnectedMeetings: Bool
        public var canSwitchConnectedMeetings: Bool
        public var canSwitchToParentMeeting: Bool

        public init(canAlterConnectedMeetings: Bool, canSwitchConnectedMeetings: Bool, canSwitchToParentMeeting: Bool) {
            self.canAlterConnectedMeetings = canAlterConnectedMeetings
            self.canSwitchConnectedMeetings = canSwitchConnectedMeetings
            self.canSwitchToParentMeeting = canSwitchToParentMeeting
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Permissions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Media: Hashable, Sendable, JSON.Coded {
        public var audio: Cloudflare.Audio2
        public var screenshare: Cloudflare.Audio2
        public var video: Cloudflare.Audio2

        public init(audio: Cloudflare.Audio2, screenshare: Cloudflare.Audio2, video: Cloudflare.Audio2) {
            self.audio = audio
            self.screenshare = screenshare
            self.video = video
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Permissions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Plugins: Hashable, Sendable, JSON.Coded {
        public var canClose: Bool
        public var canEditConfig: Bool
        public var canStart: Bool
        public var config: [String: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Permissions.Plugins.Config]

        public init(canClose: Bool, canEditConfig: Bool, canStart: Bool, config: [String: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Permissions.Plugins.Config]) {
            self.canClose = canClose
            self.canEditConfig = canEditConfig
            self.canStart = canStart
            self.config = config
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Permissions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Polls: Hashable, Sendable, JSON.Coded {
        public var canCreate: Bool
        public var canView: Bool
        public var canVote: Bool

        public init(canCreate: Bool, canView: Bool, canVote: Bool) {
            self.canCreate = canCreate
            self.canView = canView
            self.canVote = canVote
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Permissions {
    public enum RecorderType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case recorder
        case livestreamer
        case none
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Permissions {
    public enum StageAccess: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allowed
        case notAllowed
        case canRequest
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Permissions {
    public enum WaitingRoomType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case skip
        case onPrivilegedUserEntry
        case skipOnAccept
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Ui.DesignTokens.BorderRadius {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "sharp": .sharp
            case "rounded": .rounded
            case "extra-rounded": .extraRounded
            case "circular": .circular
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sharp: "sharp"
        case .rounded: "rounded"
        case .extraRounded: "extra-rounded"
        case .circular: "circular"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Ui.DesignTokens.BorderWidth {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "thin": .thin
            case "fat": .fat
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .thin: "thin"
        case .fat: "fat"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Ui.DesignTokens.Colors {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Background: Hashable, Sendable, JSON.Coded {
        @Named("600")
        public var _600: String
        @Named("700")
        public var _700: String
        @Named("800")
        public var _800: String
        @Named("900")
        public var _900: String
        @Named("1000")
        public var _1000: String

        public init(_600: String, _700: String, _800: String, _900: String, _1000: String) {
            self._600 = _600
            self._700 = _700
            self._800 = _800
            self._900 = _900
            self._1000 = _1000
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Ui.DesignTokens.Colors {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Brand: Hashable, Sendable, JSON.Coded {
        @Named("300")
        public var _300: String
        @Named("400")
        public var _400: String
        @Named("500")
        public var _500: String
        @Named("600")
        public var _600: String
        @Named("700")
        public var _700: String

        public init(_300: String, _400: String, _500: String, _600: String, _700: String) {
            self._300 = _300
            self._400 = _400
            self._500 = _500
            self._600 = _600
            self._700 = _700
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Ui.DesignTokens.Theme {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "darkest": .darkest
            case "dark": .dark
            case "light": .light
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .darkest: "darkest"
        case .dark: "dark"
        case .light: "light"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Ui.DesignTokens {
    public enum BorderRadius: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sharp
        case rounded
        case extraRounded
        case circular
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Ui.DesignTokens {
    public enum BorderWidth: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case thin
        case fat
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Ui.DesignTokens {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Colors: Hashable, Sendable, JSON.Coded {
        public var background: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Ui.DesignTokens.Colors.Background
        public var brand: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Ui.DesignTokens.Colors.Brand
        public var danger: String
        public var success: String
        public var text: String
        public var textOnBrand: String
        public var videoBg: String
        public var warning: String

        public init(
            background: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Ui.DesignTokens.Colors.Background,
            brand: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Ui.DesignTokens.Colors.Brand,
            danger: String,
            success: String,
            text: String,
            textOnBrand: String,
            videoBg: String,
            warning: String
        ) {
            self.background = background
            self.brand = brand
            self.danger = danger
            self.success = success
            self.text = text
            self.textOnBrand = textOnBrand
            self.videoBg = videoBg
            self.warning = warning
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Ui.DesignTokens {
    public enum Theme: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case darkest
        case dark
        case light
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Ui {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DesignTokens: Hashable, Sendable, JSON.Coded {
        public var borderRadius: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Ui.DesignTokens.BorderRadius
        public var borderWidth: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Ui.DesignTokens.BorderWidth
        public var colors: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Ui.DesignTokens.Colors
        public var spacingBase: Double
        public var theme: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Ui.DesignTokens.Theme
        public var fontFamily: String?
        public var googleFont: String?
        public var logo: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            borderRadius: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Ui.DesignTokens.BorderRadius,
            borderWidth: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Ui.DesignTokens.BorderWidth,
            colors: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Ui.DesignTokens.Colors,
            spacingBase: Double,
            theme: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Ui.DesignTokens.Theme,
            fontFamily: String? = nil,
            googleFont: String? = nil,
            logo: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.borderRadius = borderRadius
            self.borderWidth = borderWidth
            self.colors = colors
            self.spacingBase = spacingBase
            self.theme = theme
            self.fontFamily = fontFamily
            self.googleFont = googleFont
            self.logo = logo
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        public var maxScreenshareCount: Int64
        public var maxVideoStreams: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Config.MaxVideoStreams
        public var media: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Config.Media
        public var viewType: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Config.ViewType
        public var livestreamViewerQualities: [Int64]?

        public init(
            maxScreenshareCount: Int64,
            maxVideoStreams: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Config.MaxVideoStreams,
            media: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Config.Media,
            viewType: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Config.ViewType,
            livestreamViewerQualities: [Int64]? = nil
        ) {
            self.maxScreenshareCount = maxScreenshareCount
            self.maxVideoStreams = maxVideoStreams
            self.media = media
            self.viewType = viewType
            self.livestreamViewerQualities = livestreamViewerQualities
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Permissions: Hashable, Sendable, JSON.Coded {
        public var acceptWaitingRequests: Bool
        public var canAcceptProductionRequests: Bool
        public var canChangeParticipantPermissions: Bool
        public var canEditDisplayName: Bool
        public var canLivestream: Bool
        public var canRecord: Bool
        public var canSpotlight: Bool
        public var chat: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Permissions.Chat
        public var connectedMeetings: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Permissions.ConnectedMeetings
        public var disableParticipantAudio: Bool
        public var disableParticipantScreensharing: Bool
        public var disableParticipantVideo: Bool
        public var hiddenParticipant: Bool
        public var kickParticipant: Bool
        public var media: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Permissions.Media
        public var pinParticipant: Bool
        public var plugins: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Permissions.Plugins
        public var polls: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Permissions.Polls
        public var recorderType: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Permissions.RecorderType
        public var showParticipantList: Bool
        public var waitingRoomType: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Permissions.WaitingRoomType
        public var acceptStageRequests: Bool?
        public var canEditMeetingTitle: Bool?
        public var isRecorder: Bool?
        public var stageAccess: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Permissions.StageAccess?
        public var stageEnabled: Bool?
        public var transcriptionEnabled: Bool?

        public init(
            acceptWaitingRequests: Bool,
            canAcceptProductionRequests: Bool,
            canChangeParticipantPermissions: Bool,
            canEditDisplayName: Bool,
            canLivestream: Bool,
            canRecord: Bool,
            canSpotlight: Bool,
            chat: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Permissions.Chat,
            connectedMeetings: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Permissions.ConnectedMeetings,
            disableParticipantAudio: Bool,
            disableParticipantScreensharing: Bool,
            disableParticipantVideo: Bool,
            hiddenParticipant: Bool,
            kickParticipant: Bool,
            media: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Permissions.Media,
            pinParticipant: Bool,
            plugins: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Permissions.Plugins,
            polls: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Permissions.Polls,
            recorderType: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Permissions.RecorderType,
            showParticipantList: Bool,
            waitingRoomType: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Permissions.WaitingRoomType,
            acceptStageRequests: Bool? = nil,
            canEditMeetingTitle: Bool? = nil,
            isRecorder: Bool? = nil,
            stageAccess: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Permissions.StageAccess? = nil,
            stageEnabled: Bool? = nil,
            transcriptionEnabled: Bool? = nil
        ) {
            self.acceptWaitingRequests = acceptWaitingRequests
            self.canAcceptProductionRequests = canAcceptProductionRequests
            self.canChangeParticipantPermissions = canChangeParticipantPermissions
            self.canEditDisplayName = canEditDisplayName
            self.canLivestream = canLivestream
            self.canRecord = canRecord
            self.canSpotlight = canSpotlight
            self.chat = chat
            self.connectedMeetings = connectedMeetings
            self.disableParticipantAudio = disableParticipantAudio
            self.disableParticipantScreensharing = disableParticipantScreensharing
            self.disableParticipantVideo = disableParticipantVideo
            self.hiddenParticipant = hiddenParticipant
            self.kickParticipant = kickParticipant
            self.media = media
            self.pinParticipant = pinParticipant
            self.plugins = plugins
            self.polls = polls
            self.recorderType = recorderType
            self.showParticipantList = showParticipantList
            self.waitingRoomType = waitingRoomType
            self.acceptStageRequests = acceptStageRequests
            self.canEditMeetingTitle = canEditMeetingTitle
            self.isRecorder = isRecorder
            self.stageAccess = stageAccess
            self.stageEnabled = stageEnabled
            self.transcriptionEnabled = transcriptionEnabled
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ui: Hashable, Sendable, JSON.Coded {
        public var designTokens: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Ui.DesignTokens

        public init(designTokens: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Ui.DesignTokens) {
            self.designTokens = designTokens
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var config: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Config
        public var name: String
        public var permissions: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Permissions
        public var ui: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Ui

        @inline(never)
        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            config: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Config,
            name: String,
            permissions: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Permissions,
            ui: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Get.Data.Ui
        ) {
            self.createdAt = createdAt
            self.id = id
            self.updatedAt = updatedAt
            self.config = config
            self.name = name
            self.permissions = permissions
            self.ui = ui
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Config.Media.Screenshare.Quality {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "hd": .hd
            case "vga": .vga
            case "qvga": .qvga
            case "fhd": .fhd
            case "uhd": .uhd
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .hd: "hd"
        case .vga: "vga"
        case .qvga: "qvga"
        case .fhd: "fhd"
        case .uhd: "uhd"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Config.Media.Screenshare {
    public enum Quality: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hd
        case vga
        case qvga
        case fhd
        case uhd
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Config.Media.Video.Quality {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "hd": .hd
            case "vga": .vga
            case "qvga": .qvga
            case "fhd": .fhd
            case "uhd": .uhd
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .hd: "hd"
        case .vga: "vga"
        case .qvga: "qvga"
        case .fhd: "fhd"
        case .uhd: "uhd"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Config.Media.Video {
    public enum Quality: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hd
        case vga
        case qvga
        case fhd
        case uhd
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Config.Media {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Screenshare: Hashable, Sendable, JSON.Coded {
        public var frameRate: Double
        public var quality: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Config.Media.Screenshare.Quality

        public init(frameRate: Double, quality: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Config.Media.Screenshare.Quality) {
            self.frameRate = frameRate
            self.quality = quality
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Config.Media {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Video: Hashable, Sendable, JSON.Coded {
        public var frameRate: Double
        public var quality: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Config.Media.Video.Quality
        public var simulcast: Bool?

        public init(frameRate: Double, quality: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Config.Media.Video.Quality, simulcast: Bool? = nil) {
            self.frameRate = frameRate
            self.quality = quality
            self.simulcast = simulcast
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Config.ViewType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GROUP_CALL": .groupCall
            case "WEBINAR": .webinar
            case "AUDIO_ROOM": .audioRoom
            case "LIVESTREAM": .livestream
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .groupCall: "GROUP_CALL"
        case .webinar: "WEBINAR"
        case .audioRoom: "AUDIO_ROOM"
        case .livestream: "LIVESTREAM"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Config {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MaxVideoStreams: Hashable, Sendable, JSON.Coded {
        public var desktop: Double
        public var mobile: Double

        public init(desktop: Double, mobile: Double) {
            self.desktop = desktop
            self.mobile = mobile
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Config {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Media: Hashable, Sendable, JSON.Coded {
        public var screenshare: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Config.Media.Screenshare
        public var video: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Config.Media.Video
        public var audio: Cloudflare.Audio?

        public init(
            screenshare: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Config.Media.Screenshare,
            video: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Config.Media.Video,
            audio: Cloudflare.Audio? = nil
        ) {
            self.screenshare = screenshare
            self.video = video
            self.audio = audio
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Config {
    public enum ViewType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case groupCall
        case webinar
        case audioRoom
        case livestream
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Permissions.Chat {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Private: Hashable, Sendable, JSON.Coded {
        public var canReceive: Bool
        public var canSend: Bool
        public var files: Bool
        public var text: Bool

        public init(canReceive: Bool, canSend: Bool, files: Bool, text: Bool) {
            self.canReceive = canReceive
            self.canSend = canSend
            self.files = files
            self.text = text
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Permissions.Chat {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Public: Hashable, Sendable, JSON.Coded {
        public var canSend: Bool
        public var files: Bool
        public var text: Bool

        public init(canSend: Bool, files: Bool, text: Bool) {
            self.canSend = canSend
            self.files = files
            self.text = text
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Permissions.Plugins.Config.AccessControl {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FULL_ACCESS": .fullAccess
            case "VIEW_ONLY": .viewOnly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fullAccess: "FULL_ACCESS"
        case .viewOnly: "VIEW_ONLY"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Permissions.Plugins.Config {
    public enum AccessControl: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fullAccess
        case viewOnly
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Permissions.Plugins {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        public var accessControl: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Permissions.Plugins.Config.AccessControl?
        public var handlesViewOnly: Bool?
        @Rest
        public var additional: [String: JSON]

        public init(
            accessControl: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Permissions.Plugins.Config.AccessControl? = nil,
            handlesViewOnly: Bool? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.accessControl = accessControl
            self.handlesViewOnly = handlesViewOnly
            self.additional = additional
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Permissions.RecorderType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RECORDER": .recorder
            case "LIVESTREAMER": .livestreamer
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .recorder: "RECORDER"
        case .livestreamer: "LIVESTREAMER"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Permissions.StageAccess {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALLOWED": .allowed
            case "NOT_ALLOWED": .notAllowed
            case "CAN_REQUEST": .canRequest
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allowed: "ALLOWED"
        case .notAllowed: "NOT_ALLOWED"
        case .canRequest: "CAN_REQUEST"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Permissions.WaitingRoomType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SKIP": .skip
            case "ON_PRIVILEGED_USER_ENTRY": .onPrivilegedUserEntry
            case "SKIP_ON_ACCEPT": .skipOnAccept
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .skip: "SKIP"
        case .onPrivilegedUserEntry: "ON_PRIVILEGED_USER_ENTRY"
        case .skipOnAccept: "SKIP_ON_ACCEPT"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Permissions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Chat: Hashable, Sendable, JSON.Coded {
        public var `private`: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Permissions.Chat.Private
        public var `public`: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Permissions.Chat.Public

        public init(
            private: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Permissions.Chat.Private,
            public: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Permissions.Chat.Public
        ) {
            self.`private` = `private`
            self.`public` = `public`
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Permissions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectedMeetings: Hashable, Sendable, JSON.Coded {
        public var canAlterConnectedMeetings: Bool
        public var canSwitchConnectedMeetings: Bool
        public var canSwitchToParentMeeting: Bool

        public init(canAlterConnectedMeetings: Bool, canSwitchConnectedMeetings: Bool, canSwitchToParentMeeting: Bool) {
            self.canAlterConnectedMeetings = canAlterConnectedMeetings
            self.canSwitchConnectedMeetings = canSwitchConnectedMeetings
            self.canSwitchToParentMeeting = canSwitchToParentMeeting
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Permissions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Media: Hashable, Sendable, JSON.Coded {
        public var audio: Cloudflare.Audio2
        public var screenshare: Cloudflare.Audio2
        public var video: Cloudflare.Audio2

        public init(audio: Cloudflare.Audio2, screenshare: Cloudflare.Audio2, video: Cloudflare.Audio2) {
            self.audio = audio
            self.screenshare = screenshare
            self.video = video
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Permissions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Plugins: Hashable, Sendable, JSON.Coded {
        public var canClose: Bool
        public var canEditConfig: Bool
        public var canStart: Bool
        public var config: [String: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Permissions.Plugins.Config]

        public init(canClose: Bool, canEditConfig: Bool, canStart: Bool, config: [String: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Permissions.Plugins.Config]) {
            self.canClose = canClose
            self.canEditConfig = canEditConfig
            self.canStart = canStart
            self.config = config
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Permissions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Polls: Hashable, Sendable, JSON.Coded {
        public var canCreate: Bool
        public var canView: Bool
        public var canVote: Bool

        public init(canCreate: Bool, canView: Bool, canVote: Bool) {
            self.canCreate = canCreate
            self.canView = canView
            self.canVote = canVote
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Permissions {
    public enum RecorderType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case recorder
        case livestreamer
        case none
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Permissions {
    public enum StageAccess: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allowed
        case notAllowed
        case canRequest
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Permissions {
    public enum WaitingRoomType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case skip
        case onPrivilegedUserEntry
        case skipOnAccept
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Ui.DesignTokens.BorderRadius {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "sharp": .sharp
            case "rounded": .rounded
            case "extra-rounded": .extraRounded
            case "circular": .circular
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sharp: "sharp"
        case .rounded: "rounded"
        case .extraRounded: "extra-rounded"
        case .circular: "circular"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Ui.DesignTokens.BorderWidth {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "thin": .thin
            case "fat": .fat
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .thin: "thin"
        case .fat: "fat"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Ui.DesignTokens.Colors {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Background: Hashable, Sendable, JSON.Coded {
        @Named("600")
        public var _600: String
        @Named("700")
        public var _700: String
        @Named("800")
        public var _800: String
        @Named("900")
        public var _900: String
        @Named("1000")
        public var _1000: String

        public init(_600: String, _700: String, _800: String, _900: String, _1000: String) {
            self._600 = _600
            self._700 = _700
            self._800 = _800
            self._900 = _900
            self._1000 = _1000
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Ui.DesignTokens.Colors {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Brand: Hashable, Sendable, JSON.Coded {
        @Named("300")
        public var _300: String
        @Named("400")
        public var _400: String
        @Named("500")
        public var _500: String
        @Named("600")
        public var _600: String
        @Named("700")
        public var _700: String

        public init(_300: String, _400: String, _500: String, _600: String, _700: String) {
            self._300 = _300
            self._400 = _400
            self._500 = _500
            self._600 = _600
            self._700 = _700
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Ui.DesignTokens.Theme {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "darkest": .darkest
            case "dark": .dark
            case "light": .light
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .darkest: "darkest"
        case .dark: "dark"
        case .light: "light"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Ui.DesignTokens {
    public enum BorderRadius: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sharp
        case rounded
        case extraRounded
        case circular
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Ui.DesignTokens {
    public enum BorderWidth: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case thin
        case fat
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Ui.DesignTokens {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Colors: Hashable, Sendable, JSON.Coded {
        public var background: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Ui.DesignTokens.Colors.Background
        public var brand: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Ui.DesignTokens.Colors.Brand
        public var danger: String
        public var success: String
        public var text: String
        public var textOnBrand: String
        public var videoBg: String
        public var warning: String

        public init(
            background: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Ui.DesignTokens.Colors.Background,
            brand: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Ui.DesignTokens.Colors.Brand,
            danger: String,
            success: String,
            text: String,
            textOnBrand: String,
            videoBg: String,
            warning: String
        ) {
            self.background = background
            self.brand = brand
            self.danger = danger
            self.success = success
            self.text = text
            self.textOnBrand = textOnBrand
            self.videoBg = videoBg
            self.warning = warning
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Ui.DesignTokens {
    public enum Theme: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case darkest
        case dark
        case light
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Ui {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DesignTokens: Hashable, Sendable, JSON.Coded {
        public var borderRadius: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Ui.DesignTokens.BorderRadius
        public var borderWidth: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Ui.DesignTokens.BorderWidth
        public var colors: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Ui.DesignTokens.Colors
        public var spacingBase: Double
        public var theme: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Ui.DesignTokens.Theme
        public var fontFamily: String?
        public var googleFont: String?
        public var logo: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            borderRadius: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Ui.DesignTokens.BorderRadius,
            borderWidth: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Ui.DesignTokens.BorderWidth,
            colors: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Ui.DesignTokens.Colors,
            spacingBase: Double,
            theme: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Ui.DesignTokens.Theme,
            fontFamily: String? = nil,
            googleFont: String? = nil,
            logo: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.borderRadius = borderRadius
            self.borderWidth = borderWidth
            self.colors = colors
            self.spacingBase = spacingBase
            self.theme = theme
            self.fontFamily = fontFamily
            self.googleFont = googleFont
            self.logo = logo
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        public var maxScreenshareCount: Int64
        public var maxVideoStreams: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Config.MaxVideoStreams
        public var media: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Config.Media
        public var viewType: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Config.ViewType
        public var livestreamViewerQualities: [Int64]?

        public init(
            maxScreenshareCount: Int64,
            maxVideoStreams: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Config.MaxVideoStreams,
            media: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Config.Media,
            viewType: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Config.ViewType,
            livestreamViewerQualities: [Int64]? = nil
        ) {
            self.maxScreenshareCount = maxScreenshareCount
            self.maxVideoStreams = maxVideoStreams
            self.media = media
            self.viewType = viewType
            self.livestreamViewerQualities = livestreamViewerQualities
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Permissions: Hashable, Sendable, JSON.Coded {
        public var acceptWaitingRequests: Bool
        public var canAcceptProductionRequests: Bool
        public var canChangeParticipantPermissions: Bool
        public var canEditDisplayName: Bool
        public var canLivestream: Bool
        public var canRecord: Bool
        public var canSpotlight: Bool
        public var chat: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Permissions.Chat
        public var connectedMeetings: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Permissions.ConnectedMeetings
        public var disableParticipantAudio: Bool
        public var disableParticipantScreensharing: Bool
        public var disableParticipantVideo: Bool
        public var hiddenParticipant: Bool
        public var kickParticipant: Bool
        public var media: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Permissions.Media
        public var pinParticipant: Bool
        public var plugins: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Permissions.Plugins
        public var polls: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Permissions.Polls
        public var recorderType: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Permissions.RecorderType
        public var showParticipantList: Bool
        public var waitingRoomType: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Permissions.WaitingRoomType
        public var acceptStageRequests: Bool?
        public var canEditMeetingTitle: Bool?
        public var isRecorder: Bool?
        public var stageAccess: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Permissions.StageAccess?
        public var stageEnabled: Bool?
        public var transcriptionEnabled: Bool?

        public init(
            acceptWaitingRequests: Bool,
            canAcceptProductionRequests: Bool,
            canChangeParticipantPermissions: Bool,
            canEditDisplayName: Bool,
            canLivestream: Bool,
            canRecord: Bool,
            canSpotlight: Bool,
            chat: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Permissions.Chat,
            connectedMeetings: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Permissions.ConnectedMeetings,
            disableParticipantAudio: Bool,
            disableParticipantScreensharing: Bool,
            disableParticipantVideo: Bool,
            hiddenParticipant: Bool,
            kickParticipant: Bool,
            media: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Permissions.Media,
            pinParticipant: Bool,
            plugins: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Permissions.Plugins,
            polls: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Permissions.Polls,
            recorderType: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Permissions.RecorderType,
            showParticipantList: Bool,
            waitingRoomType: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Permissions.WaitingRoomType,
            acceptStageRequests: Bool? = nil,
            canEditMeetingTitle: Bool? = nil,
            isRecorder: Bool? = nil,
            stageAccess: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Permissions.StageAccess? = nil,
            stageEnabled: Bool? = nil,
            transcriptionEnabled: Bool? = nil
        ) {
            self.acceptWaitingRequests = acceptWaitingRequests
            self.canAcceptProductionRequests = canAcceptProductionRequests
            self.canChangeParticipantPermissions = canChangeParticipantPermissions
            self.canEditDisplayName = canEditDisplayName
            self.canLivestream = canLivestream
            self.canRecord = canRecord
            self.canSpotlight = canSpotlight
            self.chat = chat
            self.connectedMeetings = connectedMeetings
            self.disableParticipantAudio = disableParticipantAudio
            self.disableParticipantScreensharing = disableParticipantScreensharing
            self.disableParticipantVideo = disableParticipantVideo
            self.hiddenParticipant = hiddenParticipant
            self.kickParticipant = kickParticipant
            self.media = media
            self.pinParticipant = pinParticipant
            self.plugins = plugins
            self.polls = polls
            self.recorderType = recorderType
            self.showParticipantList = showParticipantList
            self.waitingRoomType = waitingRoomType
            self.acceptStageRequests = acceptStageRequests
            self.canEditMeetingTitle = canEditMeetingTitle
            self.isRecorder = isRecorder
            self.stageAccess = stageAccess
            self.stageEnabled = stageEnabled
            self.transcriptionEnabled = transcriptionEnabled
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ui: Hashable, Sendable, JSON.Coded {
        public var designTokens: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Ui.DesignTokens

        public init(designTokens: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Replace.Ui.DesignTokens) {
            self.designTokens = designTokens
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Config.Media.Screenshare.Quality {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "hd": .hd
            case "vga": .vga
            case "qvga": .qvga
            case "fhd": .fhd
            case "uhd": .uhd
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .hd: "hd"
        case .vga: "vga"
        case .qvga: "qvga"
        case .fhd: "fhd"
        case .uhd: "uhd"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Config.Media.Screenshare {
    public enum Quality: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hd
        case vga
        case qvga
        case fhd
        case uhd
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Config.Media.Video.Quality {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "hd": .hd
            case "vga": .vga
            case "qvga": .qvga
            case "fhd": .fhd
            case "uhd": .uhd
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .hd: "hd"
        case .vga: "vga"
        case .qvga: "qvga"
        case .fhd: "fhd"
        case .uhd: "uhd"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Config.Media.Video {
    public enum Quality: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hd
        case vga
        case qvga
        case fhd
        case uhd
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Config.Media {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Screenshare: Hashable, Sendable, JSON.Coded {
        public var frameRate: Double
        public var quality: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Config.Media.Screenshare.Quality

        public init(frameRate: Double, quality: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Config.Media.Screenshare.Quality) {
            self.frameRate = frameRate
            self.quality = quality
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Config.Media {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Video: Hashable, Sendable, JSON.Coded {
        public var frameRate: Double
        public var quality: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Config.Media.Video.Quality
        public var simulcast: Bool?

        public init(frameRate: Double, quality: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Config.Media.Video.Quality, simulcast: Bool? = nil) {
            self.frameRate = frameRate
            self.quality = quality
            self.simulcast = simulcast
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Config.ViewType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GROUP_CALL": .groupCall
            case "WEBINAR": .webinar
            case "AUDIO_ROOM": .audioRoom
            case "LIVESTREAM": .livestream
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .groupCall: "GROUP_CALL"
        case .webinar: "WEBINAR"
        case .audioRoom: "AUDIO_ROOM"
        case .livestream: "LIVESTREAM"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Config {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MaxVideoStreams: Hashable, Sendable, JSON.Coded {
        public var desktop: Double
        public var mobile: Double

        public init(desktop: Double, mobile: Double) {
            self.desktop = desktop
            self.mobile = mobile
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Config {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Media: Hashable, Sendable, JSON.Coded {
        public var screenshare: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Config.Media.Screenshare
        public var video: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Config.Media.Video
        public var audio: Cloudflare.Audio?

        public init(
            screenshare: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Config.Media.Screenshare,
            video: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Config.Media.Video,
            audio: Cloudflare.Audio? = nil
        ) {
            self.screenshare = screenshare
            self.video = video
            self.audio = audio
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Config {
    public enum ViewType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case groupCall
        case webinar
        case audioRoom
        case livestream
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Permissions.Chat {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Private: Hashable, Sendable, JSON.Coded {
        public var canReceive: Bool
        public var canSend: Bool
        public var files: Bool
        public var text: Bool

        public init(canReceive: Bool, canSend: Bool, files: Bool, text: Bool) {
            self.canReceive = canReceive
            self.canSend = canSend
            self.files = files
            self.text = text
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Permissions.Chat {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Public: Hashable, Sendable, JSON.Coded {
        public var canSend: Bool
        public var files: Bool
        public var text: Bool

        public init(canSend: Bool, files: Bool, text: Bool) {
            self.canSend = canSend
            self.files = files
            self.text = text
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Permissions.Plugins.Config.AccessControl {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FULL_ACCESS": .fullAccess
            case "VIEW_ONLY": .viewOnly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fullAccess: "FULL_ACCESS"
        case .viewOnly: "VIEW_ONLY"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Permissions.Plugins.Config {
    public enum AccessControl: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fullAccess
        case viewOnly
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Permissions.Plugins {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        public var accessControl: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Permissions.Plugins.Config.AccessControl?
        public var handlesViewOnly: Bool?
        @Rest
        public var additional: [String: JSON]

        public init(
            accessControl: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Permissions.Plugins.Config.AccessControl? = nil,
            handlesViewOnly: Bool? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.accessControl = accessControl
            self.handlesViewOnly = handlesViewOnly
            self.additional = additional
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Permissions.RecorderType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RECORDER": .recorder
            case "LIVESTREAMER": .livestreamer
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .recorder: "RECORDER"
        case .livestreamer: "LIVESTREAMER"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Permissions.StageAccess {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALLOWED": .allowed
            case "NOT_ALLOWED": .notAllowed
            case "CAN_REQUEST": .canRequest
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allowed: "ALLOWED"
        case .notAllowed: "NOT_ALLOWED"
        case .canRequest: "CAN_REQUEST"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Permissions.WaitingRoomType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SKIP": .skip
            case "ON_PRIVILEGED_USER_ENTRY": .onPrivilegedUserEntry
            case "SKIP_ON_ACCEPT": .skipOnAccept
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .skip: "SKIP"
        case .onPrivilegedUserEntry: "ON_PRIVILEGED_USER_ENTRY"
        case .skipOnAccept: "SKIP_ON_ACCEPT"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Permissions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Chat: Hashable, Sendable, JSON.Coded {
        public var `private`: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Permissions.Chat.Private
        public var `public`: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Permissions.Chat.Public

        public init(
            private: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Permissions.Chat.Private,
            public: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Permissions.Chat.Public
        ) {
            self.`private` = `private`
            self.`public` = `public`
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Permissions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectedMeetings: Hashable, Sendable, JSON.Coded {
        public var canAlterConnectedMeetings: Bool
        public var canSwitchConnectedMeetings: Bool
        public var canSwitchToParentMeeting: Bool

        public init(canAlterConnectedMeetings: Bool, canSwitchConnectedMeetings: Bool, canSwitchToParentMeeting: Bool) {
            self.canAlterConnectedMeetings = canAlterConnectedMeetings
            self.canSwitchConnectedMeetings = canSwitchConnectedMeetings
            self.canSwitchToParentMeeting = canSwitchToParentMeeting
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Permissions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Media: Hashable, Sendable, JSON.Coded {
        public var audio: Cloudflare.Audio2
        public var screenshare: Cloudflare.Audio2
        public var video: Cloudflare.Audio2

        public init(audio: Cloudflare.Audio2, screenshare: Cloudflare.Audio2, video: Cloudflare.Audio2) {
            self.audio = audio
            self.screenshare = screenshare
            self.video = video
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Permissions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Plugins: Hashable, Sendable, JSON.Coded {
        public var canClose: Bool
        public var canEditConfig: Bool
        public var canStart: Bool
        public var config: [String: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Permissions.Plugins.Config]

        public init(canClose: Bool, canEditConfig: Bool, canStart: Bool, config: [String: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Permissions.Plugins.Config]) {
            self.canClose = canClose
            self.canEditConfig = canEditConfig
            self.canStart = canStart
            self.config = config
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Permissions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Polls: Hashable, Sendable, JSON.Coded {
        public var canCreate: Bool
        public var canView: Bool
        public var canVote: Bool

        public init(canCreate: Bool, canView: Bool, canVote: Bool) {
            self.canCreate = canCreate
            self.canView = canView
            self.canVote = canVote
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Permissions {
    public enum RecorderType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case recorder
        case livestreamer
        case none
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Permissions {
    public enum StageAccess: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allowed
        case notAllowed
        case canRequest
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Permissions {
    public enum WaitingRoomType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case skip
        case onPrivilegedUserEntry
        case skipOnAccept
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Ui.DesignTokens.BorderRadius {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "sharp": .sharp
            case "rounded": .rounded
            case "extra-rounded": .extraRounded
            case "circular": .circular
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sharp: "sharp"
        case .rounded: "rounded"
        case .extraRounded: "extra-rounded"
        case .circular: "circular"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Ui.DesignTokens.BorderWidth {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "thin": .thin
            case "fat": .fat
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .thin: "thin"
        case .fat: "fat"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Ui.DesignTokens.Colors {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Background: Hashable, Sendable, JSON.Coded {
        @Named("600")
        public var _600: String
        @Named("700")
        public var _700: String
        @Named("800")
        public var _800: String
        @Named("900")
        public var _900: String
        @Named("1000")
        public var _1000: String

        public init(_600: String, _700: String, _800: String, _900: String, _1000: String) {
            self._600 = _600
            self._700 = _700
            self._800 = _800
            self._900 = _900
            self._1000 = _1000
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Ui.DesignTokens.Colors {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Brand: Hashable, Sendable, JSON.Coded {
        @Named("300")
        public var _300: String
        @Named("400")
        public var _400: String
        @Named("500")
        public var _500: String
        @Named("600")
        public var _600: String
        @Named("700")
        public var _700: String

        public init(_300: String, _400: String, _500: String, _600: String, _700: String) {
            self._300 = _300
            self._400 = _400
            self._500 = _500
            self._600 = _600
            self._700 = _700
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Ui.DesignTokens.Theme {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "darkest": .darkest
            case "dark": .dark
            case "light": .light
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .darkest: "darkest"
        case .dark: "dark"
        case .light: "light"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Ui.DesignTokens {
    public enum BorderRadius: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sharp
        case rounded
        case extraRounded
        case circular
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Ui.DesignTokens {
    public enum BorderWidth: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case thin
        case fat
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Ui.DesignTokens {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Colors: Hashable, Sendable, JSON.Coded {
        public var background: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Ui.DesignTokens.Colors.Background
        public var brand: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Ui.DesignTokens.Colors.Brand
        public var danger: String
        public var success: String
        public var text: String
        public var textOnBrand: String
        public var videoBg: String
        public var warning: String

        public init(
            background: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Ui.DesignTokens.Colors.Background,
            brand: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Ui.DesignTokens.Colors.Brand,
            danger: String,
            success: String,
            text: String,
            textOnBrand: String,
            videoBg: String,
            warning: String
        ) {
            self.background = background
            self.brand = brand
            self.danger = danger
            self.success = success
            self.text = text
            self.textOnBrand = textOnBrand
            self.videoBg = videoBg
            self.warning = warning
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Ui.DesignTokens {
    public enum Theme: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case darkest
        case dark
        case light
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Ui {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DesignTokens: Hashable, Sendable, JSON.Coded {
        public var borderRadius: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Ui.DesignTokens.BorderRadius
        public var borderWidth: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Ui.DesignTokens.BorderWidth
        public var colors: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Ui.DesignTokens.Colors
        public var spacingBase: Double
        public var theme: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Ui.DesignTokens.Theme
        public var fontFamily: String?
        public var googleFont: String?
        public var logo: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            borderRadius: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Ui.DesignTokens.BorderRadius,
            borderWidth: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Ui.DesignTokens.BorderWidth,
            colors: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Ui.DesignTokens.Colors,
            spacingBase: Double,
            theme: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Ui.DesignTokens.Theme,
            fontFamily: String? = nil,
            googleFont: String? = nil,
            logo: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.borderRadius = borderRadius
            self.borderWidth = borderWidth
            self.colors = colors
            self.spacingBase = spacingBase
            self.theme = theme
            self.fontFamily = fontFamily
            self.googleFont = googleFont
            self.logo = logo
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        public var maxScreenshareCount: Int64
        public var maxVideoStreams: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Config.MaxVideoStreams
        public var media: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Config.Media
        public var viewType: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Config.ViewType
        public var livestreamViewerQualities: [Int64]?

        public init(
            maxScreenshareCount: Int64,
            maxVideoStreams: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Config.MaxVideoStreams,
            media: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Config.Media,
            viewType: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Config.ViewType,
            livestreamViewerQualities: [Int64]? = nil
        ) {
            self.maxScreenshareCount = maxScreenshareCount
            self.maxVideoStreams = maxVideoStreams
            self.media = media
            self.viewType = viewType
            self.livestreamViewerQualities = livestreamViewerQualities
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Permissions: Hashable, Sendable, JSON.Coded {
        public var acceptWaitingRequests: Bool
        public var canAcceptProductionRequests: Bool
        public var canChangeParticipantPermissions: Bool
        public var canEditDisplayName: Bool
        public var canLivestream: Bool
        public var canRecord: Bool
        public var canSpotlight: Bool
        public var chat: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Permissions.Chat
        public var connectedMeetings: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Permissions.ConnectedMeetings
        public var disableParticipantAudio: Bool
        public var disableParticipantScreensharing: Bool
        public var disableParticipantVideo: Bool
        public var hiddenParticipant: Bool
        public var kickParticipant: Bool
        public var media: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Permissions.Media
        public var pinParticipant: Bool
        public var plugins: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Permissions.Plugins
        public var polls: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Permissions.Polls
        public var recorderType: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Permissions.RecorderType
        public var showParticipantList: Bool
        public var waitingRoomType: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Permissions.WaitingRoomType
        public var acceptStageRequests: Bool?
        public var canEditMeetingTitle: Bool?
        public var isRecorder: Bool?
        public var stageAccess: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Permissions.StageAccess?
        public var stageEnabled: Bool?
        public var transcriptionEnabled: Bool?

        public init(
            acceptWaitingRequests: Bool,
            canAcceptProductionRequests: Bool,
            canChangeParticipantPermissions: Bool,
            canEditDisplayName: Bool,
            canLivestream: Bool,
            canRecord: Bool,
            canSpotlight: Bool,
            chat: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Permissions.Chat,
            connectedMeetings: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Permissions.ConnectedMeetings,
            disableParticipantAudio: Bool,
            disableParticipantScreensharing: Bool,
            disableParticipantVideo: Bool,
            hiddenParticipant: Bool,
            kickParticipant: Bool,
            media: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Permissions.Media,
            pinParticipant: Bool,
            plugins: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Permissions.Plugins,
            polls: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Permissions.Polls,
            recorderType: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Permissions.RecorderType,
            showParticipantList: Bool,
            waitingRoomType: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Permissions.WaitingRoomType,
            acceptStageRequests: Bool? = nil,
            canEditMeetingTitle: Bool? = nil,
            isRecorder: Bool? = nil,
            stageAccess: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Permissions.StageAccess? = nil,
            stageEnabled: Bool? = nil,
            transcriptionEnabled: Bool? = nil
        ) {
            self.acceptWaitingRequests = acceptWaitingRequests
            self.canAcceptProductionRequests = canAcceptProductionRequests
            self.canChangeParticipantPermissions = canChangeParticipantPermissions
            self.canEditDisplayName = canEditDisplayName
            self.canLivestream = canLivestream
            self.canRecord = canRecord
            self.canSpotlight = canSpotlight
            self.chat = chat
            self.connectedMeetings = connectedMeetings
            self.disableParticipantAudio = disableParticipantAudio
            self.disableParticipantScreensharing = disableParticipantScreensharing
            self.disableParticipantVideo = disableParticipantVideo
            self.hiddenParticipant = hiddenParticipant
            self.kickParticipant = kickParticipant
            self.media = media
            self.pinParticipant = pinParticipant
            self.plugins = plugins
            self.polls = polls
            self.recorderType = recorderType
            self.showParticipantList = showParticipantList
            self.waitingRoomType = waitingRoomType
            self.acceptStageRequests = acceptStageRequests
            self.canEditMeetingTitle = canEditMeetingTitle
            self.isRecorder = isRecorder
            self.stageAccess = stageAccess
            self.stageEnabled = stageEnabled
            self.transcriptionEnabled = transcriptionEnabled
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ui: Hashable, Sendable, JSON.Coded {
        public var designTokens: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Ui.DesignTokens

        public init(designTokens: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Ui.DesignTokens) {
            self.designTokens = designTokens
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var config: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Config
        public var name: String
        public var permissions: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Permissions
        public var ui: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Ui

        @inline(never)
        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            config: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Config,
            name: String,
            permissions: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Permissions,
            ui: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Replace.Data.Ui
        ) {
            self.createdAt = createdAt
            self.id = id
            self.updatedAt = updatedAt
            self.config = config
            self.name = name
            self.permissions = permissions
            self.ui = ui
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Config.Media.Screenshare.Quality {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "hd": .hd
            case "vga": .vga
            case "qvga": .qvga
            case "fhd": .fhd
            case "uhd": .uhd
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .hd: "hd"
        case .vga: "vga"
        case .qvga: "qvga"
        case .fhd: "fhd"
        case .uhd: "uhd"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Config.Media.Screenshare {
    public enum Quality: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hd
        case vga
        case qvga
        case fhd
        case uhd
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Config.Media.Video.Quality {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "hd": .hd
            case "vga": .vga
            case "qvga": .qvga
            case "fhd": .fhd
            case "uhd": .uhd
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .hd: "hd"
        case .vga: "vga"
        case .qvga: "qvga"
        case .fhd: "fhd"
        case .uhd: "uhd"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Config.Media.Video {
    public enum Quality: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hd
        case vga
        case qvga
        case fhd
        case uhd
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Config.Media {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Screenshare: Hashable, Sendable, JSON.Coded {
        public var frameRate: Double?
        public var quality: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Config.Media.Screenshare.Quality?

        public init(frameRate: Double? = nil, quality: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Config.Media.Screenshare.Quality? = nil) {
            self.frameRate = frameRate
            self.quality = quality
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Config.Media {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Video: Hashable, Sendable, JSON.Coded {
        public var frameRate: Double?
        public var quality: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Config.Media.Video.Quality?
        public var simulcast: Bool?

        public init(frameRate: Double? = nil, quality: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Config.Media.Video.Quality? = nil, simulcast: Bool? = nil) {
            self.frameRate = frameRate
            self.quality = quality
            self.simulcast = simulcast
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Config.ViewType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GROUP_CALL": .groupCall
            case "WEBINAR": .webinar
            case "AUDIO_ROOM": .audioRoom
            case "LIVESTREAM": .livestream
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .groupCall: "GROUP_CALL"
        case .webinar: "WEBINAR"
        case .audioRoom: "AUDIO_ROOM"
        case .livestream: "LIVESTREAM"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Config {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MaxVideoStreams: Hashable, Sendable, JSON.Coded {
        public var desktop: Double?
        public var mobile: Double?

        public init(desktop: Double? = nil, mobile: Double? = nil) {
            self.desktop = desktop
            self.mobile = mobile
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Config {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Media: Hashable, Sendable, JSON.Coded {
        public var audio: Cloudflare.Audio?
        public var screenshare: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Config.Media.Screenshare?
        public var video: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Config.Media.Video?

        public init(
            audio: Cloudflare.Audio? = nil,
            screenshare: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Config.Media.Screenshare? = nil,
            video: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Config.Media.Video? = nil
        ) {
            self.audio = audio
            self.screenshare = screenshare
            self.video = video
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Config {
    public enum ViewType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case groupCall
        case webinar
        case audioRoom
        case livestream
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Permissions.Chat {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Private: Hashable, Sendable, JSON.Coded {
        public var canReceive: Bool?
        public var canSend: Bool?
        public var files: Bool?
        public var text: Bool?

        public init(canReceive: Bool? = nil, canSend: Bool? = nil, files: Bool? = nil, text: Bool? = nil) {
            self.canReceive = canReceive
            self.canSend = canSend
            self.files = files
            self.text = text
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Permissions.Chat {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Public: Hashable, Sendable, JSON.Coded {
        public var canSend: Bool?
        public var files: Bool?
        public var text: Bool?

        public init(canSend: Bool? = nil, files: Bool? = nil, text: Bool? = nil) {
            self.canSend = canSend
            self.files = files
            self.text = text
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Permissions.Plugins.Config.AccessControl {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FULL_ACCESS": .fullAccess
            case "VIEW_ONLY": .viewOnly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fullAccess: "FULL_ACCESS"
        case .viewOnly: "VIEW_ONLY"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Permissions.Plugins.Config {
    public enum AccessControl: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fullAccess
        case viewOnly
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Permissions.Plugins {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        public var accessControl: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Permissions.Plugins.Config.AccessControl?
        public var handlesViewOnly: Bool?
        @Rest
        public var additional: [String: JSON]

        public init(
            accessControl: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Permissions.Plugins.Config.AccessControl? = nil,
            handlesViewOnly: Bool? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.accessControl = accessControl
            self.handlesViewOnly = handlesViewOnly
            self.additional = additional
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Permissions.RecorderType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RECORDER": .recorder
            case "LIVESTREAMER": .livestreamer
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .recorder: "RECORDER"
        case .livestreamer: "LIVESTREAMER"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Permissions.StageAccess {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALLOWED": .allowed
            case "NOT_ALLOWED": .notAllowed
            case "CAN_REQUEST": .canRequest
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allowed: "ALLOWED"
        case .notAllowed: "NOT_ALLOWED"
        case .canRequest: "CAN_REQUEST"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Permissions.WaitingRoomType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SKIP": .skip
            case "ON_PRIVILEGED_USER_ENTRY": .onPrivilegedUserEntry
            case "SKIP_ON_ACCEPT": .skipOnAccept
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .skip: "SKIP"
        case .onPrivilegedUserEntry: "ON_PRIVILEGED_USER_ENTRY"
        case .skipOnAccept: "SKIP_ON_ACCEPT"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Permissions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Chat: Hashable, Sendable, JSON.Coded {
        public var `private`: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Permissions.Chat.Private?
        public var `public`: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Permissions.Chat.Public?

        public init(
            private: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Permissions.Chat.Private? = nil,
            public: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Permissions.Chat.Public? = nil
        ) {
            self.`private` = `private`
            self.`public` = `public`
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Permissions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectedMeetings: Hashable, Sendable, JSON.Coded {
        public var canAlterConnectedMeetings: Bool?
        public var canSwitchConnectedMeetings: Bool?
        public var canSwitchToParentMeeting: Bool?

        public init(canAlterConnectedMeetings: Bool? = nil, canSwitchConnectedMeetings: Bool? = nil, canSwitchToParentMeeting: Bool? = nil) {
            self.canAlterConnectedMeetings = canAlterConnectedMeetings
            self.canSwitchConnectedMeetings = canSwitchConnectedMeetings
            self.canSwitchToParentMeeting = canSwitchToParentMeeting
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Permissions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Media: Hashable, Sendable, JSON.Coded {
        public var audio: Cloudflare.Audio3?
        public var screenshare: Cloudflare.Audio3?
        public var video: Cloudflare.Audio3?

        public init(audio: Cloudflare.Audio3? = nil, screenshare: Cloudflare.Audio3? = nil, video: Cloudflare.Audio3? = nil) {
            self.audio = audio
            self.screenshare = screenshare
            self.video = video
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Permissions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Plugins: Hashable, Sendable, JSON.Coded {
        public var canClose: Bool?
        public var canEditConfig: Bool?
        public var canStart: Bool?
        public var config: [String: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Permissions.Plugins.Config]?

        public init(
            canClose: Bool? = nil,
            canEditConfig: Bool? = nil,
            canStart: Bool? = nil,
            config: [String: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Permissions.Plugins.Config]? = nil
        ) {
            self.canClose = canClose
            self.canEditConfig = canEditConfig
            self.canStart = canStart
            self.config = config
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Permissions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Polls: Hashable, Sendable, JSON.Coded {
        public var canCreate: Bool?
        public var canView: Bool?
        public var canVote: Bool?

        public init(canCreate: Bool? = nil, canView: Bool? = nil, canVote: Bool? = nil) {
            self.canCreate = canCreate
            self.canView = canView
            self.canVote = canVote
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Permissions {
    public enum RecorderType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case recorder
        case livestreamer
        case none
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Permissions {
    public enum StageAccess: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allowed
        case notAllowed
        case canRequest
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Permissions {
    public enum WaitingRoomType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case skip
        case onPrivilegedUserEntry
        case skipOnAccept
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Ui.DesignTokens.BorderRadius {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "sharp": .sharp
            case "rounded": .rounded
            case "extra-rounded": .extraRounded
            case "circular": .circular
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sharp: "sharp"
        case .rounded: "rounded"
        case .extraRounded: "extra-rounded"
        case .circular: "circular"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Ui.DesignTokens.BorderWidth {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "thin": .thin
            case "fat": .fat
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .thin: "thin"
        case .fat: "fat"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Ui.DesignTokens.Colors {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Background: Hashable, Sendable, JSON.Coded {
        @Named("600")
        public var _600: String?
        @Named("700")
        public var _700: String?
        @Named("800")
        public var _800: String?
        @Named("900")
        public var _900: String?
        @Named("1000")
        public var _1000: String?

        public init(_600: String? = nil, _700: String? = nil, _800: String? = nil, _900: String? = nil, _1000: String? = nil) {
            self._600 = _600
            self._700 = _700
            self._800 = _800
            self._900 = _900
            self._1000 = _1000
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Ui.DesignTokens.Colors {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Brand: Hashable, Sendable, JSON.Coded {
        @Named("300")
        public var _300: String?
        @Named("400")
        public var _400: String?
        @Named("500")
        public var _500: String?
        @Named("600")
        public var _600: String?
        @Named("700")
        public var _700: String?

        public init(_300: String? = nil, _400: String? = nil, _500: String? = nil, _600: String? = nil, _700: String? = nil) {
            self._300 = _300
            self._400 = _400
            self._500 = _500
            self._600 = _600
            self._700 = _700
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Ui.DesignTokens.Theme {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "darkest": .darkest
            case "dark": .dark
            case "light": .light
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .darkest: "darkest"
        case .dark: "dark"
        case .light: "light"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Ui.DesignTokens {
    public enum BorderRadius: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sharp
        case rounded
        case extraRounded
        case circular
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Ui.DesignTokens {
    public enum BorderWidth: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case thin
        case fat
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Ui.DesignTokens {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Colors: Hashable, Sendable, JSON.Coded {
        public var background: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Ui.DesignTokens.Colors.Background?
        public var brand: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Ui.DesignTokens.Colors.Brand?
        public var danger: String?
        public var success: String?
        public var text: String?
        public var textOnBrand: String?
        public var videoBg: String?
        public var warning: String?

        public init(
            background: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Ui.DesignTokens.Colors.Background? = nil,
            brand: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Ui.DesignTokens.Colors.Brand? = nil,
            danger: String? = nil,
            success: String? = nil,
            text: String? = nil,
            textOnBrand: String? = nil,
            videoBg: String? = nil,
            warning: String? = nil
        ) {
            self.background = background
            self.brand = brand
            self.danger = danger
            self.success = success
            self.text = text
            self.textOnBrand = textOnBrand
            self.videoBg = videoBg
            self.warning = warning
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Ui.DesignTokens {
    public enum Theme: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case darkest
        case dark
        case light
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Ui {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DesignTokens: Hashable, Sendable, JSON.Coded {
        public var borderRadius: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Ui.DesignTokens.BorderRadius?
        public var borderWidth: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Ui.DesignTokens.BorderWidth?
        public var colors: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Ui.DesignTokens.Colors?
        public var fontFamily: String?
        public var googleFont: String?
        public var logo: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var spacingBase: Double?
        public var theme: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Ui.DesignTokens.Theme?

        public init(
            borderRadius: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Ui.DesignTokens.BorderRadius? = nil,
            borderWidth: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Ui.DesignTokens.BorderWidth? = nil,
            colors: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Ui.DesignTokens.Colors? = nil,
            fontFamily: String? = nil,
            googleFont: String? = nil,
            logo: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            spacingBase: Double? = nil,
            theme: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Ui.DesignTokens.Theme? = nil
        ) {
            self.borderRadius = borderRadius
            self.borderWidth = borderWidth
            self.colors = colors
            self.fontFamily = fontFamily
            self.googleFont = googleFont
            self.logo = logo
            self.spacingBase = spacingBase
            self.theme = theme
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        public var livestreamViewerQualities: [Int64]?
        public var maxScreenshareCount: Int64?
        public var maxVideoStreams: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Config.MaxVideoStreams?
        public var media: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Config.Media?
        public var viewType: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Config.ViewType?

        public init(
            livestreamViewerQualities: [Int64]? = nil,
            maxScreenshareCount: Int64? = nil,
            maxVideoStreams: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Config.MaxVideoStreams? = nil,
            media: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Config.Media? = nil,
            viewType: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Config.ViewType? = nil
        ) {
            self.livestreamViewerQualities = livestreamViewerQualities
            self.maxScreenshareCount = maxScreenshareCount
            self.maxVideoStreams = maxVideoStreams
            self.media = media
            self.viewType = viewType
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Permissions: Hashable, Sendable, JSON.Coded {
        public var acceptStageRequests: Bool?
        public var acceptWaitingRequests: Bool?
        public var canAcceptProductionRequests: Bool?
        public var canChangeParticipantPermissions: Bool?
        public var canEditDisplayName: Bool?
        public var canEditMeetingTitle: Bool?
        public var canLivestream: Bool?
        public var canRecord: Bool?
        public var canSpotlight: Bool?
        public var chat: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Permissions.Chat?
        public var connectedMeetings: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Permissions.ConnectedMeetings?
        public var disableParticipantAudio: Bool?
        public var disableParticipantScreensharing: Bool?
        public var disableParticipantVideo: Bool?
        public var hiddenParticipant: Bool?
        public var isRecorder: Bool?
        public var kickParticipant: Bool?
        public var media: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Permissions.Media?
        public var pinParticipant: Bool?
        public var plugins: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Permissions.Plugins?
        public var polls: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Permissions.Polls?
        public var recorderType: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Permissions.RecorderType?
        public var showParticipantList: Bool?
        public var stageAccess: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Permissions.StageAccess?
        public var stageEnabled: Bool?
        public var transcriptionEnabled: Bool?
        public var waitingRoomType: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Permissions.WaitingRoomType?

        public init(
            acceptStageRequests: Bool? = nil,
            acceptWaitingRequests: Bool? = nil,
            canAcceptProductionRequests: Bool? = nil,
            canChangeParticipantPermissions: Bool? = nil,
            canEditDisplayName: Bool? = nil,
            canEditMeetingTitle: Bool? = nil,
            canLivestream: Bool? = nil,
            canRecord: Bool? = nil,
            canSpotlight: Bool? = nil,
            chat: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Permissions.Chat? = nil,
            connectedMeetings: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Permissions.ConnectedMeetings? = nil,
            disableParticipantAudio: Bool? = nil,
            disableParticipantScreensharing: Bool? = nil,
            disableParticipantVideo: Bool? = nil,
            hiddenParticipant: Bool? = nil,
            isRecorder: Bool? = nil,
            kickParticipant: Bool? = nil,
            media: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Permissions.Media? = nil,
            pinParticipant: Bool? = nil,
            plugins: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Permissions.Plugins? = nil,
            polls: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Permissions.Polls? = nil,
            recorderType: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Permissions.RecorderType? = nil,
            showParticipantList: Bool? = nil,
            stageAccess: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Permissions.StageAccess? = nil,
            stageEnabled: Bool? = nil,
            transcriptionEnabled: Bool? = nil,
            waitingRoomType: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Permissions.WaitingRoomType? = nil
        ) {
            self.acceptStageRequests = acceptStageRequests
            self.acceptWaitingRequests = acceptWaitingRequests
            self.canAcceptProductionRequests = canAcceptProductionRequests
            self.canChangeParticipantPermissions = canChangeParticipantPermissions
            self.canEditDisplayName = canEditDisplayName
            self.canEditMeetingTitle = canEditMeetingTitle
            self.canLivestream = canLivestream
            self.canRecord = canRecord
            self.canSpotlight = canSpotlight
            self.chat = chat
            self.connectedMeetings = connectedMeetings
            self.disableParticipantAudio = disableParticipantAudio
            self.disableParticipantScreensharing = disableParticipantScreensharing
            self.disableParticipantVideo = disableParticipantVideo
            self.hiddenParticipant = hiddenParticipant
            self.isRecorder = isRecorder
            self.kickParticipant = kickParticipant
            self.media = media
            self.pinParticipant = pinParticipant
            self.plugins = plugins
            self.polls = polls
            self.recorderType = recorderType
            self.showParticipantList = showParticipantList
            self.stageAccess = stageAccess
            self.stageEnabled = stageEnabled
            self.transcriptionEnabled = transcriptionEnabled
            self.waitingRoomType = waitingRoomType
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ui: Hashable, Sendable, JSON.Coded {
        public var designTokens: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Ui.DesignTokens?

        public init(designTokens: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Request.Update.Ui.DesignTokens? = nil) {
            self.designTokens = designTokens
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Config.Media.Screenshare.Quality {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "hd": .hd
            case "vga": .vga
            case "qvga": .qvga
            case "fhd": .fhd
            case "uhd": .uhd
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .hd: "hd"
        case .vga: "vga"
        case .qvga: "qvga"
        case .fhd: "fhd"
        case .uhd: "uhd"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Config.Media.Screenshare {
    public enum Quality: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hd
        case vga
        case qvga
        case fhd
        case uhd
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Config.Media.Video.Quality {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "hd": .hd
            case "vga": .vga
            case "qvga": .qvga
            case "fhd": .fhd
            case "uhd": .uhd
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .hd: "hd"
        case .vga: "vga"
        case .qvga: "qvga"
        case .fhd: "fhd"
        case .uhd: "uhd"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Config.Media.Video {
    public enum Quality: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hd
        case vga
        case qvga
        case fhd
        case uhd
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Config.Media {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Screenshare: Hashable, Sendable, JSON.Coded {
        public var frameRate: Double
        public var quality: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Config.Media.Screenshare.Quality

        public init(frameRate: Double, quality: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Config.Media.Screenshare.Quality) {
            self.frameRate = frameRate
            self.quality = quality
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Config.Media {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Video: Hashable, Sendable, JSON.Coded {
        public var frameRate: Double
        public var quality: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Config.Media.Video.Quality
        public var simulcast: Bool?

        public init(frameRate: Double, quality: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Config.Media.Video.Quality, simulcast: Bool? = nil) {
            self.frameRate = frameRate
            self.quality = quality
            self.simulcast = simulcast
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Config.ViewType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GROUP_CALL": .groupCall
            case "WEBINAR": .webinar
            case "AUDIO_ROOM": .audioRoom
            case "LIVESTREAM": .livestream
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .groupCall: "GROUP_CALL"
        case .webinar: "WEBINAR"
        case .audioRoom: "AUDIO_ROOM"
        case .livestream: "LIVESTREAM"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Config {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MaxVideoStreams: Hashable, Sendable, JSON.Coded {
        public var desktop: Double
        public var mobile: Double

        public init(desktop: Double, mobile: Double) {
            self.desktop = desktop
            self.mobile = mobile
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Config {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Media: Hashable, Sendable, JSON.Coded {
        public var screenshare: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Config.Media.Screenshare
        public var video: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Config.Media.Video
        public var audio: Cloudflare.Audio?

        public init(
            screenshare: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Config.Media.Screenshare,
            video: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Config.Media.Video,
            audio: Cloudflare.Audio? = nil
        ) {
            self.screenshare = screenshare
            self.video = video
            self.audio = audio
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Config {
    public enum ViewType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case groupCall
        case webinar
        case audioRoom
        case livestream
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Permissions.Chat {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Private: Hashable, Sendable, JSON.Coded {
        public var canReceive: Bool
        public var canSend: Bool
        public var files: Bool
        public var text: Bool

        public init(canReceive: Bool, canSend: Bool, files: Bool, text: Bool) {
            self.canReceive = canReceive
            self.canSend = canSend
            self.files = files
            self.text = text
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Permissions.Chat {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Public: Hashable, Sendable, JSON.Coded {
        public var canSend: Bool
        public var files: Bool
        public var text: Bool

        public init(canSend: Bool, files: Bool, text: Bool) {
            self.canSend = canSend
            self.files = files
            self.text = text
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Permissions.Plugins.Config.AccessControl {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FULL_ACCESS": .fullAccess
            case "VIEW_ONLY": .viewOnly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fullAccess: "FULL_ACCESS"
        case .viewOnly: "VIEW_ONLY"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Permissions.Plugins.Config {
    public enum AccessControl: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fullAccess
        case viewOnly
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Permissions.Plugins {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        public var accessControl: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Permissions.Plugins.Config.AccessControl?
        public var handlesViewOnly: Bool?
        @Rest
        public var additional: [String: JSON]

        public init(
            accessControl: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Permissions.Plugins.Config.AccessControl? = nil,
            handlesViewOnly: Bool? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.accessControl = accessControl
            self.handlesViewOnly = handlesViewOnly
            self.additional = additional
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Permissions.RecorderType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RECORDER": .recorder
            case "LIVESTREAMER": .livestreamer
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .recorder: "RECORDER"
        case .livestreamer: "LIVESTREAMER"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Permissions.StageAccess {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALLOWED": .allowed
            case "NOT_ALLOWED": .notAllowed
            case "CAN_REQUEST": .canRequest
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allowed: "ALLOWED"
        case .notAllowed: "NOT_ALLOWED"
        case .canRequest: "CAN_REQUEST"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Permissions.WaitingRoomType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SKIP": .skip
            case "ON_PRIVILEGED_USER_ENTRY": .onPrivilegedUserEntry
            case "SKIP_ON_ACCEPT": .skipOnAccept
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .skip: "SKIP"
        case .onPrivilegedUserEntry: "ON_PRIVILEGED_USER_ENTRY"
        case .skipOnAccept: "SKIP_ON_ACCEPT"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Permissions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Chat: Hashable, Sendable, JSON.Coded {
        public var `private`: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Permissions.Chat.Private
        public var `public`: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Permissions.Chat.Public

        public init(
            private: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Permissions.Chat.Private,
            public: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Permissions.Chat.Public
        ) {
            self.`private` = `private`
            self.`public` = `public`
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Permissions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectedMeetings: Hashable, Sendable, JSON.Coded {
        public var canAlterConnectedMeetings: Bool
        public var canSwitchConnectedMeetings: Bool
        public var canSwitchToParentMeeting: Bool

        public init(canAlterConnectedMeetings: Bool, canSwitchConnectedMeetings: Bool, canSwitchToParentMeeting: Bool) {
            self.canAlterConnectedMeetings = canAlterConnectedMeetings
            self.canSwitchConnectedMeetings = canSwitchConnectedMeetings
            self.canSwitchToParentMeeting = canSwitchToParentMeeting
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Permissions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Media: Hashable, Sendable, JSON.Coded {
        public var audio: Cloudflare.Audio2
        public var screenshare: Cloudflare.Audio2
        public var video: Cloudflare.Audio2

        public init(audio: Cloudflare.Audio2, screenshare: Cloudflare.Audio2, video: Cloudflare.Audio2) {
            self.audio = audio
            self.screenshare = screenshare
            self.video = video
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Permissions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Plugins: Hashable, Sendable, JSON.Coded {
        public var canClose: Bool
        public var canEditConfig: Bool
        public var canStart: Bool
        public var config: [String: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Permissions.Plugins.Config]

        public init(canClose: Bool, canEditConfig: Bool, canStart: Bool, config: [String: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Permissions.Plugins.Config]) {
            self.canClose = canClose
            self.canEditConfig = canEditConfig
            self.canStart = canStart
            self.config = config
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Permissions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Polls: Hashable, Sendable, JSON.Coded {
        public var canCreate: Bool
        public var canView: Bool
        public var canVote: Bool

        public init(canCreate: Bool, canView: Bool, canVote: Bool) {
            self.canCreate = canCreate
            self.canView = canView
            self.canVote = canVote
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Permissions {
    public enum RecorderType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case recorder
        case livestreamer
        case none
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Permissions {
    public enum StageAccess: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allowed
        case notAllowed
        case canRequest
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Permissions {
    public enum WaitingRoomType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case skip
        case onPrivilegedUserEntry
        case skipOnAccept
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Ui.DesignTokens.BorderRadius {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "sharp": .sharp
            case "rounded": .rounded
            case "extra-rounded": .extraRounded
            case "circular": .circular
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sharp: "sharp"
        case .rounded: "rounded"
        case .extraRounded: "extra-rounded"
        case .circular: "circular"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Ui.DesignTokens.BorderWidth {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "thin": .thin
            case "fat": .fat
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .thin: "thin"
        case .fat: "fat"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Ui.DesignTokens.Colors {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Background: Hashable, Sendable, JSON.Coded {
        @Named("600")
        public var _600: String
        @Named("700")
        public var _700: String
        @Named("800")
        public var _800: String
        @Named("900")
        public var _900: String
        @Named("1000")
        public var _1000: String

        public init(_600: String, _700: String, _800: String, _900: String, _1000: String) {
            self._600 = _600
            self._700 = _700
            self._800 = _800
            self._900 = _900
            self._1000 = _1000
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Ui.DesignTokens.Colors {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Brand: Hashable, Sendable, JSON.Coded {
        @Named("300")
        public var _300: String
        @Named("400")
        public var _400: String
        @Named("500")
        public var _500: String
        @Named("600")
        public var _600: String
        @Named("700")
        public var _700: String

        public init(_300: String, _400: String, _500: String, _600: String, _700: String) {
            self._300 = _300
            self._400 = _400
            self._500 = _500
            self._600 = _600
            self._700 = _700
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Ui.DesignTokens.Theme {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "darkest": .darkest
            case "dark": .dark
            case "light": .light
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .darkest: "darkest"
        case .dark: "dark"
        case .light: "light"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Ui.DesignTokens {
    public enum BorderRadius: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sharp
        case rounded
        case extraRounded
        case circular
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Ui.DesignTokens {
    public enum BorderWidth: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case thin
        case fat
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Ui.DesignTokens {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Colors: Hashable, Sendable, JSON.Coded {
        public var background: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Ui.DesignTokens.Colors.Background
        public var brand: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Ui.DesignTokens.Colors.Brand
        public var danger: String
        public var success: String
        public var text: String
        public var textOnBrand: String
        public var videoBg: String
        public var warning: String

        public init(
            background: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Ui.DesignTokens.Colors.Background,
            brand: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Ui.DesignTokens.Colors.Brand,
            danger: String,
            success: String,
            text: String,
            textOnBrand: String,
            videoBg: String,
            warning: String
        ) {
            self.background = background
            self.brand = brand
            self.danger = danger
            self.success = success
            self.text = text
            self.textOnBrand = textOnBrand
            self.videoBg = videoBg
            self.warning = warning
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Ui.DesignTokens {
    public enum Theme: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case darkest
        case dark
        case light
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Ui {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DesignTokens: Hashable, Sendable, JSON.Coded {
        public var borderRadius: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Ui.DesignTokens.BorderRadius
        public var borderWidth: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Ui.DesignTokens.BorderWidth
        public var colors: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Ui.DesignTokens.Colors
        public var spacingBase: Double
        public var theme: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Ui.DesignTokens.Theme
        public var fontFamily: String?
        public var googleFont: String?
        public var logo: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            borderRadius: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Ui.DesignTokens.BorderRadius,
            borderWidth: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Ui.DesignTokens.BorderWidth,
            colors: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Ui.DesignTokens.Colors,
            spacingBase: Double,
            theme: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Ui.DesignTokens.Theme,
            fontFamily: String? = nil,
            googleFont: String? = nil,
            logo: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.borderRadius = borderRadius
            self.borderWidth = borderWidth
            self.colors = colors
            self.spacingBase = spacingBase
            self.theme = theme
            self.fontFamily = fontFamily
            self.googleFont = googleFont
            self.logo = logo
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        public var maxScreenshareCount: Int64
        public var maxVideoStreams: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Config.MaxVideoStreams
        public var media: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Config.Media
        public var viewType: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Config.ViewType
        public var livestreamViewerQualities: [Int64]?

        public init(
            maxScreenshareCount: Int64,
            maxVideoStreams: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Config.MaxVideoStreams,
            media: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Config.Media,
            viewType: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Config.ViewType,
            livestreamViewerQualities: [Int64]? = nil
        ) {
            self.maxScreenshareCount = maxScreenshareCount
            self.maxVideoStreams = maxVideoStreams
            self.media = media
            self.viewType = viewType
            self.livestreamViewerQualities = livestreamViewerQualities
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Permissions: Hashable, Sendable, JSON.Coded {
        public var acceptWaitingRequests: Bool
        public var canAcceptProductionRequests: Bool
        public var canChangeParticipantPermissions: Bool
        public var canEditDisplayName: Bool
        public var canLivestream: Bool
        public var canRecord: Bool
        public var canSpotlight: Bool
        public var chat: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Permissions.Chat
        public var connectedMeetings: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Permissions.ConnectedMeetings
        public var disableParticipantAudio: Bool
        public var disableParticipantScreensharing: Bool
        public var disableParticipantVideo: Bool
        public var hiddenParticipant: Bool
        public var kickParticipant: Bool
        public var media: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Permissions.Media
        public var pinParticipant: Bool
        public var plugins: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Permissions.Plugins
        public var polls: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Permissions.Polls
        public var recorderType: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Permissions.RecorderType
        public var showParticipantList: Bool
        public var waitingRoomType: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Permissions.WaitingRoomType
        public var acceptStageRequests: Bool?
        public var canEditMeetingTitle: Bool?
        public var isRecorder: Bool?
        public var stageAccess: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Permissions.StageAccess?
        public var stageEnabled: Bool?
        public var transcriptionEnabled: Bool?

        public init(
            acceptWaitingRequests: Bool,
            canAcceptProductionRequests: Bool,
            canChangeParticipantPermissions: Bool,
            canEditDisplayName: Bool,
            canLivestream: Bool,
            canRecord: Bool,
            canSpotlight: Bool,
            chat: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Permissions.Chat,
            connectedMeetings: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Permissions.ConnectedMeetings,
            disableParticipantAudio: Bool,
            disableParticipantScreensharing: Bool,
            disableParticipantVideo: Bool,
            hiddenParticipant: Bool,
            kickParticipant: Bool,
            media: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Permissions.Media,
            pinParticipant: Bool,
            plugins: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Permissions.Plugins,
            polls: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Permissions.Polls,
            recorderType: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Permissions.RecorderType,
            showParticipantList: Bool,
            waitingRoomType: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Permissions.WaitingRoomType,
            acceptStageRequests: Bool? = nil,
            canEditMeetingTitle: Bool? = nil,
            isRecorder: Bool? = nil,
            stageAccess: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Permissions.StageAccess? = nil,
            stageEnabled: Bool? = nil,
            transcriptionEnabled: Bool? = nil
        ) {
            self.acceptWaitingRequests = acceptWaitingRequests
            self.canAcceptProductionRequests = canAcceptProductionRequests
            self.canChangeParticipantPermissions = canChangeParticipantPermissions
            self.canEditDisplayName = canEditDisplayName
            self.canLivestream = canLivestream
            self.canRecord = canRecord
            self.canSpotlight = canSpotlight
            self.chat = chat
            self.connectedMeetings = connectedMeetings
            self.disableParticipantAudio = disableParticipantAudio
            self.disableParticipantScreensharing = disableParticipantScreensharing
            self.disableParticipantVideo = disableParticipantVideo
            self.hiddenParticipant = hiddenParticipant
            self.kickParticipant = kickParticipant
            self.media = media
            self.pinParticipant = pinParticipant
            self.plugins = plugins
            self.polls = polls
            self.recorderType = recorderType
            self.showParticipantList = showParticipantList
            self.waitingRoomType = waitingRoomType
            self.acceptStageRequests = acceptStageRequests
            self.canEditMeetingTitle = canEditMeetingTitle
            self.isRecorder = isRecorder
            self.stageAccess = stageAccess
            self.stageEnabled = stageEnabled
            self.transcriptionEnabled = transcriptionEnabled
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ui: Hashable, Sendable, JSON.Coded {
        public var designTokens: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Ui.DesignTokens

        public init(designTokens: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Ui.DesignTokens) {
            self.designTokens = designTokens
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var config: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Config
        public var name: String
        public var permissions: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Permissions
        public var ui: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Ui

        @inline(never)
        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            config: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Config,
            name: String,
            permissions: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Permissions,
            ui: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Update.Data.Ui
        ) {
            self.createdAt = createdAt
            self.id = id
            self.updatedAt = updatedAt
            self.config = config
            self.name = name
            self.permissions = permissions
            self.ui = ui
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Config.Media.Screenshare.Quality {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "hd": .hd
            case "vga": .vga
            case "qvga": .qvga
            case "fhd": .fhd
            case "uhd": .uhd
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .hd: "hd"
        case .vga: "vga"
        case .qvga: "qvga"
        case .fhd: "fhd"
        case .uhd: "uhd"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Config.Media.Screenshare {
    public enum Quality: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hd
        case vga
        case qvga
        case fhd
        case uhd
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Config.Media.Video.Quality {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "hd": .hd
            case "vga": .vga
            case "qvga": .qvga
            case "fhd": .fhd
            case "uhd": .uhd
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .hd: "hd"
        case .vga: "vga"
        case .qvga: "qvga"
        case .fhd: "fhd"
        case .uhd: "uhd"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Config.Media.Video {
    public enum Quality: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hd
        case vga
        case qvga
        case fhd
        case uhd
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Config.Media {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Screenshare: Hashable, Sendable, JSON.Coded {
        public var frameRate: Double
        public var quality: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Config.Media.Screenshare.Quality

        public init(frameRate: Double, quality: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Config.Media.Screenshare.Quality) {
            self.frameRate = frameRate
            self.quality = quality
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Config.Media {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Video: Hashable, Sendable, JSON.Coded {
        public var frameRate: Double
        public var quality: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Config.Media.Video.Quality
        public var simulcast: Bool?

        public init(frameRate: Double, quality: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Config.Media.Video.Quality, simulcast: Bool? = nil) {
            self.frameRate = frameRate
            self.quality = quality
            self.simulcast = simulcast
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Config.ViewType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GROUP_CALL": .groupCall
            case "WEBINAR": .webinar
            case "AUDIO_ROOM": .audioRoom
            case "LIVESTREAM": .livestream
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .groupCall: "GROUP_CALL"
        case .webinar: "WEBINAR"
        case .audioRoom: "AUDIO_ROOM"
        case .livestream: "LIVESTREAM"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Config {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MaxVideoStreams: Hashable, Sendable, JSON.Coded {
        public var desktop: Double
        public var mobile: Double

        public init(desktop: Double, mobile: Double) {
            self.desktop = desktop
            self.mobile = mobile
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Config {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Media: Hashable, Sendable, JSON.Coded {
        public var screenshare: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Config.Media.Screenshare
        public var video: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Config.Media.Video
        public var audio: Cloudflare.Audio?

        public init(
            screenshare: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Config.Media.Screenshare,
            video: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Config.Media.Video,
            audio: Cloudflare.Audio? = nil
        ) {
            self.screenshare = screenshare
            self.video = video
            self.audio = audio
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Config {
    public enum ViewType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case groupCall
        case webinar
        case audioRoom
        case livestream
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Permissions.Chat {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Private: Hashable, Sendable, JSON.Coded {
        public var canReceive: Bool
        public var canSend: Bool
        public var files: Bool
        public var text: Bool

        public init(canReceive: Bool, canSend: Bool, files: Bool, text: Bool) {
            self.canReceive = canReceive
            self.canSend = canSend
            self.files = files
            self.text = text
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Permissions.Chat {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Public: Hashable, Sendable, JSON.Coded {
        public var canSend: Bool
        public var files: Bool
        public var text: Bool

        public init(canSend: Bool, files: Bool, text: Bool) {
            self.canSend = canSend
            self.files = files
            self.text = text
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Permissions.Plugins.Config.AccessControl {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FULL_ACCESS": .fullAccess
            case "VIEW_ONLY": .viewOnly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fullAccess: "FULL_ACCESS"
        case .viewOnly: "VIEW_ONLY"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Permissions.Plugins.Config {
    public enum AccessControl: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fullAccess
        case viewOnly
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Permissions.Plugins {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        public var accessControl: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Permissions.Plugins.Config.AccessControl?
        public var handlesViewOnly: Bool?
        @Rest
        public var additional: [String: JSON]

        public init(
            accessControl: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Permissions.Plugins.Config.AccessControl? = nil,
            handlesViewOnly: Bool? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.accessControl = accessControl
            self.handlesViewOnly = handlesViewOnly
            self.additional = additional
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Permissions.RecorderType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RECORDER": .recorder
            case "LIVESTREAMER": .livestreamer
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .recorder: "RECORDER"
        case .livestreamer: "LIVESTREAMER"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Permissions.StageAccess {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALLOWED": .allowed
            case "NOT_ALLOWED": .notAllowed
            case "CAN_REQUEST": .canRequest
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allowed: "ALLOWED"
        case .notAllowed: "NOT_ALLOWED"
        case .canRequest: "CAN_REQUEST"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Permissions.WaitingRoomType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SKIP": .skip
            case "ON_PRIVILEGED_USER_ENTRY": .onPrivilegedUserEntry
            case "SKIP_ON_ACCEPT": .skipOnAccept
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .skip: "SKIP"
        case .onPrivilegedUserEntry: "ON_PRIVILEGED_USER_ENTRY"
        case .skipOnAccept: "SKIP_ON_ACCEPT"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Permissions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Chat: Hashable, Sendable, JSON.Coded {
        public var `private`: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Permissions.Chat.Private
        public var `public`: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Permissions.Chat.Public

        public init(
            private: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Permissions.Chat.Private,
            public: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Permissions.Chat.Public
        ) {
            self.`private` = `private`
            self.`public` = `public`
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Permissions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectedMeetings: Hashable, Sendable, JSON.Coded {
        public var canAlterConnectedMeetings: Bool
        public var canSwitchConnectedMeetings: Bool
        public var canSwitchToParentMeeting: Bool

        public init(canAlterConnectedMeetings: Bool, canSwitchConnectedMeetings: Bool, canSwitchToParentMeeting: Bool) {
            self.canAlterConnectedMeetings = canAlterConnectedMeetings
            self.canSwitchConnectedMeetings = canSwitchConnectedMeetings
            self.canSwitchToParentMeeting = canSwitchToParentMeeting
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Permissions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Media: Hashable, Sendable, JSON.Coded {
        public var audio: Cloudflare.Audio2
        public var screenshare: Cloudflare.Audio2
        public var video: Cloudflare.Audio2

        public init(audio: Cloudflare.Audio2, screenshare: Cloudflare.Audio2, video: Cloudflare.Audio2) {
            self.audio = audio
            self.screenshare = screenshare
            self.video = video
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Permissions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Plugins: Hashable, Sendable, JSON.Coded {
        public var canClose: Bool
        public var canEditConfig: Bool
        public var canStart: Bool
        public var config: [String: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Permissions.Plugins.Config]

        public init(canClose: Bool, canEditConfig: Bool, canStart: Bool, config: [String: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Permissions.Plugins.Config]) {
            self.canClose = canClose
            self.canEditConfig = canEditConfig
            self.canStart = canStart
            self.config = config
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Permissions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Polls: Hashable, Sendable, JSON.Coded {
        public var canCreate: Bool
        public var canView: Bool
        public var canVote: Bool

        public init(canCreate: Bool, canView: Bool, canVote: Bool) {
            self.canCreate = canCreate
            self.canView = canView
            self.canVote = canVote
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Permissions {
    public enum RecorderType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case recorder
        case livestreamer
        case none
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Permissions {
    public enum StageAccess: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allowed
        case notAllowed
        case canRequest
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Permissions {
    public enum WaitingRoomType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case skip
        case onPrivilegedUserEntry
        case skipOnAccept
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Ui.DesignTokens.BorderRadius {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "sharp": .sharp
            case "rounded": .rounded
            case "extra-rounded": .extraRounded
            case "circular": .circular
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sharp: "sharp"
        case .rounded: "rounded"
        case .extraRounded: "extra-rounded"
        case .circular: "circular"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Ui.DesignTokens.BorderWidth {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "thin": .thin
            case "fat": .fat
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .thin: "thin"
        case .fat: "fat"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Ui.DesignTokens.Colors {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Background: Hashable, Sendable, JSON.Coded {
        @Named("600")
        public var _600: String
        @Named("700")
        public var _700: String
        @Named("800")
        public var _800: String
        @Named("900")
        public var _900: String
        @Named("1000")
        public var _1000: String

        public init(_600: String, _700: String, _800: String, _900: String, _1000: String) {
            self._600 = _600
            self._700 = _700
            self._800 = _800
            self._900 = _900
            self._1000 = _1000
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Ui.DesignTokens.Colors {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Brand: Hashable, Sendable, JSON.Coded {
        @Named("300")
        public var _300: String
        @Named("400")
        public var _400: String
        @Named("500")
        public var _500: String
        @Named("600")
        public var _600: String
        @Named("700")
        public var _700: String

        public init(_300: String, _400: String, _500: String, _600: String, _700: String) {
            self._300 = _300
            self._400 = _400
            self._500 = _500
            self._600 = _600
            self._700 = _700
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Ui.DesignTokens.Theme {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "darkest": .darkest
            case "dark": .dark
            case "light": .light
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .darkest: "darkest"
        case .dark: "dark"
        case .light: "light"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Ui.DesignTokens {
    public enum BorderRadius: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sharp
        case rounded
        case extraRounded
        case circular
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Ui.DesignTokens {
    public enum BorderWidth: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case thin
        case fat
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Ui.DesignTokens {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Colors: Hashable, Sendable, JSON.Coded {
        public var background: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Ui.DesignTokens.Colors.Background
        public var brand: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Ui.DesignTokens.Colors.Brand
        public var danger: String
        public var success: String
        public var text: String
        public var textOnBrand: String
        public var videoBg: String
        public var warning: String

        public init(
            background: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Ui.DesignTokens.Colors.Background,
            brand: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Ui.DesignTokens.Colors.Brand,
            danger: String,
            success: String,
            text: String,
            textOnBrand: String,
            videoBg: String,
            warning: String
        ) {
            self.background = background
            self.brand = brand
            self.danger = danger
            self.success = success
            self.text = text
            self.textOnBrand = textOnBrand
            self.videoBg = videoBg
            self.warning = warning
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Ui.DesignTokens {
    public enum Theme: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case darkest
        case dark
        case light
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Ui {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DesignTokens: Hashable, Sendable, JSON.Coded {
        public var borderRadius: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Ui.DesignTokens.BorderRadius
        public var borderWidth: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Ui.DesignTokens.BorderWidth
        public var colors: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Ui.DesignTokens.Colors
        public var spacingBase: Double
        public var theme: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Ui.DesignTokens.Theme
        public var fontFamily: String?
        public var googleFont: String?
        public var logo: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            borderRadius: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Ui.DesignTokens.BorderRadius,
            borderWidth: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Ui.DesignTokens.BorderWidth,
            colors: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Ui.DesignTokens.Colors,
            spacingBase: Double,
            theme: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Ui.DesignTokens.Theme,
            fontFamily: String? = nil,
            googleFont: String? = nil,
            logo: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.borderRadius = borderRadius
            self.borderWidth = borderWidth
            self.colors = colors
            self.spacingBase = spacingBase
            self.theme = theme
            self.fontFamily = fontFamily
            self.googleFont = googleFont
            self.logo = logo
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        public var maxScreenshareCount: Int64
        public var maxVideoStreams: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Config.MaxVideoStreams
        public var media: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Config.Media
        public var viewType: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Config.ViewType
        public var livestreamViewerQualities: [Int64]?

        public init(
            maxScreenshareCount: Int64,
            maxVideoStreams: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Config.MaxVideoStreams,
            media: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Config.Media,
            viewType: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Config.ViewType,
            livestreamViewerQualities: [Int64]? = nil
        ) {
            self.maxScreenshareCount = maxScreenshareCount
            self.maxVideoStreams = maxVideoStreams
            self.media = media
            self.viewType = viewType
            self.livestreamViewerQualities = livestreamViewerQualities
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Permissions: Hashable, Sendable, JSON.Coded {
        public var acceptWaitingRequests: Bool
        public var canAcceptProductionRequests: Bool
        public var canChangeParticipantPermissions: Bool
        public var canEditDisplayName: Bool
        public var canLivestream: Bool
        public var canRecord: Bool
        public var canSpotlight: Bool
        public var chat: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Permissions.Chat
        public var connectedMeetings: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Permissions.ConnectedMeetings
        public var disableParticipantAudio: Bool
        public var disableParticipantScreensharing: Bool
        public var disableParticipantVideo: Bool
        public var hiddenParticipant: Bool
        public var kickParticipant: Bool
        public var media: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Permissions.Media
        public var pinParticipant: Bool
        public var plugins: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Permissions.Plugins
        public var polls: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Permissions.Polls
        public var recorderType: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Permissions.RecorderType
        public var showParticipantList: Bool
        public var waitingRoomType: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Permissions.WaitingRoomType
        public var acceptStageRequests: Bool?
        public var canEditMeetingTitle: Bool?
        public var isRecorder: Bool?
        public var stageAccess: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Permissions.StageAccess?
        public var stageEnabled: Bool?
        public var transcriptionEnabled: Bool?

        public init(
            acceptWaitingRequests: Bool,
            canAcceptProductionRequests: Bool,
            canChangeParticipantPermissions: Bool,
            canEditDisplayName: Bool,
            canLivestream: Bool,
            canRecord: Bool,
            canSpotlight: Bool,
            chat: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Permissions.Chat,
            connectedMeetings: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Permissions.ConnectedMeetings,
            disableParticipantAudio: Bool,
            disableParticipantScreensharing: Bool,
            disableParticipantVideo: Bool,
            hiddenParticipant: Bool,
            kickParticipant: Bool,
            media: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Permissions.Media,
            pinParticipant: Bool,
            plugins: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Permissions.Plugins,
            polls: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Permissions.Polls,
            recorderType: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Permissions.RecorderType,
            showParticipantList: Bool,
            waitingRoomType: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Permissions.WaitingRoomType,
            acceptStageRequests: Bool? = nil,
            canEditMeetingTitle: Bool? = nil,
            isRecorder: Bool? = nil,
            stageAccess: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Permissions.StageAccess? = nil,
            stageEnabled: Bool? = nil,
            transcriptionEnabled: Bool? = nil
        ) {
            self.acceptWaitingRequests = acceptWaitingRequests
            self.canAcceptProductionRequests = canAcceptProductionRequests
            self.canChangeParticipantPermissions = canChangeParticipantPermissions
            self.canEditDisplayName = canEditDisplayName
            self.canLivestream = canLivestream
            self.canRecord = canRecord
            self.canSpotlight = canSpotlight
            self.chat = chat
            self.connectedMeetings = connectedMeetings
            self.disableParticipantAudio = disableParticipantAudio
            self.disableParticipantScreensharing = disableParticipantScreensharing
            self.disableParticipantVideo = disableParticipantVideo
            self.hiddenParticipant = hiddenParticipant
            self.kickParticipant = kickParticipant
            self.media = media
            self.pinParticipant = pinParticipant
            self.plugins = plugins
            self.polls = polls
            self.recorderType = recorderType
            self.showParticipantList = showParticipantList
            self.waitingRoomType = waitingRoomType
            self.acceptStageRequests = acceptStageRequests
            self.canEditMeetingTitle = canEditMeetingTitle
            self.isRecorder = isRecorder
            self.stageAccess = stageAccess
            self.stageEnabled = stageEnabled
            self.transcriptionEnabled = transcriptionEnabled
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ui: Hashable, Sendable, JSON.Coded {
        public var designTokens: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Ui.DesignTokens

        public init(designTokens: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Ui.DesignTokens) {
            self.designTokens = designTokens
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var config: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Config
        public var name: String
        public var permissions: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Permissions
        public var ui: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Ui

        @inline(never)
        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            config: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Config,
            name: String,
            permissions: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Permissions,
            ui: CloudflareContracts8.Accounts.Realtime.Kit.Presets.Reply.Delete.Data.Ui
        ) {
            self.createdAt = createdAt
            self.id = id
            self.updatedAt = updatedAt
            self.config = config
            self.name = name
            self.permissions = permissions
            self.ui = ui
        }
    }
}
