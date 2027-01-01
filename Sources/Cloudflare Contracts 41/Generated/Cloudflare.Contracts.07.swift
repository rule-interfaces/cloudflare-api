public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_13
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_5
public import Cloudflare_Types_8
public import Cloudflare_Types_9
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts41.Zones.Settings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TransformationsConfig: TransformationsConfig.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String) async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.Settings.TransformationsConfig.Reply.Get
            func update(
                zoneId: String,
                _ request: CloudflareContracts41.Zones.Settings.TransformationsConfig.Request.Update
            ) async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.Settings.TransformationsConfig.Reply.Update
        }
    }
}

extension CloudflareContracts41.Zones.Settings.TransformationsConfig: HTTP.Interface {}

extension CloudflareContracts41.Zones.Settings.TransformationsConfig.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "settings/transformations_config"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts41.Zones.Settings.TransformationsConfig.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts41.Zones.Settings.TransformationsConfig.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.Settings.TransformationsConfig.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/zones"
        \.zoneId
        "settings/transformations_config"
        HTTP.Body.json(CloudflareContracts41.Zones.Settings.TransformationsConfig.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts41.Zones.Settings.TransformationsConfig.Reply.Update.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts41.Zones.Settings.TransformationsConfig.Reply.Update.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.Settings.TransformationsConfig {
    public enum Request {}
}

extension CloudflareContracts41.Zones.Settings.TransformationsConfig.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var value: Cloudflare.SpeedTransformationsConfigValue

        public init(value: Cloudflare.SpeedTransformationsConfigValue) {
            self.value = value
        }
    }
}

extension CloudflareContracts41.Zones.Settings.TransformationsConfig {
    public enum Reply {}
}

extension CloudflareContracts41.Zones.Settings.TransformationsConfig.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]
        public var messages: [Cloudflare.ImagesMessages2]
        public var success: Bool
        public var result: Cloudflare.SpeedTransformationsConfigResponse?

        public init(errors: [Cloudflare.ImagesMessages2], messages: [Cloudflare.ImagesMessages2], success: Bool, result: Cloudflare.SpeedTransformationsConfigResponse? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts41.Zones.Settings.TransformationsConfig.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]
        public var messages: [Cloudflare.ImagesMessages2]
        public var success: Bool
        public var result: Cloudflare.SpeedTransformationsConfigResponse?

        public init(errors: [Cloudflare.ImagesMessages2], messages: [Cloudflare.ImagesMessages2], success: Bool, result: Cloudflare.SpeedTransformationsConfigResponse? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts41.Zones.Settings.Zaraz {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Config: Config.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.ZarazZarazConfigResponse
            func replace(zoneId: String, _ request: CloudflareContracts41.Zones.Settings.Zaraz.Config.Request.Replace) async throws(Cloudflare.Failure) -> Cloudflare.ZarazZarazConfigResponse
        }
    }
}

extension CloudflareContracts41.Zones.Settings.Zaraz.Config: HTTP.Interface {}

extension CloudflareContracts41.Zones.Settings.Zaraz.Config.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "settings/zaraz/config"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZarazZarazConfigResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZarazZarazConfigResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.Settings.Zaraz.Config.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "settings/zaraz/config"
        HTTP.Body.json(CloudflareContracts41.Zones.Settings.Zaraz.Config.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZarazZarazConfigResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZarazZarazConfigResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.Settings.Zaraz.Config {
    public enum Request {}
}

extension CloudflareContracts41.Zones.Settings.Zaraz.Config.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("dataLayer")
        public var dataLayer: Bool
        @Named("debugKey")
        public var debugKey: String
        public var settings: CloudflareContracts41.Zones.Settings.Zaraz.Config.Request.Replace.Settings
        public var triggers: [String: CloudflareContracts41.Zones.Settings.Zaraz.Config.Request.Replace.Triggers]
        public var variables: [String: CloudflareContracts41.Zones.Settings.Zaraz.Config.Request.Replace.Variables]
        @Named("zarazVersion")
        public var zarazVersion: Int64
        public var tools: [String: CloudflareContracts41.Zones.Settings.Zaraz.Config.Request.Replace.Tools]
        public var analytics: CloudflareContracts41.Zones.Settings.Zaraz.Config.Request.Replace.Analytics?
        public var consent: CloudflareContracts41.Zones.Settings.Zaraz.Config.Request.Replace.Consent?
        @Named("historyChange")
        public var historyChange: Bool?

        public init(
            dataLayer: Bool,
            debugKey: String,
            settings: CloudflareContracts41.Zones.Settings.Zaraz.Config.Request.Replace.Settings,
            triggers: [String: CloudflareContracts41.Zones.Settings.Zaraz.Config.Request.Replace.Triggers],
            variables: [String: CloudflareContracts41.Zones.Settings.Zaraz.Config.Request.Replace.Variables],
            zarazVersion: Int64,
            tools: [String: CloudflareContracts41.Zones.Settings.Zaraz.Config.Request.Replace.Tools],
            analytics: CloudflareContracts41.Zones.Settings.Zaraz.Config.Request.Replace.Analytics? = nil,
            consent: CloudflareContracts41.Zones.Settings.Zaraz.Config.Request.Replace.Consent? = nil,
            historyChange: Bool? = nil
        ) {
            self.dataLayer = dataLayer
            self.debugKey = debugKey
            self.settings = settings
            self.triggers = triggers
            self.variables = variables
            self.zarazVersion = zarazVersion
            self.tools = tools
            self.analytics = analytics
            self.consent = consent
            self.historyChange = historyChange
        }
    }
}

extension CloudflareContracts41.Zones.Settings.Zaraz.Config.Request.Replace.Consent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ButtonTextTranslations: Hashable, Sendable, JSON.Coded {
        public var acceptAll: [String: String]
        public var confirmMyChoices: [String: String]
        public var rejectAll: [String: String]

        public init(acceptAll: [String: String], confirmMyChoices: [String: String], rejectAll: [String: String]) {
            self.acceptAll = acceptAll
            self.confirmMyChoices = confirmMyChoices
            self.rejectAll = rejectAll
        }
    }
}

extension CloudflareContracts41.Zones.Settings.Zaraz.Config.Request.Replace.Consent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Purposes: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var name: String

        public init(description: String, name: String) {
            self.description = description
            self.name = name
        }
    }
}

extension CloudflareContracts41.Zones.Settings.Zaraz.Config.Request.Replace.Consent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PurposesWithTranslations: Hashable, Sendable, JSON.Coded {
        public var description: [String: String]
        public var name: [String: String]
        public var order: Int64

        public init(description: [String: String], name: [String: String], order: Int64) {
            self.description = description
            self.name = name
            self.order = order
        }
    }
}

extension CloudflareContracts41.Zones.Settings.Zaraz.Config.Request.Replace.Triggers.ExcludeRules {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["action"] == .string("clickListener") { return .zarazClickListenerRule(try Cloudflare.ZarazClickListenerRule.coder.parse(json: json)) }
                if json.isObject && json["action"] == .string("timer") { return .zarazTimerRule(try Cloudflare.ZarazTimerRule.coder.parse(json: json)) }
                if json.isObject && json["action"] == .string("formSubmission") { return .zarazFormSubmissionRule(try Cloudflare.ZarazFormSubmissionRule.coder.parse(json: json)) }
                if json.isObject && json["action"] == .string("variableMatch") { return .zarazVariableMatchRule(try Cloudflare.ZarazVariableMatchRule.coder.parse(json: json)) }
                if json.isObject && json["action"] == .string("scrollDepth") { return .zarazScrollDepthRule(try Cloudflare.ZarazScrollDepthRule.coder.parse(json: json)) }
                if json.isObject && json["action"] == .string("elementVisibility") { return .zarazElementVisibilityRule(try Cloudflare.ZarazElementVisibilityRule.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["id", "match", "op", "value"]) { return .zarazLoadRule(try Cloudflare.ZarazLoadRule.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .zarazLoadRule(let value): try Cloudflare.ZarazLoadRule.coder.json(value)
                case .zarazClickListenerRule(let value): try Cloudflare.ZarazClickListenerRule.coder.json(value)
                case .zarazTimerRule(let value): try Cloudflare.ZarazTimerRule.coder.json(value)
                case .zarazFormSubmissionRule(let value): try Cloudflare.ZarazFormSubmissionRule.coder.json(value)
                case .zarazVariableMatchRule(let value): try Cloudflare.ZarazVariableMatchRule.coder.json(value)
                case .zarazScrollDepthRule(let value): try Cloudflare.ZarazScrollDepthRule.coder.json(value)
                case .zarazElementVisibilityRule(let value): try Cloudflare.ZarazElementVisibilityRule.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts41.Zones.Settings.Zaraz.Config.Request.Replace.Triggers.LoadRules {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["action"] == .string("clickListener") { return .zarazClickListenerRule(try Cloudflare.ZarazClickListenerRule.coder.parse(json: json)) }
                if json.isObject && json["action"] == .string("timer") { return .zarazTimerRule(try Cloudflare.ZarazTimerRule.coder.parse(json: json)) }
                if json.isObject && json["action"] == .string("formSubmission") { return .zarazFormSubmissionRule(try Cloudflare.ZarazFormSubmissionRule.coder.parse(json: json)) }
                if json.isObject && json["action"] == .string("variableMatch") { return .zarazVariableMatchRule(try Cloudflare.ZarazVariableMatchRule.coder.parse(json: json)) }
                if json.isObject && json["action"] == .string("scrollDepth") { return .zarazScrollDepthRule(try Cloudflare.ZarazScrollDepthRule.coder.parse(json: json)) }
                if json.isObject && json["action"] == .string("elementVisibility") { return .zarazElementVisibilityRule(try Cloudflare.ZarazElementVisibilityRule.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["id", "match", "op", "value"]) { return .zarazLoadRule(try Cloudflare.ZarazLoadRule.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .zarazLoadRule(let value): try Cloudflare.ZarazLoadRule.coder.json(value)
                case .zarazClickListenerRule(let value): try Cloudflare.ZarazClickListenerRule.coder.json(value)
                case .zarazTimerRule(let value): try Cloudflare.ZarazTimerRule.coder.json(value)
                case .zarazFormSubmissionRule(let value): try Cloudflare.ZarazFormSubmissionRule.coder.json(value)
                case .zarazVariableMatchRule(let value): try Cloudflare.ZarazVariableMatchRule.coder.json(value)
                case .zarazScrollDepthRule(let value): try Cloudflare.ZarazScrollDepthRule.coder.json(value)
                case .zarazElementVisibilityRule(let value): try Cloudflare.ZarazElementVisibilityRule.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts41.Zones.Settings.Zaraz.Config.Request.Replace.Triggers {
    public enum ExcludeRules: Hashable, Sendable, JSON.Coded {
        indirect case zarazLoadRule(Cloudflare.ZarazLoadRule)
        indirect case zarazClickListenerRule(Cloudflare.ZarazClickListenerRule)
        indirect case zarazTimerRule(Cloudflare.ZarazTimerRule)
        indirect case zarazFormSubmissionRule(Cloudflare.ZarazFormSubmissionRule)
        indirect case zarazVariableMatchRule(Cloudflare.ZarazVariableMatchRule)
        indirect case zarazScrollDepthRule(Cloudflare.ZarazScrollDepthRule)
        indirect case zarazElementVisibilityRule(Cloudflare.ZarazElementVisibilityRule)
        case other(JSON)
    }
}

extension CloudflareContracts41.Zones.Settings.Zaraz.Config.Request.Replace.Triggers {
    public enum LoadRules: Hashable, Sendable, JSON.Coded {
        indirect case zarazLoadRule(Cloudflare.ZarazLoadRule)
        indirect case zarazClickListenerRule(Cloudflare.ZarazClickListenerRule)
        indirect case zarazTimerRule(Cloudflare.ZarazTimerRule)
        indirect case zarazFormSubmissionRule(Cloudflare.ZarazFormSubmissionRule)
        indirect case zarazVariableMatchRule(Cloudflare.ZarazVariableMatchRule)
        indirect case zarazScrollDepthRule(Cloudflare.ZarazScrollDepthRule)
        indirect case zarazElementVisibilityRule(Cloudflare.ZarazElementVisibilityRule)
        case other(JSON)
    }
}

extension CloudflareContracts41.Zones.Settings.Zaraz.Config.Request.Replace.Variables {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("string") { return .zarazStringVariable(try Cloudflare.ZarazStringVariable.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("secret") { return .zarazSecretVariable(try Cloudflare.ZarazSecretVariable.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("worker") { return .zarazWorkerVariable(try Cloudflare.ZarazWorkerVariable.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .zarazStringVariable(let value): try Cloudflare.ZarazStringVariable.coder.json(value)
                case .zarazSecretVariable(let value): try Cloudflare.ZarazSecretVariable.coder.json(value)
                case .zarazWorkerVariable(let value): try Cloudflare.ZarazWorkerVariable.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts41.Zones.Settings.Zaraz.Config.Request.Replace.Tools {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("custom-mc") { return .zarazCustomManagedComponent(try Cloudflare.ZarazCustomManagedComponent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("component") { return .zarazManagedComponent(try Cloudflare.ZarazManagedComponent.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .zarazManagedComponent(let value): try Cloudflare.ZarazManagedComponent.coder.json(value)
                case .zarazCustomManagedComponent(let value): try Cloudflare.ZarazCustomManagedComponent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts41.Zones.Settings.Zaraz.Config.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Analytics: Hashable, Sendable, JSON.Coded {
        @Named("defaultPurpose")
        public var defaultPurpose: String?
        public var enabled: Bool?
        @Named("sessionExpTime")
        public var sessionExpTime: Int64?

        public init(defaultPurpose: String? = nil, enabled: Bool? = nil, sessionExpTime: Int64? = nil) {
            self.defaultPurpose = defaultPurpose
            self.enabled = enabled
            self.sessionExpTime = sessionExpTime
        }
    }
}

extension CloudflareContracts41.Zones.Settings.Zaraz.Config.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Consent: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        @Named("buttonTextTranslations")
        public var buttonTextTranslations: CloudflareContracts41.Zones.Settings.Zaraz.Config.Request.Replace.Consent.ButtonTextTranslations?
        @Named("companyEmail")
        public var companyEmail: String?
        @Named("companyName")
        public var companyName: String?
        @Named("companyStreetAddress")
        public var companyStreetAddress: String?
        @Named("consentModalIntroHTML")
        public var consentModalIntroHtml: String?
        @Named("consentModalIntroHTMLWithTranslations")
        public var consentModalIntroHtmlWithTranslations: [String: String]?
        @Named("cookieName")
        public var cookieName: String?
        @Named("customCSS")
        public var customCss: String?
        @Named("customIntroDisclaimerDismissed")
        public var customIntroDisclaimerDismissed: Bool?
        @Named("defaultLanguage")
        public var defaultLanguage: String?
        @Named("hideModal")
        public var hideModal: Bool?
        public var purposes: [String: CloudflareContracts41.Zones.Settings.Zaraz.Config.Request.Replace.Consent.Purposes]?
        @Named("purposesWithTranslations")
        public var purposesWithTranslations: [String: CloudflareContracts41.Zones.Settings.Zaraz.Config.Request.Replace.Consent.PurposesWithTranslations]?
        @Named("tcfCompliant")
        public var tcfCompliant: Bool?

        public init(
            enabled: Bool,
            buttonTextTranslations: CloudflareContracts41.Zones.Settings.Zaraz.Config.Request.Replace.Consent.ButtonTextTranslations? = nil,
            companyEmail: String? = nil,
            companyName: String? = nil,
            companyStreetAddress: String? = nil,
            consentModalIntroHtml: String? = nil,
            consentModalIntroHtmlWithTranslations: [String: String]? = nil,
            cookieName: String? = nil,
            customCss: String? = nil,
            customIntroDisclaimerDismissed: Bool? = nil,
            defaultLanguage: String? = nil,
            hideModal: Bool? = nil,
            purposes: [String: CloudflareContracts41.Zones.Settings.Zaraz.Config.Request.Replace.Consent.Purposes]? = nil,
            purposesWithTranslations: [String: CloudflareContracts41.Zones.Settings.Zaraz.Config.Request.Replace.Consent.PurposesWithTranslations]? = nil,
            tcfCompliant: Bool? = nil
        ) {
            self.enabled = enabled
            self.buttonTextTranslations = buttonTextTranslations
            self.companyEmail = companyEmail
            self.companyName = companyName
            self.companyStreetAddress = companyStreetAddress
            self.consentModalIntroHtml = consentModalIntroHtml
            self.consentModalIntroHtmlWithTranslations = consentModalIntroHtmlWithTranslations
            self.cookieName = cookieName
            self.customCss = customCss
            self.customIntroDisclaimerDismissed = customIntroDisclaimerDismissed
            self.defaultLanguage = defaultLanguage
            self.hideModal = hideModal
            self.purposes = purposes
            self.purposesWithTranslations = purposesWithTranslations
            self.tcfCompliant = tcfCompliant
        }
    }
}

extension CloudflareContracts41.Zones.Settings.Zaraz.Config.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Settings: Hashable, Sendable, JSON.Coded {
        @Named("autoInjectScript")
        public var autoInjectScript: Bool
        @Named("botScoreThreshold")
        public var botScoreThreshold: Int64?
        @Named("contextEnricher")
        public var contextEnricher: Cloudflare.Value?
        @Named("cookieDomain")
        public var cookieDomain: String?
        public var ecommerce: Bool?
        @Named("eventsApiPath")
        public var eventsApiPath: String?
        @Named("hideExternalReferer")
        public var hideExternalReferer: Bool?
        @Named("hideIPAddress")
        public var hideIpAddress: Bool?
        @Named("hideQueryParams")
        public var hideQueryParams: Bool?
        @Named("hideUserAgent")
        public var hideUserAgent: Bool?
        @Named("initPath")
        public var initPath: String?
        @Named("injectIframes")
        public var injectIframes: Bool?
        @Named("mcRootPath")
        public var mcRootPath: String?
        @Named("scriptPath")
        public var scriptPath: String?
        @Named("trackPath")
        public var trackPath: String?

        public init(
            autoInjectScript: Bool,
            botScoreThreshold: Int64? = nil,
            contextEnricher: Cloudflare.Value? = nil,
            cookieDomain: String? = nil,
            ecommerce: Bool? = nil,
            eventsApiPath: String? = nil,
            hideExternalReferer: Bool? = nil,
            hideIpAddress: Bool? = nil,
            hideQueryParams: Bool? = nil,
            hideUserAgent: Bool? = nil,
            initPath: String? = nil,
            injectIframes: Bool? = nil,
            mcRootPath: String? = nil,
            scriptPath: String? = nil,
            trackPath: String? = nil
        ) {
            self.autoInjectScript = autoInjectScript
            self.botScoreThreshold = botScoreThreshold
            self.contextEnricher = contextEnricher
            self.cookieDomain = cookieDomain
            self.ecommerce = ecommerce
            self.eventsApiPath = eventsApiPath
            self.hideExternalReferer = hideExternalReferer
            self.hideIpAddress = hideIpAddress
            self.hideQueryParams = hideQueryParams
            self.hideUserAgent = hideUserAgent
            self.initPath = initPath
            self.injectIframes = injectIframes
            self.mcRootPath = mcRootPath
            self.scriptPath = scriptPath
            self.trackPath = trackPath
        }
    }
}

extension CloudflareContracts41.Zones.Settings.Zaraz.Config.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Triggers: Hashable, Sendable, JSON.Coded {
        @Named("excludeRules")
        public var excludeRules: [CloudflareContracts41.Zones.Settings.Zaraz.Config.Request.Replace.Triggers.ExcludeRules]
        @Named("loadRules")
        public var loadRules: [CloudflareContracts41.Zones.Settings.Zaraz.Config.Request.Replace.Triggers.LoadRules]
        public var name: String
        public var description: String?
        public var system: String?

        public init(
            excludeRules: [CloudflareContracts41.Zones.Settings.Zaraz.Config.Request.Replace.Triggers.ExcludeRules],
            loadRules: [CloudflareContracts41.Zones.Settings.Zaraz.Config.Request.Replace.Triggers.LoadRules],
            name: String,
            description: String? = nil,
            system: String? = nil
        ) {
            self.excludeRules = excludeRules
            self.loadRules = loadRules
            self.name = name
            self.description = description
            self.system = system
        }
    }
}

extension CloudflareContracts41.Zones.Settings.Zaraz.Config.Request.Replace {
    public enum Variables: Hashable, Sendable, JSON.Coded {
        indirect case zarazStringVariable(Cloudflare.ZarazStringVariable)
        indirect case zarazSecretVariable(Cloudflare.ZarazSecretVariable)
        indirect case zarazWorkerVariable(Cloudflare.ZarazWorkerVariable)
        case other(JSON)
    }
}

extension CloudflareContracts41.Zones.Settings.Zaraz.Config.Request.Replace {
    public enum Tools: Hashable, Sendable, JSON.Coded {
        indirect case zarazManagedComponent(Cloudflare.ZarazManagedComponent)
        indirect case zarazCustomManagedComponent(Cloudflare.ZarazCustomManagedComponent)
        case other(JSON)
    }
}
