public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Cloudflare_Types_7
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts19.Accounts.Flagship.Apps.Ofrep {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var evaluate: CloudflareContracts19.Accounts.Flagship.Apps.Ofrep.V1.Evaluate { get }
        }
    }
}

extension CloudflareContracts19.Accounts.Flagship.Apps.Ofrep.V1: HTTP.Interface {}

extension CloudflareContracts19.Accounts.Flagship.Apps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ofrep: Ofrep.Interface, Sendable {
        public protocol Interface {
            var v1: CloudflareContracts19.Accounts.Flagship.Apps.Ofrep.V1 { get }
        }
    }
}

extension CloudflareContracts19.Accounts.Flagship.Apps.Ofrep: HTTP.Interface {}

extension CloudflareContracts19.Accounts.Flagship {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Apps: Apps.Interface, Sendable {
        public protocol Interface {
            var definitions: CloudflareContracts19.Accounts.Flagship.Apps.Definitions { get }
            var evaluate: CloudflareContracts19.Accounts.Flagship.Apps.Evaluate { get }
            var flags: CloudflareContracts19.Accounts.Flagship.Apps.Flags { get }
            var ofrep: CloudflareContracts19.Accounts.Flagship.Apps.Ofrep { get }
            func list(accountId: String) async throws(Cloudflare.Failure) -> CloudflareContracts19.Accounts.Flagship.Apps.Reply.List
            func create(accountId: String, _ request: CloudflareContracts19.Accounts.Flagship.Apps.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.FlagshipCreateAppReply
            func get(accountId: String, appId: String) async throws(Cloudflare.Failure) -> Cloudflare.FlagshipCreateAppReply
            func replace(
                accountId: String,
                appId: String,
                _ request: CloudflareContracts19.Accounts.Flagship.Apps.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.FlagshipCreateAppReply
            func delete(accountId: String, appId: String) async throws(Cloudflare.Failure) -> CloudflareContracts19.Accounts.Flagship.Apps.Reply.Delete
        }
    }
}

extension CloudflareContracts19.Accounts.Flagship.Apps: HTTP.Interface {}

extension CloudflareContracts19.Accounts.Flagship.Apps.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "flagship/apps"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts19.Accounts.Flagship.Apps.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts19.Accounts.Flagship.Apps.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.Flagship.Apps.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "flagship/apps"
        HTTP.Body.json(CloudflareContracts19.Accounts.Flagship.Apps.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.FlagshipCreateAppReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.FlagshipCreateAppReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.Flagship.Apps.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "flagship/apps"
        \.appId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.FlagshipCreateAppReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.FlagshipCreateAppReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.Flagship.Apps.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "flagship/apps"
        \.appId
        HTTP.Body.json(CloudflareContracts19.Accounts.Flagship.Apps.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.FlagshipCreateAppReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.FlagshipCreateAppReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.Flagship.Apps.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "flagship/apps"
        \.appId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts19.Accounts.Flagship.Apps.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts19.Accounts.Flagship.Apps.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts19.Accounts.Flagship.Apps {
    public enum Request {}
}

extension CloudflareContracts19.Accounts.Flagship.Apps.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension CloudflareContracts19.Accounts.Flagship.Apps.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var name: String?

        public init(name: String? = nil) {
            self.name = name
        }
    }
}

extension CloudflareContracts19.Accounts.Flagship.Apps {
    public enum Reply {}
}

extension CloudflareContracts19.Accounts.Flagship.Apps.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors5]
        public var messages: [Cloudflare.Errors5]
        public var result: [Cloudflare.FlagshipApp]
        public var success: Bool

        public init(errors: [Cloudflare.Errors5], messages: [Cloudflare.Errors5], result: [Cloudflare.FlagshipApp], success: Bool) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts19.Accounts.Flagship.Apps.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors5]
        public var messages: [Cloudflare.Errors5]
        public var result: Cloudflare.FlagshipDeleteAppResult
        public var success: Bool

        public init(errors: [Cloudflare.Errors5], messages: [Cloudflare.Errors5], result: Cloudflare.FlagshipDeleteAppResult, success: Bool) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts19.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Flagship: Flagship.Interface, Sendable {
        public protocol Interface {
            var apps: CloudflareContracts19.Accounts.Flagship.Apps { get }
        }
    }
}

extension CloudflareContracts19.Accounts.Flagship: HTTP.Interface {}
