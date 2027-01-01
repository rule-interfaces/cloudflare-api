public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Coder
public import Domain
public import IETF_RFC_4291
public import IETF_RFC_791
public import JSON
import JSON_Domain
import JSON_IETF_RFC_4291
import JSON_IETF_RFC_791
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsRecordsDnsRecordBatchPut: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var comment: String?
        public var name: String?
        public var proxied: Bool?
        public var settings: Cloudflare.DnsRecordsDnsRecordBatchPut.Settings?
        public var tags: [String]?
        public var ttl: Cloudflare.DnsRecordsTtl?
        public var content: Cloudflare.DnsRecordsDnsRecordBatchPut.Content?
        public var privateRouting: Bool?
        public var type: Cloudflare.DnsRecordsDnsRecordBatchPut.TypeValue?
        public var priority: Int64?
        public var data: Cloudflare.DnsRecordsDnsRecordBatchPut.Data?

        public init(
            id: String,
            comment: String? = nil,
            name: String? = nil,
            proxied: Bool? = nil,
            settings: Cloudflare.DnsRecordsDnsRecordBatchPut.Settings? = nil,
            tags: [String]? = nil,
            ttl: Cloudflare.DnsRecordsTtl? = nil,
            content: Cloudflare.DnsRecordsDnsRecordBatchPut.Content? = nil,
            privateRouting: Bool? = nil,
            type: Cloudflare.DnsRecordsDnsRecordBatchPut.TypeValue? = nil,
            priority: Int64? = nil,
            data: Cloudflare.DnsRecordsDnsRecordBatchPut.Data? = nil
        ) {
            self.id = id
            self.comment = comment
            self.name = name
            self.proxied = proxied
            self.settings = settings
            self.tags = tags
            self.ttl = ttl
            self.content = content
            self.privateRouting = privateRouting
            self.type = type
            self.priority = priority
            self.data = data
        }
    }
}

extension Cloudflare.DnsRecordsDnsRecordBatchPut.Settings {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .dnsRecordsSettings(try Cloudflare.DnsRecordsSettings.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .flattenCname(try Cloudflare.DnsRecordsDnsRecordBatchPut.Settings.FlattenCname.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .dnsRecordsSettings(let value): try Cloudflare.DnsRecordsSettings.coder.json(value)
                case .flattenCname(let value): try Cloudflare.DnsRecordsDnsRecordBatchPut.Settings.FlattenCname.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.DnsRecordsDnsRecordBatchPut.Settings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlattenCname: Hashable, Sendable, JSON.Coded {
        public var ipv4Only: Bool?
        public var ipv6Only: Bool?
        public var flattenCname: Bool?

        public init(ipv4Only: Bool? = nil, ipv6Only: Bool? = nil, flattenCname: Bool? = nil) {
            self.ipv4Only = ipv4Only
            self.ipv6Only = ipv6Only
            self.flattenCname = flattenCname
        }
    }
}

extension Cloudflare.DnsRecordsDnsRecordBatchPut.Content {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .ipv4(try Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>.coder.parse(json: json))
                    } catch {}
                }
                if json.isString {
                    do throws(JSON.Error) {
                        return .ipv6(try Coder::Coder.Text<IETF.RFC.`4291`.IPv6.Address>.coder.parse(json: json))
                    } catch {}
                }
                if json.isString {
                    do throws(JSON.Error) {
                        return .text(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString {
                    do throws(JSON.Error) {
                        return .hostname(try Coder::Coder.Text<Domain::Domain>.coder.parse(json: json))
                    } catch {}
                }
                if json.isString {
                    do throws(JSON.Error) {
                        return .text2(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString {
                    do throws(JSON.Error) {
                        return .text3(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString {
                    do throws(JSON.Error) {
                        return .text4(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString {
                    do throws(JSON.Error) {
                        return .text5(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .text6(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .ipv4(let value): try Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>.coder.json(value)
                case .ipv6(let value): try Coder::Coder.Text<IETF.RFC.`4291`.IPv6.Address>.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .hostname(let value): try Coder::Coder.Text<Domain::Domain>.coder.json(value)
                case .text2(let value): try String.coder.json(value)
                case .text3(let value): try String.coder.json(value)
                case .text4(let value): try String.coder.json(value)
                case .text5(let value): try String.coder.json(value)
                case .text6(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.DnsRecordsDnsRecordBatchPut.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "A": .a
            case "AAAA": .aaaa
            case "CNAME": .cname
            case "MX": .mx
            case "NS": .ns
            case "OPENPGPKEY": .openpgpkey
            case "PTR": .ptr
            case "TXT": .txt
            case "CAA": .caa
            case "CERT": .cert
            case "DNSKEY": .dnskey
            case "DS": .ds
            case "HTTPS": .https
            case "LOC": .loc
            case "NAPTR": .naptr
            case "SMIMEA": .smimea
            case "SRV": .srv
            case "SSHFP": .sshfp
            case "SVCB": .svcb
            case "TLSA": .tlsa
            case "URI": .uri
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .a: "A"
        case .aaaa: "AAAA"
        case .cname: "CNAME"
        case .mx: "MX"
        case .ns: "NS"
        case .openpgpkey: "OPENPGPKEY"
        case .ptr: "PTR"
        case .txt: "TXT"
        case .caa: "CAA"
        case .cert: "CERT"
        case .dnskey: "DNSKEY"
        case .ds: "DS"
        case .https: "HTTPS"
        case .loc: "LOC"
        case .naptr: "NAPTR"
        case .smimea: "SMIMEA"
        case .srv: "SRV"
        case .sshfp: "SSHFP"
        case .svcb: "SVCB"
        case .tlsa: "TLSA"
        case .uri: "URI"
        case .other(let value): value
        }
    }
}

extension Cloudflare.DnsRecordsDnsRecordBatchPut.Data.Altitude.LatDirection {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "N": .n
            case "S": .s
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .n: "N"
        case .s: "S"
        case .other(let value): value
        }
    }
}

extension Cloudflare.DnsRecordsDnsRecordBatchPut.Data.Altitude.LongDirection {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "E": .e
            case "W": .w
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .e: "E"
        case .w: "W"
        case .other(let value): value
        }
    }
}

extension Cloudflare.DnsRecordsDnsRecordBatchPut.Data.Altitude {
    public enum LatDirection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case n
        case s
        case other(String)
    }
}

extension Cloudflare.DnsRecordsDnsRecordBatchPut.Data.Altitude {
    public enum LongDirection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case e
        case w
        case other(String)
    }
}

extension Cloudflare.DnsRecordsDnsRecordBatchPut.Data {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .tag(try Cloudflare.DnsRecordsDnsRecordBatchPut.Data.Tag.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .object(try Cloudflare.DnsRecordsDnsRecordBatchPut.Data.Object.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .`protocol`(try Cloudflare.DnsRecordsDnsRecordBatchPut.Data.ProtocolValue.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .digest(try Cloudflare.DnsRecordsDnsRecordBatchPut.Data.Digest.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .data(try Cloudflare.Data.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .altitude(try Cloudflare.DnsRecordsDnsRecordBatchPut.Data.Altitude.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .order(try Cloudflare.DnsRecordsDnsRecordBatchPut.Data.Order.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .data2(try Cloudflare.Data2.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .port(try Cloudflare.DnsRecordsDnsRecordBatchPut.Data.Port.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .fingerprint(try Cloudflare.DnsRecordsDnsRecordBatchPut.Data.Fingerprint.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .object2(try Cloudflare.DnsRecordsDnsRecordBatchPut.Data.Object2.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .tag(let value): try Cloudflare.DnsRecordsDnsRecordBatchPut.Data.Tag.coder.json(value)
                case .object(let value): try Cloudflare.DnsRecordsDnsRecordBatchPut.Data.Object.coder.json(value)
                case .`protocol`(let value): try Cloudflare.DnsRecordsDnsRecordBatchPut.Data.ProtocolValue.coder.json(value)
                case .digest(let value): try Cloudflare.DnsRecordsDnsRecordBatchPut.Data.Digest.coder.json(value)
                case .data(let value): try Cloudflare.Data.coder.json(value)
                case .altitude(let value): try Cloudflare.DnsRecordsDnsRecordBatchPut.Data.Altitude.coder.json(value)
                case .order(let value): try Cloudflare.DnsRecordsDnsRecordBatchPut.Data.Order.coder.json(value)
                case .data2(let value): try Cloudflare.Data2.coder.json(value)
                case .port(let value): try Cloudflare.DnsRecordsDnsRecordBatchPut.Data.Port.coder.json(value)
                case .fingerprint(let value): try Cloudflare.DnsRecordsDnsRecordBatchPut.Data.Fingerprint.coder.json(value)
                case .object2(let value): try Cloudflare.DnsRecordsDnsRecordBatchPut.Data.Object2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.DnsRecordsDnsRecordBatchPut.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tag: Hashable, Sendable, JSON.Coded {
        public var flags: Int64?
        public var tag: String?
        public var value: String?

        public init(flags: Int64? = nil, tag: String? = nil, value: String? = nil) {
            self.flags = flags
            self.tag = tag
            self.value = value
        }
    }
}

extension Cloudflare.DnsRecordsDnsRecordBatchPut.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var algorithm: Int64?
        public var certificate: String?
        public var keyTag: Int64?
        public var type: Int64?

        public init(algorithm: Int64? = nil, certificate: String? = nil, keyTag: Int64? = nil, type: Int64? = nil) {
            self.algorithm = algorithm
            self.certificate = certificate
            self.keyTag = keyTag
            self.type = type
        }
    }
}

extension Cloudflare.DnsRecordsDnsRecordBatchPut.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProtocolValue: Hashable, Sendable, JSON.Coded {
        public var algorithm: Int64?
        public var flags: Int64?
        public var `protocol`: Int64?
        public var publicKey: String?

        public init(algorithm: Int64? = nil, flags: Int64? = nil, protocol: Int64? = nil, publicKey: String? = nil) {
            self.algorithm = algorithm
            self.flags = flags
            self.`protocol` = `protocol`
            self.publicKey = publicKey
        }
    }
}

extension Cloudflare.DnsRecordsDnsRecordBatchPut.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Digest: Hashable, Sendable, JSON.Coded {
        public var algorithm: Int64?
        public var digest: String?
        public var digestType: Int64?
        public var keyTag: Int64?

        public init(algorithm: Int64? = nil, digest: String? = nil, digestType: Int64? = nil, keyTag: Int64? = nil) {
            self.algorithm = algorithm
            self.digest = digest
            self.digestType = digestType
            self.keyTag = keyTag
        }
    }
}

extension Cloudflare.DnsRecordsDnsRecordBatchPut.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Altitude: Hashable, Sendable, JSON.Coded {
        public var altitude: Double?
        public var latDegrees: Int64?
        public var latDirection: Cloudflare.DnsRecordsDnsRecordBatchPut.Data.Altitude.LatDirection?
        public var latMinutes: Int64?
        public var latSeconds: Double?
        public var longDegrees: Int64?
        public var longDirection: Cloudflare.DnsRecordsDnsRecordBatchPut.Data.Altitude.LongDirection?
        public var longMinutes: Int64?
        public var longSeconds: Double?
        public var precisionHorz: Double?
        public var precisionVert: Double?
        public var size: Int64?

        public init(
            altitude: Double? = nil,
            latDegrees: Int64? = nil,
            latDirection: Cloudflare.DnsRecordsDnsRecordBatchPut.Data.Altitude.LatDirection? = nil,
            latMinutes: Int64? = nil,
            latSeconds: Double? = nil,
            longDegrees: Int64? = nil,
            longDirection: Cloudflare.DnsRecordsDnsRecordBatchPut.Data.Altitude.LongDirection? = nil,
            longMinutes: Int64? = nil,
            longSeconds: Double? = nil,
            precisionHorz: Double? = nil,
            precisionVert: Double? = nil,
            size: Int64? = nil
        ) {
            self.altitude = altitude
            self.latDegrees = latDegrees
            self.latDirection = latDirection
            self.latMinutes = latMinutes
            self.latSeconds = latSeconds
            self.longDegrees = longDegrees
            self.longDirection = longDirection
            self.longMinutes = longMinutes
            self.longSeconds = longSeconds
            self.precisionHorz = precisionHorz
            self.precisionVert = precisionVert
            self.size = size
        }
    }
}

extension Cloudflare.DnsRecordsDnsRecordBatchPut.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Order: Hashable, Sendable, JSON.Coded {
        public var flags: String?
        public var order: Int64?
        public var preference: Int64?
        public var regex: String?
        public var replacement: String?
        public var service: String?

        public init(flags: String? = nil, order: Int64? = nil, preference: Int64? = nil, regex: String? = nil, replacement: String? = nil, service: String? = nil) {
            self.flags = flags
            self.order = order
            self.preference = preference
            self.regex = regex
            self.replacement = replacement
            self.service = service
        }
    }
}

extension Cloudflare.DnsRecordsDnsRecordBatchPut.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Port: Hashable, Sendable, JSON.Coded {
        public var port: Int64?
        public var priority: Int64?
        public var target: Coder::Coder.Text<Domain::Domain>?
        public var weight: Int64?

        public init(port: Int64? = nil, priority: Int64? = nil, target: Coder::Coder.Text<Domain::Domain>? = nil, weight: Int64? = nil) {
            self.port = port
            self.priority = priority
            self.target = target
            self.weight = weight
        }
    }
}

extension Cloudflare.DnsRecordsDnsRecordBatchPut.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Fingerprint: Hashable, Sendable, JSON.Coded {
        public var algorithm: Int64?
        public var fingerprint: String?
        public var type: Int64?

        public init(algorithm: Int64? = nil, fingerprint: String? = nil, type: Int64? = nil) {
            self.algorithm = algorithm
            self.fingerprint = fingerprint
            self.type = type
        }
    }
}

extension Cloudflare.DnsRecordsDnsRecordBatchPut.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object2: Hashable, Sendable, JSON.Coded {
        public var target: String?
        public var weight: Int64?

        public init(target: String? = nil, weight: Int64? = nil) {
            self.target = target
            self.weight = weight
        }
    }
}

extension Cloudflare.DnsRecordsDnsRecordBatchPut {
    public enum Settings: Hashable, Sendable, JSON.Coded {
        indirect case dnsRecordsSettings(Cloudflare.DnsRecordsSettings)
        indirect case flattenCname(Cloudflare.DnsRecordsDnsRecordBatchPut.Settings.FlattenCname)
        case other(JSON)
    }
}

extension Cloudflare.DnsRecordsDnsRecordBatchPut {
    public enum Content: Hashable, Sendable, JSON.Coded {
        indirect case ipv4(Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>)
        indirect case ipv6(Coder::Coder.Text<IETF.RFC.`4291`.IPv6.Address>)
        indirect case text(String)
        indirect case hostname(Coder::Coder.Text<Domain::Domain>)
        indirect case text2(String)
        indirect case text3(String)
        indirect case text4(String)
        indirect case text5(String)
        indirect case text6(String)
        case other(JSON)
    }
}

extension Cloudflare.DnsRecordsDnsRecordBatchPut {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case a
        case aaaa
        case cname
        case mx
        case ns
        case openpgpkey
        case ptr
        case txt
        case caa
        case cert
        case dnskey
        case ds
        case https
        case loc
        case naptr
        case smimea
        case srv
        case sshfp
        case svcb
        case tlsa
        case uri
        case other(String)
    }
}

extension Cloudflare.DnsRecordsDnsRecordBatchPut {
    public enum Data: Hashable, Sendable, JSON.Coded {
        indirect case tag(Cloudflare.DnsRecordsDnsRecordBatchPut.Data.Tag)
        indirect case object(Cloudflare.DnsRecordsDnsRecordBatchPut.Data.Object)
        indirect case `protocol`(Cloudflare.DnsRecordsDnsRecordBatchPut.Data.ProtocolValue)
        indirect case digest(Cloudflare.DnsRecordsDnsRecordBatchPut.Data.Digest)
        indirect case data(Cloudflare.Data)
        indirect case altitude(Cloudflare.DnsRecordsDnsRecordBatchPut.Data.Altitude)
        indirect case order(Cloudflare.DnsRecordsDnsRecordBatchPut.Data.Order)
        indirect case data2(Cloudflare.Data2)
        indirect case port(Cloudflare.DnsRecordsDnsRecordBatchPut.Data.Port)
        indirect case fingerprint(Cloudflare.DnsRecordsDnsRecordBatchPut.Data.Fingerprint)
        indirect case object2(Cloudflare.DnsRecordsDnsRecordBatchPut.Data.Object2)
        case other(JSON)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailAuthSpfTree: Hashable, Sendable, JSON.Coded {
        public var components: [Cloudflare.EmailAuthSpfComponent]
        public var domain: String
        public var record: String
        public var totalLookups: Int64
        public var errors: [Cloudflare.EmailAuthInspectError]?

        public init(components: [Cloudflare.EmailAuthSpfComponent], domain: String, record: String, totalLookups: Int64, errors: [Cloudflare.EmailAuthInspectError]? = nil) {
            self.components = components
            self.domain = domain
            self.record = record
            self.totalLookups = totalLookups
            self.errors = errors
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KaminoEnvironment: Hashable, Sendable, JSON.Coded {
        public var expression: String
        public var name: String
        public var position: Cloudflare.KaminoEnvironmentPosition
        public var ref: String
        public var httpApplicationId: String?
        public var lockedOnDeployment: Bool?
        public var version: Int64?

        public init(
            expression: String,
            name: String,
            position: Cloudflare.KaminoEnvironmentPosition,
            ref: String,
            httpApplicationId: String? = nil,
            lockedOnDeployment: Bool? = nil,
            version: Int64? = nil
        ) {
            self.expression = expression
            self.name = name
            self.position = position
            self.ref = ref
            self.httpApplicationId = httpApplicationId
            self.lockedOnDeployment = lockedOnDeployment
            self.version = version
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FirewallFilterResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: [Cloudflare.FirewallFilter]
        public let success: Cloudflare.FirewallFilterResponseCollection.Success
        public var resultInfo: Cloudflare.FirewallResultInfo?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: [Cloudflare.FirewallFilter], resultInfo: Cloudflare.FirewallResultInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: [Cloudflare.FirewallFilter],
            success: Cloudflare.FirewallFilterResponseCollection.Success,
            resultInfo: Cloudflare.FirewallResultInfo?
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.FirewallFilterResponseCollection.Success {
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

extension Cloudflare.FirewallFilterResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FirewallFilterDeleteResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: [Cloudflare.FirewallFilterDeleteResponseCollection.Result]
        public let success: Cloudflare.FirewallFilterDeleteResponseCollection.Success
        public var resultInfo: Cloudflare.FirewallResultInfo?

        public init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: [Cloudflare.FirewallFilterDeleteResponseCollection.Result],
            resultInfo: Cloudflare.FirewallResultInfo? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: [Cloudflare.FirewallFilterDeleteResponseCollection.Result],
            success: Cloudflare.FirewallFilterDeleteResponseCollection.Success,
            resultInfo: Cloudflare.FirewallResultInfo?
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.FirewallFilterDeleteResponseCollection.Success {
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

extension Cloudflare.FirewallFilterDeleteResponseCollection {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension Cloudflare.FirewallFilterDeleteResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FirewallFilterResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.FirewallFilter
        public let success: Cloudflare.FirewallFilterResponseSingle.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.FirewallFilter) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.FirewallFilter, success: Cloudflare.FirewallFilterResponseSingle.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.FirewallFilterResponseSingle.Success {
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

extension Cloudflare.FirewallFilterResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FirewallFilterDeleteResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.FirewallFilterDeleteResponseSingle.Result
        public let success: Cloudflare.FirewallFilterDeleteResponseSingle.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.FirewallFilterDeleteResponseSingle.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.FirewallFilterDeleteResponseSingle.Result,
            success: Cloudflare.FirewallFilterDeleteResponseSingle.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.FirewallFilterDeleteResponseSingle.Success {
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

extension Cloudflare.FirewallFilterDeleteResponseSingle {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension Cloudflare.FirewallFilterDeleteResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FirewallFirewalluablockResponseCollection: Hashable, Sendable, JSON.Coded {
        public var result: [JSON]
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: Cloudflare.FirewallFirewalluablockResponseCollection.Success
        public var resultInfo: Cloudflare.FirewallResultInfo?

        public init(result: [JSON], errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], resultInfo: Cloudflare.FirewallResultInfo? = nil) {
            self.result = result
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            result: [JSON],
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: Cloudflare.FirewallFirewalluablockResponseCollection.Success,
            resultInfo: Cloudflare.FirewallResultInfo?
        ) {
            self.result = result
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.FirewallFirewalluablockResponseCollection.Success {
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

extension Cloudflare.FirewallFirewalluablockResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FirewallPackageResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: JSON
        public let success: Cloudflare.FirewallPackageResponseSingle.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: JSON) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: JSON, success: Cloudflare.FirewallPackageResponseSingle.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.FirewallPackageResponseSingle.Success {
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

extension Cloudflare.FirewallPackageResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FraudAuthenticationSettings: Hashable, Sendable, JSON.Coded {
        public var failureCriteria: Cloudflare.FraudAuthCriteria?
        public var successCriteria: Cloudflare.FraudAuthCriteria?

        public init(failureCriteria: Cloudflare.FraudAuthCriteria? = nil, successCriteria: Cloudflare.FraudAuthCriteria? = nil) {
            self.failureCriteria = failureCriteria
            self.successCriteria = successCriteria
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HealthchecksIdResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.HealthchecksIdResponse.Result
        public let success: Cloudflare.HealthchecksIdResponse.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.HealthchecksIdResponse.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.HealthchecksIdResponse.Result, success: Cloudflare.HealthchecksIdResponse.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.HealthchecksIdResponse.Success {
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

extension Cloudflare.HealthchecksIdResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension Cloudflare.HealthchecksIdResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
