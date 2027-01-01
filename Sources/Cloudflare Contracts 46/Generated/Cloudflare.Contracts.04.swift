public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_4
public import Cloudflare_Types_7
public import Cloudflare_Types_8
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts46.SecurityCenter.Insights {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Scans: Scans.Interface, Sendable {
        public protocol Interface {
            func get(accountOrZone: String, accountOrZoneId: String) async throws(Cloudflare.Failure) -> CloudflareContracts46.SecurityCenter.Insights.Scans.Reply.Get
            func create(
                accountOrZone: String,
                accountOrZoneId: String,
                _ request: Cloudflare.SecurityCenterNewScanRequest
            ) async throws(Cloudflare.Failure) -> CloudflareContracts46.SecurityCenter.Insights.Scans.Reply.Create
        }
    }
}

extension CloudflareContracts46.SecurityCenter.Insights.Scans: HTTP.Interface {}

extension CloudflareContracts46.SecurityCenter.Insights.Scans.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/security-center/insights/scans", "client/v4/zones/{}/security-center/insights/scans")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "security-center/insights/scans"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts46.SecurityCenter.Insights.Scans.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts46.SecurityCenter.Insights.Scans.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts46.SecurityCenter.Insights.Scans.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("client/v4/accounts/{}/security-center/insights/scans", "client/v4/zones/{}/security-center/insights/scans")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "security-center/insights/scans"
        HTTP.Body.json(Cloudflare.SecurityCenterNewScanRequest.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts46.SecurityCenter.Insights.Scans.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts46.SecurityCenter.Insights.Scans.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts46.SecurityCenter.Insights.Scans {
    public enum Reply {}
}

extension CloudflareContracts46.SecurityCenter.Insights.Scans.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts46.SecurityCenter.Insights.Scans.Reply.Get.Success
        public var result: Cloudflare.SecurityCenterScansListResponse?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.SecurityCenterScansListResponse? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts46.SecurityCenter.Insights.Scans.Reply.Get.Success,
            result: Cloudflare.SecurityCenterScansListResponse?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts46.SecurityCenter.Insights.Scans.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts46.SecurityCenter.Insights.Scans.Reply.Create.Success
        public var result: Cloudflare.SecurityCenterNewScanResponse?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.SecurityCenterNewScanResponse? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts46.SecurityCenter.Insights.Scans.Reply.Create.Success,
            result: Cloudflare.SecurityCenterNewScanResponse?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts46.SecurityCenter.Insights.Scans.Reply.Get.Success {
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

extension CloudflareContracts46.SecurityCenter.Insights.Scans.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts46.SecurityCenter.Insights.Scans.Reply.Create.Success {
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

extension CloudflareContracts46.SecurityCenter.Insights.Scans.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
