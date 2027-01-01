public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_14
public import Cloudflare_Types_9
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts35.Radar {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ZeroWire: ZeroWire.Interface, Sendable {
        public protocol Interface {
            var briefings: CloudflareContracts35.Radar.ZeroWire.Briefings { get }
        }
    }
}

extension CloudflareContracts35.Radar.ZeroWire: HTTP.Interface {}

extension CloudflareContracts35.Zones.Access.Apps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ca: Ca.Interface, Sendable {
        public protocol Interface {
            func list(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessResponseCollection20
            func get(zoneId: String, appId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse20
            func create(zoneId: String, appId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse20
            func delete(zoneId: String, appId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessIdResponse2
        }
    }
}

extension CloudflareContracts35.Zones.Access.Apps.Ca: HTTP.Interface {}

extension CloudflareContracts35.Zones.Access.Apps.Ca.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "access/apps/ca"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessResponseCollection20.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessResponseCollection20.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Zones.Access.Apps.Ca.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "access/apps"
        \.appId
        "ca"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleResponse20.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleResponse20.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Zones.Access.Apps.Ca.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "access/apps"
        \.appId
        "ca"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleResponse20.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleResponse20.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Zones.Access.Apps.Ca.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "access/apps"
        \.appId
        "ca"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessIdResponse2.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessIdResponse2.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Zones.Access.Apps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Policies: Policies.Interface, Sendable {
        public protocol Interface {
            func list(zoneId: String, appId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessResponseCollection23
            func create(zoneId: String, appId: String, _ request: CloudflareContracts35.Zones.Access.Apps.Policies.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse23
            func get(zoneId: String, appId: String, policyId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse23
            func replace(
                zoneId: String,
                appId: String,
                policyId: String,
                _ request: CloudflareContracts35.Zones.Access.Apps.Policies.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponse23
            func delete(zoneId: String, appId: String, policyId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessIdResponse
        }
    }
}

extension CloudflareContracts35.Zones.Access.Apps.Policies: HTTP.Interface {}

extension CloudflareContracts35.Zones.Access.Apps.Policies.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "access/apps"
        \.appId
        "policies"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessResponseCollection23.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessResponseCollection23.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Zones.Access.Apps.Policies.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "access/apps"
        \.appId
        "policies"
        HTTP.Body.json(CloudflareContracts35.Zones.Access.Apps.Policies.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleResponse23.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleResponse23.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Zones.Access.Apps.Policies.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "access/apps"
        \.appId
        "policies"
        \.policyId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleResponse23.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleResponse23.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Zones.Access.Apps.Policies.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "access/apps"
        \.appId
        "policies"
        \.policyId
        HTTP.Body.json(CloudflareContracts35.Zones.Access.Apps.Policies.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleResponse23.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleResponse23.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Zones.Access.Apps.Policies.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "access/apps"
        \.appId
        "policies"
        \.policyId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessIdResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessIdResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Zones.Access.Apps.Policies {
    public enum Request {}
}

extension CloudflareContracts35.Zones.Access.Apps.Policies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var decision: CloudflareContracts35.Zones.Access.Apps.Policies.Request.Create.Decision
        public var include: [Cloudflare.AccessRule]
        public var name: String
        public var approvalGroups: [Cloudflare.AccessApprovalGroup]?
        public var approvalRequired: Bool?
        public var exclude: [Cloudflare.AccessRule]?
        public var isolationRequired: Bool?
        public var precedence: Int64?
        public var purposeJustificationPrompt: String?
        public var purposeJustificationRequired: Bool?
        public var require: [Cloudflare.AccessRule]?

        public init(
            decision: CloudflareContracts35.Zones.Access.Apps.Policies.Request.Create.Decision,
            include: [Cloudflare.AccessRule],
            name: String,
            approvalGroups: [Cloudflare.AccessApprovalGroup]? = nil,
            approvalRequired: Bool? = nil,
            exclude: [Cloudflare.AccessRule]? = nil,
            isolationRequired: Bool? = nil,
            precedence: Int64? = nil,
            purposeJustificationPrompt: String? = nil,
            purposeJustificationRequired: Bool? = nil,
            require: [Cloudflare.AccessRule]? = nil
        ) {
            self.decision = decision
            self.include = include
            self.name = name
            self.approvalGroups = approvalGroups
            self.approvalRequired = approvalRequired
            self.exclude = exclude
            self.isolationRequired = isolationRequired
            self.precedence = precedence
            self.purposeJustificationPrompt = purposeJustificationPrompt
            self.purposeJustificationRequired = purposeJustificationRequired
            self.require = require
        }
    }
}

extension CloudflareContracts35.Zones.Access.Apps.Policies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var decision: CloudflareContracts35.Zones.Access.Apps.Policies.Request.Replace.Decision
        public var include: [Cloudflare.AccessRule]
        public var name: String
        public var approvalGroups: [Cloudflare.AccessApprovalGroup]?
        public var approvalRequired: Bool?
        public var exclude: [Cloudflare.AccessRule]?
        public var isolationRequired: Bool?
        public var precedence: Int64?
        public var purposeJustificationPrompt: String?
        public var purposeJustificationRequired: Bool?
        public var require: [Cloudflare.AccessRule]?

        public init(
            decision: CloudflareContracts35.Zones.Access.Apps.Policies.Request.Replace.Decision,
            include: [Cloudflare.AccessRule],
            name: String,
            approvalGroups: [Cloudflare.AccessApprovalGroup]? = nil,
            approvalRequired: Bool? = nil,
            exclude: [Cloudflare.AccessRule]? = nil,
            isolationRequired: Bool? = nil,
            precedence: Int64? = nil,
            purposeJustificationPrompt: String? = nil,
            purposeJustificationRequired: Bool? = nil,
            require: [Cloudflare.AccessRule]? = nil
        ) {
            self.decision = decision
            self.include = include
            self.name = name
            self.approvalGroups = approvalGroups
            self.approvalRequired = approvalRequired
            self.exclude = exclude
            self.isolationRequired = isolationRequired
            self.precedence = precedence
            self.purposeJustificationPrompt = purposeJustificationPrompt
            self.purposeJustificationRequired = purposeJustificationRequired
            self.require = require
        }
    }
}

extension CloudflareContracts35.Zones.Access.Apps.Policies.Request.Create.Decision {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "deny": .deny
            case "non_identity": .nonIdentity
            case "bypass": .bypass
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .deny: "deny"
        case .nonIdentity: "non_identity"
        case .bypass: "bypass"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts35.Zones.Access.Apps.Policies.Request.Create {
    public enum Decision: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case deny
        case nonIdentity
        case bypass
        case other(String)
    }
}

extension CloudflareContracts35.Zones.Access.Apps.Policies.Request.Replace.Decision {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "deny": .deny
            case "non_identity": .nonIdentity
            case "bypass": .bypass
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .deny: "deny"
        case .nonIdentity: "non_identity"
        case .bypass: "bypass"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts35.Zones.Access.Apps.Policies.Request.Replace {
    public enum Decision: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case deny
        case nonIdentity
        case bypass
        case other(String)
    }
}

extension CloudflareContracts35.Zones.Access.Apps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            func replace(
                zoneId: String,
                appId: String,
                _ request: CloudflareContracts35.Zones.Access.Apps.Settings.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponseUpdate
            func update(
                zoneId: String,
                appId: String,
                _ request: CloudflareContracts35.Zones.Access.Apps.Settings.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleResponseUpdate
        }
    }
}

extension CloudflareContracts35.Zones.Access.Apps.Settings: HTTP.Interface {}

extension CloudflareContracts35.Zones.Access.Apps.Settings.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "access/apps"
        \.appId
        "settings"
        HTTP.Body.json(CloudflareContracts35.Zones.Access.Apps.Settings.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleResponseUpdate.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleResponseUpdate.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Zones.Access.Apps.Settings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/zones"
        \.zoneId
        "access/apps"
        \.appId
        "settings"
        HTTP.Body.json(CloudflareContracts35.Zones.Access.Apps.Settings.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleResponseUpdate.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleResponseUpdate.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts35.Zones.Access.Apps.Settings {
    public enum Request {}
}

extension CloudflareContracts35.Zones.Access.Apps.Settings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var allowIframe: Bool?
        public var skipInterstitial: Bool?

        public init(allowIframe: Bool? = nil, skipInterstitial: Bool? = nil) {
            self.allowIframe = allowIframe
            self.skipInterstitial = skipInterstitial
        }
    }
}

extension CloudflareContracts35.Zones.Access.Apps.Settings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var allowIframe: Bool?
        public var skipInterstitial: Bool?

        public init(allowIframe: Bool? = nil, skipInterstitial: Bool? = nil) {
            self.allowIframe = allowIframe
            self.skipInterstitial = skipInterstitial
        }
    }
}
