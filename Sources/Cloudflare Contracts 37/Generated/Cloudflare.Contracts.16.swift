public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_13
public import Cloudflare_Types_6
public import Cloudflare_Types_7
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts37.Zones.Environments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PurgeCache: PurgeCache.Interface, Sendable {
        public protocol Interface {
            func create(
                zoneId: String,
                environmentId: String,
                _ request: CloudflareContracts37.Zones.Environments.PurgeCache.Request.CreateBody
            ) async throws(Cloudflare.Failure) -> Cloudflare.CachePurgeApiResponseSingleId
            func delete(zoneId: String, environmentId: String) async throws(Cloudflare.Failure) -> Cloudflare.CachePurgeApiResponseSingleId
        }
    }
}

extension CloudflareContracts37.Zones.Environments.PurgeCache: HTTP.Interface {}

extension CloudflareContracts37.Zones.Environments.PurgeCache.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "environments"
        \.environmentId
        "purge_cache"
        HTTP.Body.json(CloudflareContracts37.Zones.Environments.PurgeCache.Request.CreateBody.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CachePurgeApiResponseSingleId.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CachePurgeApiResponseSingleId.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.Environments.PurgeCache.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "environments"
        \.environmentId
        "purge_cache"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CachePurgeApiResponseSingleId.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CachePurgeApiResponseSingleId.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.Environments.PurgeCache {
    public enum Request {}
}

extension CloudflareContracts37.Zones.Environments.PurgeCache.Request {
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

extension CloudflareContracts37.Zones.Environments.PurgeCache.Request.CreateBody {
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

extension CloudflareContracts37.Zones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Environments: Environments.Interface, Sendable {
        public protocol Interface {
            var purgeCache: CloudflareContracts37.Zones.Environments.PurgeCache { get }
            func get(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.KaminoEnvironmentsResponse
            func create(zoneId: String, _ request: CloudflareContracts37.Zones.Environments.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.KaminoEnvironmentsResponse
            func replace(zoneId: String, _ request: CloudflareContracts37.Zones.Environments.Request.Replace) async throws(Cloudflare.Failure) -> Cloudflare.KaminoEnvironmentsResponse
            func update(zoneId: String, _ request: CloudflareContracts37.Zones.Environments.Request.Update) async throws(Cloudflare.Failure) -> Cloudflare.KaminoEnvironmentsResponse
            func delete(zoneId: String, environmentId: String) async throws(Cloudflare.Failure) -> Cloudflare.KaminoEnvironmentsResponse
            func invalidateCache(
                zoneId: String,
                environmentId: String,
                _ request: CloudflareContracts37.Zones.Environments.Request.InvalidateCacheBody
            ) async throws(Cloudflare.Failure) -> Cloudflare.CachePurgeApiResponseSingleId
            func rollback(zoneId: String, environmentId: String) async throws(Cloudflare.Failure) -> Cloudflare.KaminoEnvironmentsResponse
        }
    }
}

extension CloudflareContracts37.Zones.Environments: HTTP.Interface {}

extension CloudflareContracts37.Zones.Environments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "environments"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.KaminoEnvironmentsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.KaminoEnvironmentsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.Environments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "environments"
        HTTP.Body.json(CloudflareContracts37.Zones.Environments.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.KaminoEnvironmentsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.KaminoEnvironmentsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.Environments.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "environments"
        HTTP.Body.json(CloudflareContracts37.Zones.Environments.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.KaminoEnvironmentsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.KaminoEnvironmentsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.Environments.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/zones"
        \.zoneId
        "environments"
        HTTP.Body.json(CloudflareContracts37.Zones.Environments.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.KaminoEnvironmentsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.KaminoEnvironmentsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.Environments.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "environments"
        \.environmentId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.KaminoEnvironmentsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.KaminoEnvironmentsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.Environments.InvalidateCache: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "environments"
        \.environmentId
        "invalidate_cache"
        HTTP.Body.json(CloudflareContracts37.Zones.Environments.Request.InvalidateCacheBody.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CachePurgeApiResponseSingleId.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CachePurgeApiResponseSingleId.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.Environments.Rollback: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "environments"
        \.environmentId
        "rollback"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.KaminoEnvironmentsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.KaminoEnvironmentsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts37.Zones.Environments {
    public enum Request {}
}

extension CloudflareContracts37.Zones.Environments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var environments: [Cloudflare.KaminoEnvironment]

        public init(environments: [Cloudflare.KaminoEnvironment]) {
            self.environments = environments
        }
    }
}

extension CloudflareContracts37.Zones.Environments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var environments: [Cloudflare.KaminoEnvironment]

        public init(environments: [Cloudflare.KaminoEnvironment]) {
            self.environments = environments
        }
    }
}

extension CloudflareContracts37.Zones.Environments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var environments: [Cloudflare.KaminoEnvironment]

        public init(environments: [Cloudflare.KaminoEnvironment]) {
            self.environments = environments
        }
    }
}

extension CloudflareContracts37.Zones.Environments.Request {
    public enum InvalidateCacheBody: Hashable, Sendable, JSON.Coded {
        indirect case cachePurgeFlexPurgeByTags(Cloudflare.CachePurgeFlexPurgeByTags)
        indirect case cachePurgeFlexPurgeByHostnames(Cloudflare.CachePurgeFlexPurgeByHostnames)
        indirect case cachePurgeFlexPurgeByPrefixes(Cloudflare.CachePurgeFlexPurgeByPrefixes)
        indirect case cachePurgeEverything(Cloudflare.CachePurgeEverything)
        indirect case cachePurgeSingleFile(Cloudflare.CachePurgeSingleFile)
        indirect case cachePurgeSingleFileWithUrlAndHeaders(Cloudflare.CachePurgeSingleFileWithUrlAndHeaders)
        case other(JSON)
    }
}

extension CloudflareContracts37.Zones.Environments.Request.InvalidateCacheBody {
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
