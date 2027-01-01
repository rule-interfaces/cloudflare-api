public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_9
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts20.Accounts.Gateway {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AppTypes: AppTypes.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewayResponseCollection7
        }
    }
}

extension CloudflareContracts20.Accounts.Gateway.AppTypes: HTTP.Interface {}

extension CloudflareContracts20.Accounts.Gateway.AppTypes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "gateway/app_types"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZeroTrustGatewayResponseCollection7.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZeroTrustGatewayResponseCollection7.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Gateway.Apps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ReviewStatus: ReviewStatus.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewayApplicationsReviewStatusResponse
            func replace(
                accountId: String,
                _ request: CloudflareContracts20.Accounts.Gateway.Apps.ReviewStatus.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewayApplicationsReviewStatusResponse
        }
    }
}

extension CloudflareContracts20.Accounts.Gateway.Apps.ReviewStatus: HTTP.Interface {}

extension CloudflareContracts20.Accounts.Gateway.Apps.ReviewStatus.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "gateway/apps/review_status"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZeroTrustGatewayApplicationsReviewStatusResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZeroTrustGatewayApplicationsReviewStatusResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Gateway.Apps.ReviewStatus.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "gateway/apps/review_status"
        HTTP.Body.json(CloudflareContracts20.Accounts.Gateway.Apps.ReviewStatus.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZeroTrustGatewayApplicationsReviewStatusResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZeroTrustGatewayApplicationsReviewStatusResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Gateway.Apps.ReviewStatus {
    public enum Request {}
}

extension CloudflareContracts20.Accounts.Gateway.Apps.ReviewStatus.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var approvedApps: [Int64]
        public var inReviewApps: [Int64]
        public var unapprovedApps: [Int64]

        public init(approvedApps: [Int64], inReviewApps: [Int64], unapprovedApps: [Int64]) {
            self.approvedApps = approvedApps
            self.inReviewApps = inReviewApps
            self.unapprovedApps = unapprovedApps
        }
    }
}

extension CloudflareContracts20.Accounts.Gateway {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Apps: Apps.Interface, Sendable {
        public protocol Interface {
            var reviewStatus: CloudflareContracts20.Accounts.Gateway.Apps.ReviewStatus { get }
        }
    }
}

extension CloudflareContracts20.Accounts.Gateway.Apps: HTTP.Interface {}

extension CloudflareContracts20.Accounts.Gateway.AuditSshSettings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RotateSeed: RotateSeed.Interface, Sendable {
        public protocol Interface {
            func create(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewaySingleResponse6
        }
    }
}

extension CloudflareContracts20.Accounts.Gateway.AuditSshSettings.RotateSeed: HTTP.Interface {}

extension CloudflareContracts20.Accounts.Gateway.AuditSshSettings.RotateSeed.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "gateway/audit_ssh_settings/rotate_seed"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZeroTrustGatewaySingleResponse6.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZeroTrustGatewaySingleResponse6.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Gateway {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AuditSshSettings: AuditSshSettings.Interface, Sendable {
        public protocol Interface {
            var rotateSeed: CloudflareContracts20.Accounts.Gateway.AuditSshSettings.RotateSeed { get }
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewaySingleResponse6
            func replace(
                accountId: String,
                _ request: CloudflareContracts20.Accounts.Gateway.AuditSshSettings.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewaySingleResponse6
        }
    }
}

extension CloudflareContracts20.Accounts.Gateway.AuditSshSettings: HTTP.Interface {}

extension CloudflareContracts20.Accounts.Gateway.AuditSshSettings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "gateway/audit_ssh_settings"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZeroTrustGatewaySingleResponse6.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZeroTrustGatewaySingleResponse6.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Gateway.AuditSshSettings.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "gateway/audit_ssh_settings"
        HTTP.Body.json(CloudflareContracts20.Accounts.Gateway.AuditSshSettings.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZeroTrustGatewaySingleResponse6.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZeroTrustGatewaySingleResponse6.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Gateway.AuditSshSettings {
    public enum Request {}
}

extension CloudflareContracts20.Accounts.Gateway.AuditSshSettings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var publicKey: String

        public init(publicKey: String) {
            self.publicKey = publicKey
        }
    }
}

extension CloudflareContracts20.Accounts.Gateway {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Categories: Categories.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.ZeroTrustGatewayResponseCollection8
        }
    }
}

extension CloudflareContracts20.Accounts.Gateway.Categories: HTTP.Interface {}

extension CloudflareContracts20.Accounts.Gateway.Categories.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "gateway/categories"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZeroTrustGatewayResponseCollection8.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZeroTrustGatewayResponseCollection8.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}
