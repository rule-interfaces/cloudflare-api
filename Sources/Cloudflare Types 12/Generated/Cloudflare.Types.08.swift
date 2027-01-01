public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_4
public import Cloudflare_Types_5
public import Cloudflare_Types_6
public import Cloudflare_Types_7
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TlsCertificatesAndHostnamesCertificateResponseSingle2: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSingle2.Success
        public var result: Cloudflare.TlsCertificatesAndHostnamesCertificates?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.TlsCertificatesAndHostnamesCertificates? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSingle2.Success,
            result: Cloudflare.TlsCertificatesAndHostnamesCertificates?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSingle2.Success {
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

extension Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSingle2 {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpectrumAnalyticsZonesReportResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.SpectrumAnalyticsZonesReportResponse.Success
        public var query: Cloudflare.SpectrumAnalyticsZonesReportResponse.Query
        public var result: [Cloudflare.SpectrumAnalyticsZoneReport]
        public var resultInfo: Cloudflare.ResultInfo?

        public init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            query: Cloudflare.SpectrumAnalyticsZonesReportResponse.Query,
            result: [Cloudflare.SpectrumAnalyticsZoneReport],
            resultInfo: Cloudflare.ResultInfo? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.query = query
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.SpectrumAnalyticsZonesReportResponse.Success,
            query: Cloudflare.SpectrumAnalyticsZonesReportResponse.Query,
            result: [Cloudflare.SpectrumAnalyticsZoneReport],
            resultInfo: Cloudflare.ResultInfo?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.query = query
            self.result = result
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.SpectrumAnalyticsZonesReportResponse.Success {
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

extension Cloudflare.SpectrumAnalyticsZonesReportResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.SpectrumAnalyticsZonesReportResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Query: Hashable, Sendable, JSON.Coded {
        public var since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.since = since
            self.until = until
        }
    }
}

extension Cloudflare {
    public enum AccessApps: Hashable, Sendable, JSON.Coded {
        indirect case selfHostedApplication(Cloudflare.AccessApps.SelfHostedApplication)
        indirect case saaSApplication(Cloudflare.AccessApps.SaaSApplication)
        indirect case browserSshApplication(Cloudflare.AccessApps.BrowserSshApplication)
        indirect case browserVncApplication(Cloudflare.AccessApps.BrowserVncApplication)
        indirect case appLauncherApplication(Cloudflare.AccessApps.AppLauncherApplication)
        indirect case deviceEnrollmentPermissionsApplication(Cloudflare.AccessApps.DeviceEnrollmentPermissionsApplication)
        indirect case browserIsolationPermissionsApplication(Cloudflare.AccessApps.BrowserIsolationPermissionsApplication)
        indirect case bookmarkApplication(Cloudflare.AccessApps.BookmarkApplication)
        case other(JSON)
    }
}

extension Cloudflare.AccessApps.SelfHostedApplication.AssertionAlg {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RS256": .rs256
            case "ML-DSA-44": .mlDsa44
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rs256: "RS256"
        case .mlDsa44: "ML-DSA-44"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessApps.SelfHostedApplication {
    public enum AssertionAlg: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rs256
        case mlDsa44
        case other(String)
    }
}

extension Cloudflare.AccessApps.SaaSApplication.AssertionAlg {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RS256": .rs256
            case "ML-DSA-44": .mlDsa44
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rs256: "RS256"
        case .mlDsa44: "ML-DSA-44"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessApps.SaaSApplication.SaasApp {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .accessSamlSaasApp2(try Cloudflare.AccessSamlSaasApp2.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .accessOidcSaasApp2(try Cloudflare.AccessOidcSaasApp2.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .accessSamlSaasApp2(let value): try Cloudflare.AccessSamlSaasApp2.coder.json(value)
                case .accessOidcSaasApp2(let value): try Cloudflare.AccessOidcSaasApp2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.AccessApps.SaaSApplication {
    public enum AssertionAlg: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rs256
        case mlDsa44
        case other(String)
    }
}

extension Cloudflare.AccessApps.SaaSApplication {
    public enum SaasApp: Hashable, Sendable, JSON.Coded {
        indirect case accessSamlSaasApp2(Cloudflare.AccessSamlSaasApp2)
        indirect case accessOidcSaasApp2(Cloudflare.AccessOidcSaasApp2)
        case other(JSON)
    }
}

extension Cloudflare.AccessApps.BrowserSshApplication.AssertionAlg {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RS256": .rs256
            case "ML-DSA-44": .mlDsa44
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rs256: "RS256"
        case .mlDsa44: "ML-DSA-44"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessApps.BrowserSshApplication {
    public enum AssertionAlg: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rs256
        case mlDsa44
        case other(String)
    }
}

extension Cloudflare.AccessApps.BrowserVncApplication.AssertionAlg {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RS256": .rs256
            case "ML-DSA-44": .mlDsa44
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rs256: "RS256"
        case .mlDsa44: "ML-DSA-44"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessApps.BrowserVncApplication {
    public enum AssertionAlg: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rs256
        case mlDsa44
        case other(String)
    }
}

extension Cloudflare.AccessApps.AppLauncherApplication.AssertionAlg {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RS256": .rs256
            case "ML-DSA-44": .mlDsa44
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rs256: "RS256"
        case .mlDsa44: "ML-DSA-44"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessApps.AppLauncherApplication {
    public enum AssertionAlg: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rs256
        case mlDsa44
        case other(String)
    }
}

extension Cloudflare.AccessApps.DeviceEnrollmentPermissionsApplication.AssertionAlg {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RS256": .rs256
            case "ML-DSA-44": .mlDsa44
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rs256: "RS256"
        case .mlDsa44: "ML-DSA-44"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessApps.DeviceEnrollmentPermissionsApplication {
    public enum AssertionAlg: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rs256
        case mlDsa44
        case other(String)
    }
}

extension Cloudflare.AccessApps.BrowserIsolationPermissionsApplication.AssertionAlg {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RS256": .rs256
            case "ML-DSA-44": .mlDsa44
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rs256: "RS256"
        case .mlDsa44: "ML-DSA-44"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessApps.BrowserIsolationPermissionsApplication {
    public enum AssertionAlg: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rs256
        case mlDsa44
        case other(String)
    }
}

extension Cloudflare.AccessApps.BookmarkApplication.AssertionAlg {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RS256": .rs256
            case "ML-DSA-44": .mlDsa44
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rs256: "RS256"
        case .mlDsa44: "ML-DSA-44"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessApps.BookmarkApplication {
    public enum AssertionAlg: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rs256
        case mlDsa44
        case other(String)
    }
}

extension Cloudflare.AccessApps {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["type", "domain"]) {
                    do throws(JSON.Error) {
                        return .selfHostedApplication(try Cloudflare.AccessApps.SelfHostedApplication.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["type", "domain"]) {
                    do throws(JSON.Error) {
                        return .browserSshApplication(try Cloudflare.AccessApps.BrowserSshApplication.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["type", "domain"]) {
                    do throws(JSON.Error) {
                        return .browserVncApplication(try Cloudflare.AccessApps.BrowserVncApplication.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["type", "domain"]) { return .bookmarkApplication(try Cloudflare.AccessApps.BookmarkApplication.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["type"]) {
                    do throws(JSON.Error) {
                        return .appLauncherApplication(try Cloudflare.AccessApps.AppLauncherApplication.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["type"]) {
                    do throws(JSON.Error) {
                        return .deviceEnrollmentPermissionsApplication(try Cloudflare.AccessApps.DeviceEnrollmentPermissionsApplication.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["type"]) {
                    return .browserIsolationPermissionsApplication(try Cloudflare.AccessApps.BrowserIsolationPermissionsApplication.coder.parse(json: json))
                }
                if json.isObject { return .saaSApplication(try Cloudflare.AccessApps.SaaSApplication.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .selfHostedApplication(let value): try Cloudflare.AccessApps.SelfHostedApplication.coder.json(value)
                case .saaSApplication(let value): try Cloudflare.AccessApps.SaaSApplication.coder.json(value)
                case .browserSshApplication(let value): try Cloudflare.AccessApps.BrowserSshApplication.coder.json(value)
                case .browserVncApplication(let value): try Cloudflare.AccessApps.BrowserVncApplication.coder.json(value)
                case .appLauncherApplication(let value): try Cloudflare.AccessApps.AppLauncherApplication.coder.json(value)
                case .deviceEnrollmentPermissionsApplication(let value): try Cloudflare.AccessApps.DeviceEnrollmentPermissionsApplication.coder.json(value)
                case .browserIsolationPermissionsApplication(let value): try Cloudflare.AccessApps.BrowserIsolationPermissionsApplication.coder.json(value)
                case .bookmarkApplication(let value): try Cloudflare.AccessApps.BookmarkApplication.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.AccessApps {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SelfHostedApplication: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public var type: String
        public var aud: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var scimConfig: Cloudflare.AccessScimConfig2?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var allowIframe: Bool?
        public var allowedIdps: [String]?
        public var appLauncherVisible: Bool?
        public var assertionAlg: Cloudflare.AccessApps.SelfHostedApplication.AssertionAlg?
        public var autoRedirectToIdentity: Bool?
        public var corsHeaders: Cloudflare.AccessCorsHeaders?
        public var customDenyMessage: String?
        public var customDenyUrl: String?
        public var eagerRedirectCookieSetting: Bool?
        public var enableBindingCookie: Bool?
        public var httpOnlyCookieAttribute: Bool?
        public var logoUrl: String?
        public var name: String?
        public var optionsPreflightBypass: Bool?
        public var sameSiteCookieAttribute: String?
        @Named("service_auth_401_redirect")
        public var serviceAuth401Redirect: Bool?
        public var sessionDuration: String?
        public var skipInterstitial: Bool?
        public var useClientlessIsolationAppLauncherUrl: Bool?

        public init(
            domain: String,
            type: String,
            aud: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            scimConfig: Cloudflare.AccessScimConfig2? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            allowIframe: Bool? = nil,
            allowedIdps: [String]? = nil,
            appLauncherVisible: Bool? = nil,
            assertionAlg: Cloudflare.AccessApps.SelfHostedApplication.AssertionAlg? = nil,
            autoRedirectToIdentity: Bool? = nil,
            corsHeaders: Cloudflare.AccessCorsHeaders? = nil,
            customDenyMessage: String? = nil,
            customDenyUrl: String? = nil,
            eagerRedirectCookieSetting: Bool? = nil,
            enableBindingCookie: Bool? = nil,
            httpOnlyCookieAttribute: Bool? = nil,
            logoUrl: String? = nil,
            name: String? = nil,
            optionsPreflightBypass: Bool? = nil,
            sameSiteCookieAttribute: String? = nil,
            serviceAuth401Redirect: Bool? = nil,
            sessionDuration: String? = nil,
            skipInterstitial: Bool? = nil,
            useClientlessIsolationAppLauncherUrl: Bool? = nil
        ) {
            self.domain = domain
            self.type = type
            self.aud = aud
            self.createdAt = createdAt
            self.id = id
            self.scimConfig = scimConfig
            self.updatedAt = updatedAt
            self.allowIframe = allowIframe
            self.allowedIdps = allowedIdps
            self.appLauncherVisible = appLauncherVisible
            self.assertionAlg = assertionAlg
            self.autoRedirectToIdentity = autoRedirectToIdentity
            self.corsHeaders = corsHeaders
            self.customDenyMessage = customDenyMessage
            self.customDenyUrl = customDenyUrl
            self.eagerRedirectCookieSetting = eagerRedirectCookieSetting
            self.enableBindingCookie = enableBindingCookie
            self.httpOnlyCookieAttribute = httpOnlyCookieAttribute
            self.logoUrl = logoUrl
            self.name = name
            self.optionsPreflightBypass = optionsPreflightBypass
            self.sameSiteCookieAttribute = sameSiteCookieAttribute
            self.serviceAuth401Redirect = serviceAuth401Redirect
            self.sessionDuration = sessionDuration
            self.skipInterstitial = skipInterstitial
            self.useClientlessIsolationAppLauncherUrl = useClientlessIsolationAppLauncherUrl
        }
    }
}

extension Cloudflare.AccessApps {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SaaSApplication: Hashable, Sendable, JSON.Coded {
        public var aud: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var scimConfig: Cloudflare.AccessScimConfig2?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var allowedIdps: [String]?
        public var appLauncherVisible: Bool?
        public var assertionAlg: Cloudflare.AccessApps.SaaSApplication.AssertionAlg?
        public var autoRedirectToIdentity: Bool?
        public var logoUrl: String?
        public var name: String?
        public var saasApp: Cloudflare.AccessApps.SaaSApplication.SaasApp?
        public var type: String?

        public init(
            aud: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            scimConfig: Cloudflare.AccessScimConfig2? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            allowedIdps: [String]? = nil,
            appLauncherVisible: Bool? = nil,
            assertionAlg: Cloudflare.AccessApps.SaaSApplication.AssertionAlg? = nil,
            autoRedirectToIdentity: Bool? = nil,
            logoUrl: String? = nil,
            name: String? = nil,
            saasApp: Cloudflare.AccessApps.SaaSApplication.SaasApp? = nil,
            type: String? = nil
        ) {
            self.aud = aud
            self.createdAt = createdAt
            self.id = id
            self.scimConfig = scimConfig
            self.updatedAt = updatedAt
            self.allowedIdps = allowedIdps
            self.appLauncherVisible = appLauncherVisible
            self.assertionAlg = assertionAlg
            self.autoRedirectToIdentity = autoRedirectToIdentity
            self.logoUrl = logoUrl
            self.name = name
            self.saasApp = saasApp
            self.type = type
        }
    }
}

extension Cloudflare.AccessApps {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrowserSshApplication: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public var type: String
        public var aud: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var scimConfig: Cloudflare.AccessScimConfig2?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var allowIframe: Bool?
        public var allowedIdps: [String]?
        public var appLauncherVisible: Bool?
        public var assertionAlg: Cloudflare.AccessApps.BrowserSshApplication.AssertionAlg?
        public var autoRedirectToIdentity: Bool?
        public var corsHeaders: Cloudflare.AccessCorsHeaders?
        public var customDenyMessage: String?
        public var customDenyUrl: String?
        public var eagerRedirectCookieSetting: Bool?
        public var enableBindingCookie: Bool?
        public var httpOnlyCookieAttribute: Bool?
        public var logoUrl: String?
        public var name: String?
        public var optionsPreflightBypass: Bool?
        public var sameSiteCookieAttribute: String?
        @Named("service_auth_401_redirect")
        public var serviceAuth401Redirect: Bool?
        public var sessionDuration: String?
        public var skipInterstitial: Bool?
        public var useClientlessIsolationAppLauncherUrl: Bool?

        public init(
            domain: String,
            type: String,
            aud: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            scimConfig: Cloudflare.AccessScimConfig2? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            allowIframe: Bool? = nil,
            allowedIdps: [String]? = nil,
            appLauncherVisible: Bool? = nil,
            assertionAlg: Cloudflare.AccessApps.BrowserSshApplication.AssertionAlg? = nil,
            autoRedirectToIdentity: Bool? = nil,
            corsHeaders: Cloudflare.AccessCorsHeaders? = nil,
            customDenyMessage: String? = nil,
            customDenyUrl: String? = nil,
            eagerRedirectCookieSetting: Bool? = nil,
            enableBindingCookie: Bool? = nil,
            httpOnlyCookieAttribute: Bool? = nil,
            logoUrl: String? = nil,
            name: String? = nil,
            optionsPreflightBypass: Bool? = nil,
            sameSiteCookieAttribute: String? = nil,
            serviceAuth401Redirect: Bool? = nil,
            sessionDuration: String? = nil,
            skipInterstitial: Bool? = nil,
            useClientlessIsolationAppLauncherUrl: Bool? = nil
        ) {
            self.domain = domain
            self.type = type
            self.aud = aud
            self.createdAt = createdAt
            self.id = id
            self.scimConfig = scimConfig
            self.updatedAt = updatedAt
            self.allowIframe = allowIframe
            self.allowedIdps = allowedIdps
            self.appLauncherVisible = appLauncherVisible
            self.assertionAlg = assertionAlg
            self.autoRedirectToIdentity = autoRedirectToIdentity
            self.corsHeaders = corsHeaders
            self.customDenyMessage = customDenyMessage
            self.customDenyUrl = customDenyUrl
            self.eagerRedirectCookieSetting = eagerRedirectCookieSetting
            self.enableBindingCookie = enableBindingCookie
            self.httpOnlyCookieAttribute = httpOnlyCookieAttribute
            self.logoUrl = logoUrl
            self.name = name
            self.optionsPreflightBypass = optionsPreflightBypass
            self.sameSiteCookieAttribute = sameSiteCookieAttribute
            self.serviceAuth401Redirect = serviceAuth401Redirect
            self.sessionDuration = sessionDuration
            self.skipInterstitial = skipInterstitial
            self.useClientlessIsolationAppLauncherUrl = useClientlessIsolationAppLauncherUrl
        }
    }
}

extension Cloudflare.AccessApps {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrowserVncApplication: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public var type: String
        public var aud: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var scimConfig: Cloudflare.AccessScimConfig2?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var allowIframe: Bool?
        public var allowedIdps: [String]?
        public var appLauncherVisible: Bool?
        public var assertionAlg: Cloudflare.AccessApps.BrowserVncApplication.AssertionAlg?
        public var autoRedirectToIdentity: Bool?
        public var corsHeaders: Cloudflare.AccessCorsHeaders?
        public var customDenyMessage: String?
        public var customDenyUrl: String?
        public var eagerRedirectCookieSetting: Bool?
        public var enableBindingCookie: Bool?
        public var httpOnlyCookieAttribute: Bool?
        public var logoUrl: String?
        public var name: String?
        public var optionsPreflightBypass: Bool?
        public var sameSiteCookieAttribute: String?
        @Named("service_auth_401_redirect")
        public var serviceAuth401Redirect: Bool?
        public var sessionDuration: String?
        public var skipInterstitial: Bool?
        public var useClientlessIsolationAppLauncherUrl: Bool?

        public init(
            domain: String,
            type: String,
            aud: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            scimConfig: Cloudflare.AccessScimConfig2? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            allowIframe: Bool? = nil,
            allowedIdps: [String]? = nil,
            appLauncherVisible: Bool? = nil,
            assertionAlg: Cloudflare.AccessApps.BrowserVncApplication.AssertionAlg? = nil,
            autoRedirectToIdentity: Bool? = nil,
            corsHeaders: Cloudflare.AccessCorsHeaders? = nil,
            customDenyMessage: String? = nil,
            customDenyUrl: String? = nil,
            eagerRedirectCookieSetting: Bool? = nil,
            enableBindingCookie: Bool? = nil,
            httpOnlyCookieAttribute: Bool? = nil,
            logoUrl: String? = nil,
            name: String? = nil,
            optionsPreflightBypass: Bool? = nil,
            sameSiteCookieAttribute: String? = nil,
            serviceAuth401Redirect: Bool? = nil,
            sessionDuration: String? = nil,
            skipInterstitial: Bool? = nil,
            useClientlessIsolationAppLauncherUrl: Bool? = nil
        ) {
            self.domain = domain
            self.type = type
            self.aud = aud
            self.createdAt = createdAt
            self.id = id
            self.scimConfig = scimConfig
            self.updatedAt = updatedAt
            self.allowIframe = allowIframe
            self.allowedIdps = allowedIdps
            self.appLauncherVisible = appLauncherVisible
            self.assertionAlg = assertionAlg
            self.autoRedirectToIdentity = autoRedirectToIdentity
            self.corsHeaders = corsHeaders
            self.customDenyMessage = customDenyMessage
            self.customDenyUrl = customDenyUrl
            self.eagerRedirectCookieSetting = eagerRedirectCookieSetting
            self.enableBindingCookie = enableBindingCookie
            self.httpOnlyCookieAttribute = httpOnlyCookieAttribute
            self.logoUrl = logoUrl
            self.name = name
            self.optionsPreflightBypass = optionsPreflightBypass
            self.sameSiteCookieAttribute = sameSiteCookieAttribute
            self.serviceAuth401Redirect = serviceAuth401Redirect
            self.sessionDuration = sessionDuration
            self.skipInterstitial = skipInterstitial
            self.useClientlessIsolationAppLauncherUrl = useClientlessIsolationAppLauncherUrl
        }
    }
}

extension Cloudflare.AccessApps {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppLauncherApplication: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var aud: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var scimConfig: Cloudflare.AccessScimConfig2?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var allowedIdps: [String]?
        public var assertionAlg: Cloudflare.AccessApps.AppLauncherApplication.AssertionAlg?
        public var autoRedirectToIdentity: Bool?
        public var domain: String?
        public var name: String?
        public var sessionDuration: String?

        public init(
            type: String,
            aud: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            scimConfig: Cloudflare.AccessScimConfig2? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            allowedIdps: [String]? = nil,
            assertionAlg: Cloudflare.AccessApps.AppLauncherApplication.AssertionAlg? = nil,
            autoRedirectToIdentity: Bool? = nil,
            domain: String? = nil,
            name: String? = nil,
            sessionDuration: String? = nil
        ) {
            self.type = type
            self.aud = aud
            self.createdAt = createdAt
            self.id = id
            self.scimConfig = scimConfig
            self.updatedAt = updatedAt
            self.allowedIdps = allowedIdps
            self.assertionAlg = assertionAlg
            self.autoRedirectToIdentity = autoRedirectToIdentity
            self.domain = domain
            self.name = name
            self.sessionDuration = sessionDuration
        }
    }
}

extension Cloudflare.AccessApps {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeviceEnrollmentPermissionsApplication: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var aud: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var scimConfig: Cloudflare.AccessScimConfig2?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var allowedIdps: [String]?
        public var assertionAlg: Cloudflare.AccessApps.DeviceEnrollmentPermissionsApplication.AssertionAlg?
        public var autoRedirectToIdentity: Bool?
        public var domain: String?
        public var name: String?
        public var sessionDuration: String?

        public init(
            type: String,
            aud: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            scimConfig: Cloudflare.AccessScimConfig2? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            allowedIdps: [String]? = nil,
            assertionAlg: Cloudflare.AccessApps.DeviceEnrollmentPermissionsApplication.AssertionAlg? = nil,
            autoRedirectToIdentity: Bool? = nil,
            domain: String? = nil,
            name: String? = nil,
            sessionDuration: String? = nil
        ) {
            self.type = type
            self.aud = aud
            self.createdAt = createdAt
            self.id = id
            self.scimConfig = scimConfig
            self.updatedAt = updatedAt
            self.allowedIdps = allowedIdps
            self.assertionAlg = assertionAlg
            self.autoRedirectToIdentity = autoRedirectToIdentity
            self.domain = domain
            self.name = name
            self.sessionDuration = sessionDuration
        }
    }
}

extension Cloudflare.AccessApps {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrowserIsolationPermissionsApplication: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var aud: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var scimConfig: Cloudflare.AccessScimConfig2?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var allowedIdps: [String]?
        public var assertionAlg: Cloudflare.AccessApps.BrowserIsolationPermissionsApplication.AssertionAlg?
        public var autoRedirectToIdentity: Bool?
        public var domain: String?
        public var name: String?
        public var sessionDuration: String?

        public init(
            type: String,
            aud: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            scimConfig: Cloudflare.AccessScimConfig2? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            allowedIdps: [String]? = nil,
            assertionAlg: Cloudflare.AccessApps.BrowserIsolationPermissionsApplication.AssertionAlg? = nil,
            autoRedirectToIdentity: Bool? = nil,
            domain: String? = nil,
            name: String? = nil,
            sessionDuration: String? = nil
        ) {
            self.type = type
            self.aud = aud
            self.createdAt = createdAt
            self.id = id
            self.scimConfig = scimConfig
            self.updatedAt = updatedAt
            self.allowedIdps = allowedIdps
            self.assertionAlg = assertionAlg
            self.autoRedirectToIdentity = autoRedirectToIdentity
            self.domain = domain
            self.name = name
            self.sessionDuration = sessionDuration
        }
    }
}

extension Cloudflare.AccessApps {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BookmarkApplication: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public var type: String
        public var aud: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var scimConfig: Cloudflare.AccessScimConfig2?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var appLauncherVisible: Bool?
        public var assertionAlg: Cloudflare.AccessApps.BookmarkApplication.AssertionAlg?
        public var logoUrl: String?
        public var name: String?

        public init(
            domain: String,
            type: String,
            aud: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            scimConfig: Cloudflare.AccessScimConfig2? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            appLauncherVisible: Bool? = nil,
            assertionAlg: Cloudflare.AccessApps.BookmarkApplication.AssertionAlg? = nil,
            logoUrl: String? = nil,
            name: String? = nil
        ) {
            self.domain = domain
            self.type = type
            self.aud = aud
            self.createdAt = createdAt
            self.id = id
            self.scimConfig = scimConfig
            self.updatedAt = updatedAt
            self.appLauncherVisible = appLauncherVisible
            self.assertionAlg = assertionAlg
            self.logoUrl = logoUrl
            self.name = name
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TlsCertificatesAndHostnamesCustomTrustStoreResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.TlsCertificatesAndHostnamesCustomTrustStoreResponseCollection.Success
        public var resultInfo: Cloudflare.ResultInfo?
        public var result: [Cloudflare.TlsCertificatesAndHostnamesCustomTrustStore]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.ResultInfo? = nil, result: [Cloudflare.TlsCertificatesAndHostnamesCustomTrustStore]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.TlsCertificatesAndHostnamesCustomTrustStoreResponseCollection.Success,
            resultInfo: Cloudflare.ResultInfo?,
            result: [Cloudflare.TlsCertificatesAndHostnamesCustomTrustStore]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCustomTrustStoreResponseCollection.Success {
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

extension Cloudflare.TlsCertificatesAndHostnamesCustomTrustStoreResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
