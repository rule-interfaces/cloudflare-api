public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_4
public import Coder
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_3986
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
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

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Participants: Participants.Interface, Sendable {
        public protocol Interface {
            var token: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Token { get }
            func list(
                accountId: String,
                appId: String,
                meetingId: String,
                _ query: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Reply.List
            func create(
                accountId: String,
                appId: String,
                meetingId: String,
                _ request: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Reply.Create
            func get(
                accountId: String,
                appId: String,
                meetingId: String,
                participantId: String
            ) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Reply.Get
            func replace(
                accountId: String,
                appId: String,
                meetingId: String,
                participantId: String,
                _ request: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Request.Replace
            ) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Reply.Replace
            func update(
                accountId: String,
                appId: String,
                meetingId: String,
                participantId: String,
                _ request: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Request.Update
            ) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Reply.Update
            func delete(
                accountId: String,
                appId: String,
                meetingId: String,
                participantId: String
            ) async throws(Cloudflare.Failure) -> CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Reply.Delete
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants: HTTP.Interface {}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "realtime/kit"
        \.appId
        "meetings"
        \.meetingId
        "participants"
        HTTP.Query.form(CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "realtime/kit"
        \.appId
        "meetings"
        \.meetingId
        "participants"
        HTTP.Body.json(CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "realtime/kit"
        \.appId
        "meetings"
        \.meetingId
        "participants"
        \.participantId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "realtime/kit"
        \.appId
        "meetings"
        \.meetingId
        "participants"
        \.participantId
        HTTP.Body.json(CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "realtime/kit"
        \.appId
        "meetings"
        \.meetingId
        "participants"
        \.participantId
        HTTP.Body.json(CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Reply.Update.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Reply.Update.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "realtime/kit"
        \.appId
        "meetings"
        \.meetingId
        "participants"
        \.participantId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants {
    public enum Request {}
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var pageNo: Int64?
        public var perPage: Int64?

        public init(pageNo: Int64? = nil, perPage: Int64? = nil) {
            self.pageNo = pageNo
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var customParticipantId: String
        public var presetName: String
        public var name: String?
        public var picture: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var token: Cloudflare.RealtimekitParticipantTokenValidity?

        public init(
            customParticipantId: String,
            presetName: String,
            name: String? = nil,
            picture: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            token: Cloudflare.RealtimekitParticipantTokenValidity? = nil
        ) {
            self.customParticipantId = customParticipantId
            self.presetName = presetName
            self.name = name
            self.picture = picture
            self.token = token
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var customParticipantId: String
        public var presetName: String
        public var name: String?
        public var picture: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(customParticipantId: String, presetName: String, name: String? = nil, picture: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.customParticipantId = customParticipantId
            self.presetName = presetName
            self.name = name
            self.picture = picture
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var picture: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var presetName: String?

        public init(name: String? = nil, picture: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, presetName: String? = nil) {
            self.name = name
            self.picture = picture
            self.presetName = presetName
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants {
    public enum Reply {}
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Cloudflare.RealtimekitParticipant]
        public var paging: Cloudflare.RealtimekitPagingInfo
        public var success: Bool

        public init(data: [Cloudflare.RealtimekitParticipant], paging: Cloudflare.RealtimekitPagingInfo, success: Bool) {
            self.data = data
            self.paging = paging
            self.success = success
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var success: Bool
        public var data: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Reply.Create.Data?

        public init(success: Bool, data: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Reply.Create.Data? = nil) {
            self.success = success
            self.data = data
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var data: Cloudflare.RealtimekitParticipant
        public var success: Bool

        public init(data: Cloudflare.RealtimekitParticipant, success: Bool) {
            self.data = data
            self.success = success
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var success: Bool
        public var data: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Reply.Replace.Data?

        public init(success: Bool, data: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Reply.Replace.Data? = nil) {
            self.success = success
            self.data = data
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var success: Bool
        public var data: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Reply.Update.Data?

        public init(success: Bool, data: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Reply.Update.Data? = nil) {
            self.success = success
            self.data = data
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var success: Bool
        public var data: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Reply.Delete.Data?

        public init(success: Bool, data: CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Reply.Delete.Data? = nil) {
            self.success = success
            self.data = data
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Reply.Create.Data: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "createdAt": createdAt as Any,
                "customParticipantId": customParticipantId as Any,
                "id": id as Any,
                "presetName": presetName as Any,
                "updatedAt": updatedAt as Any,
                "token": "hidden",
                "name": name as Any,
                "picture": picture as Any,
                "expiresOn": expiresOn as Any,
                "notBefore": notBefore as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var customParticipantId: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var presetName: String
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var token: String
        public var name: String?
        public var picture: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var expiresOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var notBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            customParticipantId: String,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            presetName: String,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            token: String,
            name: String? = nil,
            picture: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            expiresOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            notBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createdAt = createdAt
            self.customParticipantId = customParticipantId
            self.id = id
            self.presetName = presetName
            self.updatedAt = updatedAt
            self.token = token
            self.name = name
            self.picture = picture
            self.expiresOn = expiresOn
            self.notBefore = notBefore
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Reply.Replace.Data: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "createdAt": createdAt as Any,
                "customParticipantId": customParticipantId as Any,
                "id": id as Any,
                "presetName": presetName as Any,
                "updatedAt": updatedAt as Any,
                "token": "hidden",
                "name": name as Any,
                "picture": picture as Any,
                "expiresOn": expiresOn as Any,
                "notBefore": notBefore as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Reply.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var customParticipantId: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var presetName: String
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var token: String
        public var name: String?
        public var picture: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var expiresOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var notBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            customParticipantId: String,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            presetName: String,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            token: String,
            name: String? = nil,
            picture: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            expiresOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            notBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createdAt = createdAt
            self.customParticipantId = customParticipantId
            self.id = id
            self.presetName = presetName
            self.updatedAt = updatedAt
            self.token = token
            self.name = name
            self.picture = picture
            self.expiresOn = expiresOn
            self.notBefore = notBefore
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Reply.Update.Data: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "createdAt": createdAt as Any,
                "customParticipantId": customParticipantId as Any,
                "id": id as Any,
                "presetName": presetName as Any,
                "updatedAt": updatedAt as Any,
                "token": "hidden",
                "name": name as Any,
                "picture": picture as Any,
                "expiresOn": expiresOn as Any,
                "notBefore": notBefore as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var customParticipantId: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var presetName: String
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var token: String
        public var name: String?
        public var picture: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var expiresOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var notBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            customParticipantId: String,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            presetName: String,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            token: String,
            name: String? = nil,
            picture: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            expiresOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            notBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createdAt = createdAt
            self.customParticipantId = customParticipantId
            self.id = id
            self.presetName = presetName
            self.updatedAt = updatedAt
            self.token = token
            self.name = name
            self.picture = picture
            self.expiresOn = expiresOn
            self.notBefore = notBefore
        }
    }
}

extension CloudflareContracts8.Accounts.Realtime.Kit.Meetings.Participants.Reply.Delete {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var customParticipantId: String
        public var presetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            customParticipantId: String,
            presetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.createdAt = createdAt
            self.customParticipantId = customParticipantId
            self.presetId = presetId
            self.updatedAt = updatedAt
        }
    }
}
