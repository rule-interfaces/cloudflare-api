public import Byte
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_13
public import Cloudflare_Types_2
public import Cloudflare_Types_7
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts19.Accounts.Email {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Routing: Routing.Interface, Sendable {
        public protocol Interface {
            var addresses: CloudflareContracts19.Accounts.Email.Routing.Addresses { get }
            var rules: CloudflareContracts19.Accounts.Email.Routing.Rules { get }
        }
    }
}

extension CloudflareContracts19.Accounts.Email.Routing: HTTP.Interface {}

extension CloudflareContracts19.Accounts.Email.Sending {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Limits: Limits.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.EmailSendingLimitsResponseSingle
        }
    }
}

extension CloudflareContracts19.Accounts.Email.Sending.Limits: HTTP.Interface {}

extension CloudflareContracts19.Accounts.Email.Sending.Limits.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "email/sending/limits"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.EmailSendingLimitsResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.EmailSendingLimitsResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.Email.Sending {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Messages: Messages.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, messageId: String) async throws(Cloudflare.Failure) -> [Byte]
        }
    }
}

extension CloudflareContracts19.Accounts.Email.Sending.Messages: HTTP.Interface {}

extension CloudflareContracts19.Accounts.Email.Sending.Messages.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "email/sending/messages"
        \.messageId
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "message/rfc822"))
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.Octets(type: "message", subtype: "rfc822"), or: Cloudflare.Failure.refusal)
    }
}

extension CloudflareContracts19.Accounts.Email.Sending {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Reputation: Reputation.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.EmailSendingReputationResponseSingle
        }
    }
}

extension CloudflareContracts19.Accounts.Email.Sending.Reputation: HTTP.Interface {}

extension CloudflareContracts19.Accounts.Email.Sending.Reputation.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "email/sending/reputation"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.EmailSendingReputationResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.EmailSendingReputationResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.Email.Sending {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Send: Send.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: CloudflareContracts19.Accounts.Email.Sending.Send.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.EmailSendingAccountSendBuilderReply
        }
    }
}

extension CloudflareContracts19.Accounts.Email.Sending.Send: HTTP.Interface {}

extension CloudflareContracts19.Accounts.Email.Sending.Send.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "email/sending/send"
        HTTP.Body.json(CloudflareContracts19.Accounts.Email.Sending.Send.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.EmailSendingAccountSendBuilderReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.EmailSendingAccountSendBuilderReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.Email.Sending.Send {
    public enum Request {}
}

extension CloudflareContracts19.Accounts.Email.Sending.Send.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var from: CloudflareContracts19.Accounts.Email.Sending.Send.Request.Create.From
        public var subject: String
        public var attachments: [CloudflareContracts19.Accounts.Email.Sending.Send.Request.Create.Attachments]?
        public var bcc: CloudflareContracts19.Accounts.Email.Sending.Send.Request.Create.Bcc?
        public var cc: CloudflareContracts19.Accounts.Email.Sending.Send.Request.Create.Cc?
        public var headers: [String: String]?
        public var html: String?
        public var replyTo: CloudflareContracts19.Accounts.Email.Sending.Send.Request.Create.ReplyTo?
        public var text: String?
        public var to: CloudflareContracts19.Accounts.Email.Sending.Send.Request.Create.To?

        public init(
            from: CloudflareContracts19.Accounts.Email.Sending.Send.Request.Create.From,
            subject: String,
            attachments: [CloudflareContracts19.Accounts.Email.Sending.Send.Request.Create.Attachments]? = nil,
            bcc: CloudflareContracts19.Accounts.Email.Sending.Send.Request.Create.Bcc? = nil,
            cc: CloudflareContracts19.Accounts.Email.Sending.Send.Request.Create.Cc? = nil,
            headers: [String: String]? = nil,
            html: String? = nil,
            replyTo: CloudflareContracts19.Accounts.Email.Sending.Send.Request.Create.ReplyTo? = nil,
            text: String? = nil,
            to: CloudflareContracts19.Accounts.Email.Sending.Send.Request.Create.To? = nil
        ) {
            self.from = from
            self.subject = subject
            self.attachments = attachments
            self.bcc = bcc
            self.cc = cc
            self.headers = headers
            self.html = html
            self.replyTo = replyTo
            self.text = text
            self.to = to
        }
    }
}

extension CloudflareContracts19.Accounts.Email.Sending.Send.Request.Create.Attachments {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["disposition"] == .string("inline") { return .emailSendingEmailInlineAttachment(try Cloudflare.EmailSendingEmailInlineAttachment.coder.parse(json: json)) }
                if json.isObject && json["disposition"] == .string("attachment") { return .emailSendingEmailAttachment(try Cloudflare.EmailSendingEmailAttachment.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .emailSendingEmailInlineAttachment(let value): try Cloudflare.EmailSendingEmailInlineAttachment.coder.json(value)
                case .emailSendingEmailAttachment(let value): try Cloudflare.EmailSendingEmailAttachment.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts19.Accounts.Email.Sending.Send.Request.Create.Bcc.List {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["address"]) { return .emailSendingEmailAddressObject(try Cloudflare.EmailSendingEmailAddressObject.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .emailSendingEmailAddressObject(let value): try Cloudflare.EmailSendingEmailAddressObject.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts19.Accounts.Email.Sending.Send.Request.Create.Bcc {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["address"]) { return .emailSendingEmailAddressObject(try Cloudflare.EmailSendingEmailAddressObject.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(CloudflareContracts19.Accounts.Email.Sending.Send.Request.Create.Bcc.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .emailSendingEmailAddressObject(let value): try Cloudflare.EmailSendingEmailAddressObject.coder.json(value)
                case .list(let value): try JSON.Array(CloudflareContracts19.Accounts.Email.Sending.Send.Request.Create.Bcc.List.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts19.Accounts.Email.Sending.Send.Request.Create.Bcc {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case emailSendingEmailAddressObject(Cloudflare.EmailSendingEmailAddressObject)
        case other(JSON)
    }
}

extension CloudflareContracts19.Accounts.Email.Sending.Send.Request.Create.Cc.List {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["address"]) { return .emailSendingEmailAddressObject(try Cloudflare.EmailSendingEmailAddressObject.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .emailSendingEmailAddressObject(let value): try Cloudflare.EmailSendingEmailAddressObject.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts19.Accounts.Email.Sending.Send.Request.Create.Cc {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["address"]) { return .emailSendingEmailAddressObject(try Cloudflare.EmailSendingEmailAddressObject.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(CloudflareContracts19.Accounts.Email.Sending.Send.Request.Create.Cc.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .emailSendingEmailAddressObject(let value): try Cloudflare.EmailSendingEmailAddressObject.coder.json(value)
                case .list(let value): try JSON.Array(CloudflareContracts19.Accounts.Email.Sending.Send.Request.Create.Cc.List.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts19.Accounts.Email.Sending.Send.Request.Create.Cc {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case emailSendingEmailAddressObject(Cloudflare.EmailSendingEmailAddressObject)
        case other(JSON)
    }
}

extension CloudflareContracts19.Accounts.Email.Sending.Send.Request.Create.From {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["address"]) { return .emailSendingEmailAddressObject(try Cloudflare.EmailSendingEmailAddressObject.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .emailSendingEmailAddressObject(let value): try Cloudflare.EmailSendingEmailAddressObject.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts19.Accounts.Email.Sending.Send.Request.Create.ReplyTo {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["address"]) { return .emailSendingEmailAddressObject(try Cloudflare.EmailSendingEmailAddressObject.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .emailSendingEmailAddressObject(let value): try Cloudflare.EmailSendingEmailAddressObject.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts19.Accounts.Email.Sending.Send.Request.Create.To.List {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["address"]) { return .emailSendingEmailAddressObject(try Cloudflare.EmailSendingEmailAddressObject.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .emailSendingEmailAddressObject(let value): try Cloudflare.EmailSendingEmailAddressObject.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts19.Accounts.Email.Sending.Send.Request.Create.To {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["address"]) { return .emailSendingEmailAddressObject(try Cloudflare.EmailSendingEmailAddressObject.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(CloudflareContracts19.Accounts.Email.Sending.Send.Request.Create.To.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .emailSendingEmailAddressObject(let value): try Cloudflare.EmailSendingEmailAddressObject.coder.json(value)
                case .list(let value): try JSON.Array(CloudflareContracts19.Accounts.Email.Sending.Send.Request.Create.To.List.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts19.Accounts.Email.Sending.Send.Request.Create.To {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case emailSendingEmailAddressObject(Cloudflare.EmailSendingEmailAddressObject)
        case other(JSON)
    }
}

extension CloudflareContracts19.Accounts.Email.Sending.Send.Request.Create {
    public enum Attachments: Hashable, Sendable, JSON.Coded {
        indirect case emailSendingEmailInlineAttachment(Cloudflare.EmailSendingEmailInlineAttachment)
        indirect case emailSendingEmailAttachment(Cloudflare.EmailSendingEmailAttachment)
        case other(JSON)
    }
}

extension CloudflareContracts19.Accounts.Email.Sending.Send.Request.Create {
    public enum Bcc: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case emailSendingEmailAddressObject(Cloudflare.EmailSendingEmailAddressObject)
        indirect case list([CloudflareContracts19.Accounts.Email.Sending.Send.Request.Create.Bcc.List])
        case other(JSON)
    }
}

extension CloudflareContracts19.Accounts.Email.Sending.Send.Request.Create {
    public enum Cc: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case emailSendingEmailAddressObject(Cloudflare.EmailSendingEmailAddressObject)
        indirect case list([CloudflareContracts19.Accounts.Email.Sending.Send.Request.Create.Cc.List])
        case other(JSON)
    }
}

extension CloudflareContracts19.Accounts.Email.Sending.Send.Request.Create {
    public enum From: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case emailSendingEmailAddressObject(Cloudflare.EmailSendingEmailAddressObject)
        case other(JSON)
    }
}

extension CloudflareContracts19.Accounts.Email.Sending.Send.Request.Create {
    public enum ReplyTo: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case emailSendingEmailAddressObject(Cloudflare.EmailSendingEmailAddressObject)
        case other(JSON)
    }
}

extension CloudflareContracts19.Accounts.Email.Sending.Send.Request.Create {
    public enum To: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case emailSendingEmailAddressObject(Cloudflare.EmailSendingEmailAddressObject)
        indirect case list([CloudflareContracts19.Accounts.Email.Sending.Send.Request.Create.To.List])
        case other(JSON)
    }
}
