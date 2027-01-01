public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_14
public import Cloudflare_Types_6
public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339

extension CloudflareContracts39.Zones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PurgeCache: PurgeCache.Interface, Sendable {
        public protocol Interface {
            func create(zoneId: String, _ request: CloudflareContracts39.Zones.PurgeCache.Request.CreateBody) async throws(Cloudflare.Failure) -> Cloudflare.CachePurgeApiResponseSingleId
            func delete(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.CachePurgeApiResponseSingleId
        }
    }
}

extension CloudflareContracts39.Zones.PurgeCache: HTTP.Interface {}

extension CloudflareContracts39.Zones.PurgeCache.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "purge_cache"
        HTTP.Body.json(CloudflareContracts39.Zones.PurgeCache.Request.CreateBody.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CachePurgeApiResponseSingleId.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CachePurgeApiResponseSingleId.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts39.Zones.PurgeCache.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "purge_cache"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CachePurgeApiResponseSingleId.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CachePurgeApiResponseSingleId.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts39.Zones.PurgeCache {
    public enum Request {}
}

extension CloudflareContracts39.Zones.PurgeCache.Request {
    public enum CreateBody: Hashable, Sendable, JSON.Coded {
        indirect case cachePurgeFlexPurgeByTags(Cloudflare.CachePurgeFlexPurgeByTags)
        indirect case cachePurgeFlexPurgeByHostnames(Cloudflare.CachePurgeFlexPurgeByHostnames)
        indirect case cachePurgeFlexPurgeByPrefixes(Cloudflare.CachePurgeFlexPurgeByPrefixes)
        indirect case cachePurgeEverything(Cloudflare.CachePurgeEverything)
        indirect case cachePurgeSingleFile(Cloudflare.CachePurgeSingleFile)
        indirect case cachePurgeSingleFileWithUrlAndHeaders(Cloudflare.CachePurgeSingleFileWithUrlAndHeaders)
        case other(JSON)
    }
}

extension CloudflareContracts39.Zones.PurgeCache.Request.CreateBody {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .cachePurgeFlexPurgeByTags(try Cloudflare.CachePurgeFlexPurgeByTags.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .cachePurgeFlexPurgeByHostnames(try Cloudflare.CachePurgeFlexPurgeByHostnames.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .cachePurgeFlexPurgeByPrefixes(try Cloudflare.CachePurgeFlexPurgeByPrefixes.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .cachePurgeEverything(try Cloudflare.CachePurgeEverything.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .cachePurgeSingleFile(try Cloudflare.CachePurgeSingleFile.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .cachePurgeSingleFileWithUrlAndHeaders(try Cloudflare.CachePurgeSingleFileWithUrlAndHeaders.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .cachePurgeFlexPurgeByTags(let value): try Cloudflare.CachePurgeFlexPurgeByTags.coder.json(value)
                case .cachePurgeFlexPurgeByHostnames(let value): try Cloudflare.CachePurgeFlexPurgeByHostnames.coder.json(value)
                case .cachePurgeFlexPurgeByPrefixes(let value): try Cloudflare.CachePurgeFlexPurgeByPrefixes.coder.json(value)
                case .cachePurgeEverything(let value): try Cloudflare.CachePurgeEverything.coder.json(value)
                case .cachePurgeSingleFile(let value): try Cloudflare.CachePurgeSingleFile.coder.json(value)
                case .cachePurgeSingleFileWithUrlAndHeaders(let value): try Cloudflare.CachePurgeSingleFileWithUrlAndHeaders.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts39.Zones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RateLimitAnalytics: RateLimitAnalytics.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String, _ query: CloudflareContracts39.Zones.RateLimitAnalytics.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.RlanalyticsRateLimitAnalytics
        }
    }
}

extension CloudflareContracts39.Zones.RateLimitAnalytics: HTTP.Interface {}

extension CloudflareContracts39.Zones.RateLimitAnalytics.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "rate_limit_analytics"
        HTTP.Query.form(CloudflareContracts39.Zones.RateLimitAnalytics.Request.GetQuery.self)
    }
}

extension CloudflareContracts39.Zones.RateLimitAnalytics {
    public enum Request {}
}

extension CloudflareContracts39.Zones.RateLimitAnalytics.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var timeDelta: Int64

        public init(since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, timeDelta: Int64) {
            self.since = since
            self.until = until
            self.timeDelta = timeDelta
        }
    }
}
