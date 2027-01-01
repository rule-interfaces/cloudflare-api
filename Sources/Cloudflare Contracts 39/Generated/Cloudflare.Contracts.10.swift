public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_5
public import Cloudflare_Types_7
public import Cloudflare_Types_9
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

extension CloudflareContracts39.Zones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Pagerules: Pagerules.Interface, Sendable {
        public protocol Interface {
            var settings: CloudflareContracts39.Zones.Pagerules.Settings { get }
            func list(zoneId: String, _ query: CloudflareContracts39.Zones.Pagerules.Request.ListQuery) async throws(Cloudflare.Failure) -> CloudflareContracts39.Zones.Pagerules.Reply.List
            func create(zoneId: String, _ request: CloudflareContracts39.Zones.Pagerules.Request.Create) async throws(Cloudflare.Failure) -> CloudflareContracts39.Zones.Pagerules.Reply.Create
            func get(zoneId: String, pageruleId: String) async throws(Cloudflare.Failure) -> CloudflareContracts39.Zones.Pagerules.Reply.Get
            func replace(
                zoneId: String,
                pageruleId: String,
                _ request: CloudflareContracts39.Zones.Pagerules.Request.Replace
            ) async throws(Cloudflare.Failure) -> CloudflareContracts39.Zones.Pagerules.Reply.Replace
            func update(
                zoneId: String,
                pageruleId: String,
                _ request: CloudflareContracts39.Zones.Pagerules.Request.Update
            ) async throws(Cloudflare.Failure) -> CloudflareContracts39.Zones.Pagerules.Reply.Update
            func delete(zoneId: String, pageruleId: String) async throws(Cloudflare.Failure) -> Cloudflare.ZonesApiResponseSingleId2
        }
    }
}

extension CloudflareContracts39.Zones.Pagerules: HTTP.Interface {}

extension CloudflareContracts39.Zones.Pagerules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "pagerules"
        HTTP.Query.form(CloudflareContracts39.Zones.Pagerules.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts39.Zones.Pagerules.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts39.Zones.Pagerules.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts39.Zones.Pagerules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "pagerules"
        HTTP.Body.json(CloudflareContracts39.Zones.Pagerules.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts39.Zones.Pagerules.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts39.Zones.Pagerules.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts39.Zones.Pagerules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/zones/{}/pagerules/settings")
        "client/v4/zones"
        \.zoneId
        "pagerules"
        \.pageruleId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts39.Zones.Pagerules.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts39.Zones.Pagerules.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts39.Zones.Pagerules.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "pagerules"
        \.pageruleId
        HTTP.Body.json(CloudflareContracts39.Zones.Pagerules.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts39.Zones.Pagerules.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts39.Zones.Pagerules.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts39.Zones.Pagerules.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/zones"
        \.zoneId
        "pagerules"
        \.pageruleId
        HTTP.Body.json(CloudflareContracts39.Zones.Pagerules.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts39.Zones.Pagerules.Reply.Update.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts39.Zones.Pagerules.Reply.Update.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts39.Zones.Pagerules.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "pagerules"
        \.pageruleId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.ZonesApiResponseSingleId2.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.ZonesApiResponseSingleId2.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts39.Zones.Pagerules {
    public enum Request {}
}

extension CloudflareContracts39.Zones.Pagerules.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var order: CloudflareContracts39.Zones.Pagerules.Request.ListQuery.Order?
        public var direction: CloudflareContracts39.Zones.Pagerules.Request.ListQuery.Direction?
        public var match: CloudflareContracts39.Zones.Pagerules.Request.ListQuery.Match?
        public var status: CloudflareContracts39.Zones.Pagerules.Request.ListQuery.Status?

        public init(
            order: CloudflareContracts39.Zones.Pagerules.Request.ListQuery.Order? = nil,
            direction: CloudflareContracts39.Zones.Pagerules.Request.ListQuery.Direction? = nil,
            match: CloudflareContracts39.Zones.Pagerules.Request.ListQuery.Match? = nil,
            status: CloudflareContracts39.Zones.Pagerules.Request.ListQuery.Status? = nil
        ) {
            self.order = order
            self.direction = direction
            self.match = match
            self.status = status
        }
    }
}

extension CloudflareContracts39.Zones.Pagerules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var actions: [CloudflareContracts39.Zones.Pagerules.Request.Create.Actions]
        public var targets: [Cloudflare.ZonesUrlTarget]
        public var priority: Int64?
        public var status: CloudflareContracts39.Zones.Pagerules.Request.Create.Status?

        public init(
            actions: [CloudflareContracts39.Zones.Pagerules.Request.Create.Actions],
            targets: [Cloudflare.ZonesUrlTarget],
            priority: Int64? = nil,
            status: CloudflareContracts39.Zones.Pagerules.Request.Create.Status? = nil
        ) {
            self.actions = actions
            self.targets = targets
            self.priority = priority
            self.status = status
        }
    }
}

extension CloudflareContracts39.Zones.Pagerules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var actions: [CloudflareContracts39.Zones.Pagerules.Request.Replace.Actions]
        public var targets: [Cloudflare.ZonesUrlTarget]
        public var priority: Int64?
        public var status: CloudflareContracts39.Zones.Pagerules.Request.Replace.Status?

        public init(
            actions: [CloudflareContracts39.Zones.Pagerules.Request.Replace.Actions],
            targets: [Cloudflare.ZonesUrlTarget],
            priority: Int64? = nil,
            status: CloudflareContracts39.Zones.Pagerules.Request.Replace.Status? = nil
        ) {
            self.actions = actions
            self.targets = targets
            self.priority = priority
            self.status = status
        }
    }
}

extension CloudflareContracts39.Zones.Pagerules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var actions: [CloudflareContracts39.Zones.Pagerules.Request.Update.Actions]?
        public var priority: Int64?
        public var status: CloudflareContracts39.Zones.Pagerules.Request.Update.Status?
        public var targets: [Cloudflare.ZonesUrlTarget]?

        public init(
            actions: [CloudflareContracts39.Zones.Pagerules.Request.Update.Actions]? = nil,
            priority: Int64? = nil,
            status: CloudflareContracts39.Zones.Pagerules.Request.Update.Status? = nil,
            targets: [Cloudflare.ZonesUrlTarget]? = nil
        ) {
            self.actions = actions
            self.priority = priority
            self.status = status
            self.targets = targets
        }
    }
}

extension CloudflareContracts39.Zones.Pagerules {
    public enum Reply {}
}

extension CloudflareContracts39.Zones.Pagerules.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts39.Zones.Pagerules.Reply.List.Success
        public var result: [Cloudflare.ZonesPageRule]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.ZonesPageRule]? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: CloudflareContracts39.Zones.Pagerules.Reply.List.Success, result: [Cloudflare.ZonesPageRule]?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts39.Zones.Pagerules.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts39.Zones.Pagerules.Reply.Create.Success
        public var result: Cloudflare.ZonesPageRule?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.ZonesPageRule? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: CloudflareContracts39.Zones.Pagerules.Reply.Create.Success, result: Cloudflare.ZonesPageRule?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts39.Zones.Pagerules.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts39.Zones.Pagerules.Reply.Get.Success
        public var result: Cloudflare.ZonesPageRule?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.ZonesPageRule? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: CloudflareContracts39.Zones.Pagerules.Reply.Get.Success, result: Cloudflare.ZonesPageRule?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts39.Zones.Pagerules.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts39.Zones.Pagerules.Reply.Replace.Success
        public var result: Cloudflare.ZonesPageRule?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.ZonesPageRule? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: CloudflareContracts39.Zones.Pagerules.Reply.Replace.Success, result: Cloudflare.ZonesPageRule?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts39.Zones.Pagerules.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts39.Zones.Pagerules.Reply.Update.Success
        public var result: Cloudflare.ZonesPageRule?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.ZonesPageRule? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: CloudflareContracts39.Zones.Pagerules.Reply.Update.Success, result: Cloudflare.ZonesPageRule?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts39.Zones.Pagerules.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension CloudflareContracts39.Zones.Pagerules.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts39.Zones.Pagerules.Request.ListQuery.Match {
    public var description: String { rawValue }
}

extension CloudflareContracts39.Zones.Pagerules.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension CloudflareContracts39.Zones.Pagerules.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case status
        case priority
    }
}

extension CloudflareContracts39.Zones.Pagerules.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts39.Zones.Pagerules.Request.ListQuery {
    public enum Match: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case any
        case all
    }
}

extension CloudflareContracts39.Zones.Pagerules.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case disabled
    }
}

extension CloudflareContracts39.Zones.Pagerules.Reply.List.Success {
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

extension CloudflareContracts39.Zones.Pagerules.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts39.Zones.Pagerules.Request.Create.Actions {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesAlwaysUseHttps(try Cloudflare.ZonesAlwaysUseHttps.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesAutomaticHttpsRewrites(try Cloudflare.ZonesAutomaticHttpsRewrites.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesBrowserCacheTtl(try Cloudflare.ZonesBrowserCacheTtl.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesBrowserCheck(try Cloudflare.ZonesBrowserCheck.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesBypassCacheOnCookie(try Cloudflare.ZonesBypassCacheOnCookie.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesCacheByDeviceType(try Cloudflare.ZonesCacheByDeviceType.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesCacheDeceptionArmor(try Cloudflare.ZonesCacheDeceptionArmor.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesCacheKeyFields(try Cloudflare.ZonesCacheKeyFields.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesCacheLevel(try Cloudflare.ZonesCacheLevel.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesCacheOnCookie(try Cloudflare.ZonesCacheOnCookie.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesCacheTtlByStatus(try Cloudflare.ZonesCacheTtlByStatus.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesDisableApps(try Cloudflare.ZonesDisableApps.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesDisablePerformance(try Cloudflare.ZonesDisablePerformance.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesDisableSecurity(try Cloudflare.ZonesDisableSecurity.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesDisableZaraz(try Cloudflare.ZonesDisableZaraz.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesEdgeCacheTtl(try Cloudflare.ZonesEdgeCacheTtl.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesEmailObfuscation(try Cloudflare.ZonesEmailObfuscation.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesExplicitCacheControl(try Cloudflare.ZonesExplicitCacheControl.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesForwardingUrl(try Cloudflare.ZonesForwardingUrl.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesHostHeaderOverride(try Cloudflare.ZonesHostHeaderOverride.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesIpGeolocation(try Cloudflare.ZonesIpGeolocation.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesMirage(try Cloudflare.ZonesMirage.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesOpportunisticEncryption(try Cloudflare.ZonesOpportunisticEncryption.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesOriginErrorPagePassThru(try Cloudflare.ZonesOriginErrorPagePassThru.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesPolish(try Cloudflare.ZonesPolish.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesResolveOverride(try Cloudflare.ZonesResolveOverride.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesRespectStrongEtag(try Cloudflare.ZonesRespectStrongEtag.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesResponseBuffering(try Cloudflare.ZonesResponseBuffering.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesRocketLoader(try Cloudflare.ZonesRocketLoader.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesSecurityLevel(try Cloudflare.ZonesSecurityLevel.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesSortQueryStringForCache(try Cloudflare.ZonesSortQueryStringForCache.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesSsl(try Cloudflare.ZonesSsl.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesTrueClientIpHeader(try Cloudflare.ZonesTrueClientIpHeader.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .zonesWaf(try Cloudflare.ZonesWaf.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .zonesAlwaysUseHttps(let value): try Cloudflare.ZonesAlwaysUseHttps.coder.json(value)
                case .zonesAutomaticHttpsRewrites(let value): try Cloudflare.ZonesAutomaticHttpsRewrites.coder.json(value)
                case .zonesBrowserCacheTtl(let value): try Cloudflare.ZonesBrowserCacheTtl.coder.json(value)
                case .zonesBrowserCheck(let value): try Cloudflare.ZonesBrowserCheck.coder.json(value)
                case .zonesBypassCacheOnCookie(let value): try Cloudflare.ZonesBypassCacheOnCookie.coder.json(value)
                case .zonesCacheByDeviceType(let value): try Cloudflare.ZonesCacheByDeviceType.coder.json(value)
                case .zonesCacheDeceptionArmor(let value): try Cloudflare.ZonesCacheDeceptionArmor.coder.json(value)
                case .zonesCacheKeyFields(let value): try Cloudflare.ZonesCacheKeyFields.coder.json(value)
                case .zonesCacheLevel(let value): try Cloudflare.ZonesCacheLevel.coder.json(value)
                case .zonesCacheOnCookie(let value): try Cloudflare.ZonesCacheOnCookie.coder.json(value)
                case .zonesCacheTtlByStatus(let value): try Cloudflare.ZonesCacheTtlByStatus.coder.json(value)
                case .zonesDisableApps(let value): try Cloudflare.ZonesDisableApps.coder.json(value)
                case .zonesDisablePerformance(let value): try Cloudflare.ZonesDisablePerformance.coder.json(value)
                case .zonesDisableSecurity(let value): try Cloudflare.ZonesDisableSecurity.coder.json(value)
                case .zonesDisableZaraz(let value): try Cloudflare.ZonesDisableZaraz.coder.json(value)
                case .zonesEdgeCacheTtl(let value): try Cloudflare.ZonesEdgeCacheTtl.coder.json(value)
                case .zonesEmailObfuscation(let value): try Cloudflare.ZonesEmailObfuscation.coder.json(value)
                case .zonesExplicitCacheControl(let value): try Cloudflare.ZonesExplicitCacheControl.coder.json(value)
                case .zonesForwardingUrl(let value): try Cloudflare.ZonesForwardingUrl.coder.json(value)
                case .zonesHostHeaderOverride(let value): try Cloudflare.ZonesHostHeaderOverride.coder.json(value)
                case .zonesIpGeolocation(let value): try Cloudflare.ZonesIpGeolocation.coder.json(value)
                case .zonesMirage(let value): try Cloudflare.ZonesMirage.coder.json(value)
                case .zonesOpportunisticEncryption(let value): try Cloudflare.ZonesOpportunisticEncryption.coder.json(value)
                case .zonesOriginErrorPagePassThru(let value): try Cloudflare.ZonesOriginErrorPagePassThru.coder.json(value)
                case .zonesPolish(let value): try Cloudflare.ZonesPolish.coder.json(value)
                case .zonesResolveOverride(let value): try Cloudflare.ZonesResolveOverride.coder.json(value)
                case .zonesRespectStrongEtag(let value): try Cloudflare.ZonesRespectStrongEtag.coder.json(value)
                case .zonesResponseBuffering(let value): try Cloudflare.ZonesResponseBuffering.coder.json(value)
                case .zonesRocketLoader(let value): try Cloudflare.ZonesRocketLoader.coder.json(value)
                case .zonesSecurityLevel(let value): try Cloudflare.ZonesSecurityLevel.coder.json(value)
                case .zonesSortQueryStringForCache(let value): try Cloudflare.ZonesSortQueryStringForCache.coder.json(value)
                case .zonesSsl(let value): try Cloudflare.ZonesSsl.coder.json(value)
                case .zonesTrueClientIpHeader(let value): try Cloudflare.ZonesTrueClientIpHeader.coder.json(value)
                case .zonesWaf(let value): try Cloudflare.ZonesWaf.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts39.Zones.Pagerules.Request.Create.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts39.Zones.Pagerules.Request.Create {
    public enum Actions: Hashable, Sendable, JSON.Coded {
        indirect case zonesAlwaysUseHttps(Cloudflare.ZonesAlwaysUseHttps)
        indirect case zonesAutomaticHttpsRewrites(Cloudflare.ZonesAutomaticHttpsRewrites)
        indirect case zonesBrowserCacheTtl(Cloudflare.ZonesBrowserCacheTtl)
        indirect case zonesBrowserCheck(Cloudflare.ZonesBrowserCheck)
        indirect case zonesBypassCacheOnCookie(Cloudflare.ZonesBypassCacheOnCookie)
        indirect case zonesCacheByDeviceType(Cloudflare.ZonesCacheByDeviceType)
        indirect case zonesCacheDeceptionArmor(Cloudflare.ZonesCacheDeceptionArmor)
        indirect case zonesCacheKeyFields(Cloudflare.ZonesCacheKeyFields)
        indirect case zonesCacheLevel(Cloudflare.ZonesCacheLevel)
        indirect case zonesCacheOnCookie(Cloudflare.ZonesCacheOnCookie)
        indirect case zonesCacheTtlByStatus(Cloudflare.ZonesCacheTtlByStatus)
        indirect case zonesDisableApps(Cloudflare.ZonesDisableApps)
        indirect case zonesDisablePerformance(Cloudflare.ZonesDisablePerformance)
        indirect case zonesDisableSecurity(Cloudflare.ZonesDisableSecurity)
        indirect case zonesDisableZaraz(Cloudflare.ZonesDisableZaraz)
        indirect case zonesEdgeCacheTtl(Cloudflare.ZonesEdgeCacheTtl)
        indirect case zonesEmailObfuscation(Cloudflare.ZonesEmailObfuscation)
        indirect case zonesExplicitCacheControl(Cloudflare.ZonesExplicitCacheControl)
        indirect case zonesForwardingUrl(Cloudflare.ZonesForwardingUrl)
        indirect case zonesHostHeaderOverride(Cloudflare.ZonesHostHeaderOverride)
        indirect case zonesIpGeolocation(Cloudflare.ZonesIpGeolocation)
        indirect case zonesMirage(Cloudflare.ZonesMirage)
        indirect case zonesOpportunisticEncryption(Cloudflare.ZonesOpportunisticEncryption)
        indirect case zonesOriginErrorPagePassThru(Cloudflare.ZonesOriginErrorPagePassThru)
        indirect case zonesPolish(Cloudflare.ZonesPolish)
        indirect case zonesResolveOverride(Cloudflare.ZonesResolveOverride)
        indirect case zonesRespectStrongEtag(Cloudflare.ZonesRespectStrongEtag)
        indirect case zonesResponseBuffering(Cloudflare.ZonesResponseBuffering)
        indirect case zonesRocketLoader(Cloudflare.ZonesRocketLoader)
        indirect case zonesSecurityLevel(Cloudflare.ZonesSecurityLevel)
        indirect case zonesSortQueryStringForCache(Cloudflare.ZonesSortQueryStringForCache)
        indirect case zonesSsl(Cloudflare.ZonesSsl)
        indirect case zonesTrueClientIpHeader(Cloudflare.ZonesTrueClientIpHeader)
        indirect case zonesWaf(Cloudflare.ZonesWaf)
        case other(JSON)
    }
}

extension CloudflareContracts39.Zones.Pagerules.Request.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case disabled
        case other(String)
    }
}

extension CloudflareContracts39.Zones.Pagerules.Reply.Create.Success {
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

extension CloudflareContracts39.Zones.Pagerules.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts39.Zones.Pagerules.Reply.Get.Success {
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

extension CloudflareContracts39.Zones.Pagerules.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts39.Zones.Pagerules.Request.Replace.Actions {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesAlwaysUseHttps(try Cloudflare.ZonesAlwaysUseHttps.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesAutomaticHttpsRewrites(try Cloudflare.ZonesAutomaticHttpsRewrites.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesBrowserCacheTtl(try Cloudflare.ZonesBrowserCacheTtl.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesBrowserCheck(try Cloudflare.ZonesBrowserCheck.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesBypassCacheOnCookie(try Cloudflare.ZonesBypassCacheOnCookie.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesCacheByDeviceType(try Cloudflare.ZonesCacheByDeviceType.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesCacheDeceptionArmor(try Cloudflare.ZonesCacheDeceptionArmor.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesCacheKeyFields(try Cloudflare.ZonesCacheKeyFields.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesCacheLevel(try Cloudflare.ZonesCacheLevel.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesCacheOnCookie(try Cloudflare.ZonesCacheOnCookie.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesCacheTtlByStatus(try Cloudflare.ZonesCacheTtlByStatus.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesDisableApps(try Cloudflare.ZonesDisableApps.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesDisablePerformance(try Cloudflare.ZonesDisablePerformance.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesDisableSecurity(try Cloudflare.ZonesDisableSecurity.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesDisableZaraz(try Cloudflare.ZonesDisableZaraz.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesEdgeCacheTtl(try Cloudflare.ZonesEdgeCacheTtl.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesEmailObfuscation(try Cloudflare.ZonesEmailObfuscation.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesExplicitCacheControl(try Cloudflare.ZonesExplicitCacheControl.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesForwardingUrl(try Cloudflare.ZonesForwardingUrl.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesHostHeaderOverride(try Cloudflare.ZonesHostHeaderOverride.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesIpGeolocation(try Cloudflare.ZonesIpGeolocation.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesMirage(try Cloudflare.ZonesMirage.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesOpportunisticEncryption(try Cloudflare.ZonesOpportunisticEncryption.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesOriginErrorPagePassThru(try Cloudflare.ZonesOriginErrorPagePassThru.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesPolish(try Cloudflare.ZonesPolish.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesResolveOverride(try Cloudflare.ZonesResolveOverride.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesRespectStrongEtag(try Cloudflare.ZonesRespectStrongEtag.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesResponseBuffering(try Cloudflare.ZonesResponseBuffering.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesRocketLoader(try Cloudflare.ZonesRocketLoader.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesSecurityLevel(try Cloudflare.ZonesSecurityLevel.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesSortQueryStringForCache(try Cloudflare.ZonesSortQueryStringForCache.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesSsl(try Cloudflare.ZonesSsl.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesTrueClientIpHeader(try Cloudflare.ZonesTrueClientIpHeader.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .zonesWaf(try Cloudflare.ZonesWaf.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .zonesAlwaysUseHttps(let value): try Cloudflare.ZonesAlwaysUseHttps.coder.json(value)
                case .zonesAutomaticHttpsRewrites(let value): try Cloudflare.ZonesAutomaticHttpsRewrites.coder.json(value)
                case .zonesBrowserCacheTtl(let value): try Cloudflare.ZonesBrowserCacheTtl.coder.json(value)
                case .zonesBrowserCheck(let value): try Cloudflare.ZonesBrowserCheck.coder.json(value)
                case .zonesBypassCacheOnCookie(let value): try Cloudflare.ZonesBypassCacheOnCookie.coder.json(value)
                case .zonesCacheByDeviceType(let value): try Cloudflare.ZonesCacheByDeviceType.coder.json(value)
                case .zonesCacheDeceptionArmor(let value): try Cloudflare.ZonesCacheDeceptionArmor.coder.json(value)
                case .zonesCacheKeyFields(let value): try Cloudflare.ZonesCacheKeyFields.coder.json(value)
                case .zonesCacheLevel(let value): try Cloudflare.ZonesCacheLevel.coder.json(value)
                case .zonesCacheOnCookie(let value): try Cloudflare.ZonesCacheOnCookie.coder.json(value)
                case .zonesCacheTtlByStatus(let value): try Cloudflare.ZonesCacheTtlByStatus.coder.json(value)
                case .zonesDisableApps(let value): try Cloudflare.ZonesDisableApps.coder.json(value)
                case .zonesDisablePerformance(let value): try Cloudflare.ZonesDisablePerformance.coder.json(value)
                case .zonesDisableSecurity(let value): try Cloudflare.ZonesDisableSecurity.coder.json(value)
                case .zonesDisableZaraz(let value): try Cloudflare.ZonesDisableZaraz.coder.json(value)
                case .zonesEdgeCacheTtl(let value): try Cloudflare.ZonesEdgeCacheTtl.coder.json(value)
                case .zonesEmailObfuscation(let value): try Cloudflare.ZonesEmailObfuscation.coder.json(value)
                case .zonesExplicitCacheControl(let value): try Cloudflare.ZonesExplicitCacheControl.coder.json(value)
                case .zonesForwardingUrl(let value): try Cloudflare.ZonesForwardingUrl.coder.json(value)
                case .zonesHostHeaderOverride(let value): try Cloudflare.ZonesHostHeaderOverride.coder.json(value)
                case .zonesIpGeolocation(let value): try Cloudflare.ZonesIpGeolocation.coder.json(value)
                case .zonesMirage(let value): try Cloudflare.ZonesMirage.coder.json(value)
                case .zonesOpportunisticEncryption(let value): try Cloudflare.ZonesOpportunisticEncryption.coder.json(value)
                case .zonesOriginErrorPagePassThru(let value): try Cloudflare.ZonesOriginErrorPagePassThru.coder.json(value)
                case .zonesPolish(let value): try Cloudflare.ZonesPolish.coder.json(value)
                case .zonesResolveOverride(let value): try Cloudflare.ZonesResolveOverride.coder.json(value)
                case .zonesRespectStrongEtag(let value): try Cloudflare.ZonesRespectStrongEtag.coder.json(value)
                case .zonesResponseBuffering(let value): try Cloudflare.ZonesResponseBuffering.coder.json(value)
                case .zonesRocketLoader(let value): try Cloudflare.ZonesRocketLoader.coder.json(value)
                case .zonesSecurityLevel(let value): try Cloudflare.ZonesSecurityLevel.coder.json(value)
                case .zonesSortQueryStringForCache(let value): try Cloudflare.ZonesSortQueryStringForCache.coder.json(value)
                case .zonesSsl(let value): try Cloudflare.ZonesSsl.coder.json(value)
                case .zonesTrueClientIpHeader(let value): try Cloudflare.ZonesTrueClientIpHeader.coder.json(value)
                case .zonesWaf(let value): try Cloudflare.ZonesWaf.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts39.Zones.Pagerules.Request.Replace.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts39.Zones.Pagerules.Request.Replace {
    public enum Actions: Hashable, Sendable, JSON.Coded {
        indirect case zonesAlwaysUseHttps(Cloudflare.ZonesAlwaysUseHttps)
        indirect case zonesAutomaticHttpsRewrites(Cloudflare.ZonesAutomaticHttpsRewrites)
        indirect case zonesBrowserCacheTtl(Cloudflare.ZonesBrowserCacheTtl)
        indirect case zonesBrowserCheck(Cloudflare.ZonesBrowserCheck)
        indirect case zonesBypassCacheOnCookie(Cloudflare.ZonesBypassCacheOnCookie)
        indirect case zonesCacheByDeviceType(Cloudflare.ZonesCacheByDeviceType)
        indirect case zonesCacheDeceptionArmor(Cloudflare.ZonesCacheDeceptionArmor)
        indirect case zonesCacheKeyFields(Cloudflare.ZonesCacheKeyFields)
        indirect case zonesCacheLevel(Cloudflare.ZonesCacheLevel)
        indirect case zonesCacheOnCookie(Cloudflare.ZonesCacheOnCookie)
        indirect case zonesCacheTtlByStatus(Cloudflare.ZonesCacheTtlByStatus)
        indirect case zonesDisableApps(Cloudflare.ZonesDisableApps)
        indirect case zonesDisablePerformance(Cloudflare.ZonesDisablePerformance)
        indirect case zonesDisableSecurity(Cloudflare.ZonesDisableSecurity)
        indirect case zonesDisableZaraz(Cloudflare.ZonesDisableZaraz)
        indirect case zonesEdgeCacheTtl(Cloudflare.ZonesEdgeCacheTtl)
        indirect case zonesEmailObfuscation(Cloudflare.ZonesEmailObfuscation)
        indirect case zonesExplicitCacheControl(Cloudflare.ZonesExplicitCacheControl)
        indirect case zonesForwardingUrl(Cloudflare.ZonesForwardingUrl)
        indirect case zonesHostHeaderOverride(Cloudflare.ZonesHostHeaderOverride)
        indirect case zonesIpGeolocation(Cloudflare.ZonesIpGeolocation)
        indirect case zonesMirage(Cloudflare.ZonesMirage)
        indirect case zonesOpportunisticEncryption(Cloudflare.ZonesOpportunisticEncryption)
        indirect case zonesOriginErrorPagePassThru(Cloudflare.ZonesOriginErrorPagePassThru)
        indirect case zonesPolish(Cloudflare.ZonesPolish)
        indirect case zonesResolveOverride(Cloudflare.ZonesResolveOverride)
        indirect case zonesRespectStrongEtag(Cloudflare.ZonesRespectStrongEtag)
        indirect case zonesResponseBuffering(Cloudflare.ZonesResponseBuffering)
        indirect case zonesRocketLoader(Cloudflare.ZonesRocketLoader)
        indirect case zonesSecurityLevel(Cloudflare.ZonesSecurityLevel)
        indirect case zonesSortQueryStringForCache(Cloudflare.ZonesSortQueryStringForCache)
        indirect case zonesSsl(Cloudflare.ZonesSsl)
        indirect case zonesTrueClientIpHeader(Cloudflare.ZonesTrueClientIpHeader)
        indirect case zonesWaf(Cloudflare.ZonesWaf)
        case other(JSON)
    }
}

extension CloudflareContracts39.Zones.Pagerules.Request.Replace {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case disabled
        case other(String)
    }
}

extension CloudflareContracts39.Zones.Pagerules.Reply.Replace.Success {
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

extension CloudflareContracts39.Zones.Pagerules.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts39.Zones.Pagerules.Request.Update.Actions {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesAlwaysUseHttps(try Cloudflare.ZonesAlwaysUseHttps.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesAutomaticHttpsRewrites(try Cloudflare.ZonesAutomaticHttpsRewrites.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesBrowserCacheTtl(try Cloudflare.ZonesBrowserCacheTtl.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesBrowserCheck(try Cloudflare.ZonesBrowserCheck.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesBypassCacheOnCookie(try Cloudflare.ZonesBypassCacheOnCookie.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesCacheByDeviceType(try Cloudflare.ZonesCacheByDeviceType.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesCacheDeceptionArmor(try Cloudflare.ZonesCacheDeceptionArmor.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesCacheKeyFields(try Cloudflare.ZonesCacheKeyFields.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesCacheLevel(try Cloudflare.ZonesCacheLevel.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesCacheOnCookie(try Cloudflare.ZonesCacheOnCookie.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesCacheTtlByStatus(try Cloudflare.ZonesCacheTtlByStatus.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesDisableApps(try Cloudflare.ZonesDisableApps.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesDisablePerformance(try Cloudflare.ZonesDisablePerformance.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesDisableSecurity(try Cloudflare.ZonesDisableSecurity.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesDisableZaraz(try Cloudflare.ZonesDisableZaraz.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesEdgeCacheTtl(try Cloudflare.ZonesEdgeCacheTtl.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesEmailObfuscation(try Cloudflare.ZonesEmailObfuscation.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesExplicitCacheControl(try Cloudflare.ZonesExplicitCacheControl.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesForwardingUrl(try Cloudflare.ZonesForwardingUrl.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesHostHeaderOverride(try Cloudflare.ZonesHostHeaderOverride.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesIpGeolocation(try Cloudflare.ZonesIpGeolocation.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesMirage(try Cloudflare.ZonesMirage.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesOpportunisticEncryption(try Cloudflare.ZonesOpportunisticEncryption.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesOriginErrorPagePassThru(try Cloudflare.ZonesOriginErrorPagePassThru.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesPolish(try Cloudflare.ZonesPolish.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesResolveOverride(try Cloudflare.ZonesResolveOverride.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesRespectStrongEtag(try Cloudflare.ZonesRespectStrongEtag.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesResponseBuffering(try Cloudflare.ZonesResponseBuffering.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesRocketLoader(try Cloudflare.ZonesRocketLoader.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesSecurityLevel(try Cloudflare.ZonesSecurityLevel.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesSortQueryStringForCache(try Cloudflare.ZonesSortQueryStringForCache.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesSsl(try Cloudflare.ZonesSsl.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .zonesTrueClientIpHeader(try Cloudflare.ZonesTrueClientIpHeader.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .zonesWaf(try Cloudflare.ZonesWaf.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .zonesAlwaysUseHttps(let value): try Cloudflare.ZonesAlwaysUseHttps.coder.json(value)
                case .zonesAutomaticHttpsRewrites(let value): try Cloudflare.ZonesAutomaticHttpsRewrites.coder.json(value)
                case .zonesBrowserCacheTtl(let value): try Cloudflare.ZonesBrowserCacheTtl.coder.json(value)
                case .zonesBrowserCheck(let value): try Cloudflare.ZonesBrowserCheck.coder.json(value)
                case .zonesBypassCacheOnCookie(let value): try Cloudflare.ZonesBypassCacheOnCookie.coder.json(value)
                case .zonesCacheByDeviceType(let value): try Cloudflare.ZonesCacheByDeviceType.coder.json(value)
                case .zonesCacheDeceptionArmor(let value): try Cloudflare.ZonesCacheDeceptionArmor.coder.json(value)
                case .zonesCacheKeyFields(let value): try Cloudflare.ZonesCacheKeyFields.coder.json(value)
                case .zonesCacheLevel(let value): try Cloudflare.ZonesCacheLevel.coder.json(value)
                case .zonesCacheOnCookie(let value): try Cloudflare.ZonesCacheOnCookie.coder.json(value)
                case .zonesCacheTtlByStatus(let value): try Cloudflare.ZonesCacheTtlByStatus.coder.json(value)
                case .zonesDisableApps(let value): try Cloudflare.ZonesDisableApps.coder.json(value)
                case .zonesDisablePerformance(let value): try Cloudflare.ZonesDisablePerformance.coder.json(value)
                case .zonesDisableSecurity(let value): try Cloudflare.ZonesDisableSecurity.coder.json(value)
                case .zonesDisableZaraz(let value): try Cloudflare.ZonesDisableZaraz.coder.json(value)
                case .zonesEdgeCacheTtl(let value): try Cloudflare.ZonesEdgeCacheTtl.coder.json(value)
                case .zonesEmailObfuscation(let value): try Cloudflare.ZonesEmailObfuscation.coder.json(value)
                case .zonesExplicitCacheControl(let value): try Cloudflare.ZonesExplicitCacheControl.coder.json(value)
                case .zonesForwardingUrl(let value): try Cloudflare.ZonesForwardingUrl.coder.json(value)
                case .zonesHostHeaderOverride(let value): try Cloudflare.ZonesHostHeaderOverride.coder.json(value)
                case .zonesIpGeolocation(let value): try Cloudflare.ZonesIpGeolocation.coder.json(value)
                case .zonesMirage(let value): try Cloudflare.ZonesMirage.coder.json(value)
                case .zonesOpportunisticEncryption(let value): try Cloudflare.ZonesOpportunisticEncryption.coder.json(value)
                case .zonesOriginErrorPagePassThru(let value): try Cloudflare.ZonesOriginErrorPagePassThru.coder.json(value)
                case .zonesPolish(let value): try Cloudflare.ZonesPolish.coder.json(value)
                case .zonesResolveOverride(let value): try Cloudflare.ZonesResolveOverride.coder.json(value)
                case .zonesRespectStrongEtag(let value): try Cloudflare.ZonesRespectStrongEtag.coder.json(value)
                case .zonesResponseBuffering(let value): try Cloudflare.ZonesResponseBuffering.coder.json(value)
                case .zonesRocketLoader(let value): try Cloudflare.ZonesRocketLoader.coder.json(value)
                case .zonesSecurityLevel(let value): try Cloudflare.ZonesSecurityLevel.coder.json(value)
                case .zonesSortQueryStringForCache(let value): try Cloudflare.ZonesSortQueryStringForCache.coder.json(value)
                case .zonesSsl(let value): try Cloudflare.ZonesSsl.coder.json(value)
                case .zonesTrueClientIpHeader(let value): try Cloudflare.ZonesTrueClientIpHeader.coder.json(value)
                case .zonesWaf(let value): try Cloudflare.ZonesWaf.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts39.Zones.Pagerules.Request.Update.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts39.Zones.Pagerules.Request.Update {
    public enum Actions: Hashable, Sendable, JSON.Coded {
        indirect case zonesAlwaysUseHttps(Cloudflare.ZonesAlwaysUseHttps)
        indirect case zonesAutomaticHttpsRewrites(Cloudflare.ZonesAutomaticHttpsRewrites)
        indirect case zonesBrowserCacheTtl(Cloudflare.ZonesBrowserCacheTtl)
        indirect case zonesBrowserCheck(Cloudflare.ZonesBrowserCheck)
        indirect case zonesBypassCacheOnCookie(Cloudflare.ZonesBypassCacheOnCookie)
        indirect case zonesCacheByDeviceType(Cloudflare.ZonesCacheByDeviceType)
        indirect case zonesCacheDeceptionArmor(Cloudflare.ZonesCacheDeceptionArmor)
        indirect case zonesCacheKeyFields(Cloudflare.ZonesCacheKeyFields)
        indirect case zonesCacheLevel(Cloudflare.ZonesCacheLevel)
        indirect case zonesCacheOnCookie(Cloudflare.ZonesCacheOnCookie)
        indirect case zonesCacheTtlByStatus(Cloudflare.ZonesCacheTtlByStatus)
        indirect case zonesDisableApps(Cloudflare.ZonesDisableApps)
        indirect case zonesDisablePerformance(Cloudflare.ZonesDisablePerformance)
        indirect case zonesDisableSecurity(Cloudflare.ZonesDisableSecurity)
        indirect case zonesDisableZaraz(Cloudflare.ZonesDisableZaraz)
        indirect case zonesEdgeCacheTtl(Cloudflare.ZonesEdgeCacheTtl)
        indirect case zonesEmailObfuscation(Cloudflare.ZonesEmailObfuscation)
        indirect case zonesExplicitCacheControl(Cloudflare.ZonesExplicitCacheControl)
        indirect case zonesForwardingUrl(Cloudflare.ZonesForwardingUrl)
        indirect case zonesHostHeaderOverride(Cloudflare.ZonesHostHeaderOverride)
        indirect case zonesIpGeolocation(Cloudflare.ZonesIpGeolocation)
        indirect case zonesMirage(Cloudflare.ZonesMirage)
        indirect case zonesOpportunisticEncryption(Cloudflare.ZonesOpportunisticEncryption)
        indirect case zonesOriginErrorPagePassThru(Cloudflare.ZonesOriginErrorPagePassThru)
        indirect case zonesPolish(Cloudflare.ZonesPolish)
        indirect case zonesResolveOverride(Cloudflare.ZonesResolveOverride)
        indirect case zonesRespectStrongEtag(Cloudflare.ZonesRespectStrongEtag)
        indirect case zonesResponseBuffering(Cloudflare.ZonesResponseBuffering)
        indirect case zonesRocketLoader(Cloudflare.ZonesRocketLoader)
        indirect case zonesSecurityLevel(Cloudflare.ZonesSecurityLevel)
        indirect case zonesSortQueryStringForCache(Cloudflare.ZonesSortQueryStringForCache)
        indirect case zonesSsl(Cloudflare.ZonesSsl)
        indirect case zonesTrueClientIpHeader(Cloudflare.ZonesTrueClientIpHeader)
        indirect case zonesWaf(Cloudflare.ZonesWaf)
        case other(JSON)
    }
}

extension CloudflareContracts39.Zones.Pagerules.Request.Update {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case disabled
        case other(String)
    }
}

extension CloudflareContracts39.Zones.Pagerules.Reply.Update.Success {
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

extension CloudflareContracts39.Zones.Pagerules.Reply.Update {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
