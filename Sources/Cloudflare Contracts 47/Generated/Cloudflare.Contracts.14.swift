public import Cloudflare_Contracts_10
public import Cloudflare_Contracts_30
public import Cloudflare_Contracts_31
public import Cloudflare_Contracts_32
public import Cloudflare_Contracts_33
public import Cloudflare_Contracts_34
public import Cloudflare_Contracts_35
public import Cloudflare_Contracts_5
public import Cloudflare_Contracts_6
public import Cloudflare_Contracts_7
public import Cloudflare_Contracts_8
public import Cloudflare_Contracts_9
public import HTTP
public import HTTP_Router_Interface
public import Interface

extension CloudflareContracts47.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Dlp: Dlp.Interface, Sendable {
        public protocol Interface {
            var customPromptTopics: CloudflareContracts5.Accounts.Dlp.CustomPromptTopics { get }
            var dataClasses: CloudflareContracts5.Accounts.Dlp.DataClasses { get }
            var dataTagCategories: CloudflareContracts5.Accounts.Dlp.DataTagCategories { get }
            var dataTagCategoryTemplates: CloudflareContracts5.Accounts.Dlp.DataTagCategoryTemplates { get }
            var datasets: CloudflareContracts5.Accounts.Dlp.Datasets { get }
            var documentFingerprints: CloudflareContracts5.Accounts.Dlp.DocumentFingerprints { get }
            var email: CloudflareContracts5.Accounts.Dlp.Email { get }
            var entries: CloudflareContracts5.Accounts.Dlp.Entries { get }
            var limits: CloudflareContracts5.Accounts.Dlp.Limits { get }
            var patterns: CloudflareContracts5.Accounts.Dlp.Patterns { get }
            var payloadLog: CloudflareContracts5.Accounts.Dlp.PayloadLog { get }
            var profiles: CloudflareContracts5.Accounts.Dlp.Profiles { get }
            var sensitivityGroups: CloudflareContracts5.Accounts.Dlp.SensitivityGroups { get }
            var settings: CloudflareContracts6.Accounts.Dlp.Settings { get }
            var validators: CloudflareContracts6.Accounts.Dlp.Validators { get }
        }
    }
}

extension CloudflareContracts47.Accounts.Dlp: HTTP.Interface {}

extension CloudflareContracts47.Accounts.Dlp {
    public typealias CustomPromptTopics = CloudflareContracts5.Accounts.Dlp.CustomPromptTopics
}

extension CloudflareContracts47.Accounts.Dlp {
    public typealias DataClasses = CloudflareContracts5.Accounts.Dlp.DataClasses
}

extension CloudflareContracts47.Accounts.Dlp {
    public typealias DataTagCategories = CloudflareContracts5.Accounts.Dlp.DataTagCategories
}

extension CloudflareContracts47.Accounts.Dlp {
    public typealias DataTagCategoryTemplates = CloudflareContracts5.Accounts.Dlp.DataTagCategoryTemplates
}

extension CloudflareContracts47.Accounts.Dlp {
    public typealias Datasets = CloudflareContracts5.Accounts.Dlp.Datasets
}

extension CloudflareContracts47.Accounts.Dlp {
    public typealias DocumentFingerprints = CloudflareContracts5.Accounts.Dlp.DocumentFingerprints
}

extension CloudflareContracts47.Accounts.Dlp {
    public typealias Email = CloudflareContracts5.Accounts.Dlp.Email
}

extension CloudflareContracts47.Accounts.Dlp {
    public typealias Entries = CloudflareContracts5.Accounts.Dlp.Entries
}

extension CloudflareContracts47.Accounts.Dlp {
    public typealias Limits = CloudflareContracts5.Accounts.Dlp.Limits
}

extension CloudflareContracts47.Accounts.Dlp {
    public typealias Patterns = CloudflareContracts5.Accounts.Dlp.Patterns
}

extension CloudflareContracts47.Accounts.Dlp {
    public typealias PayloadLog = CloudflareContracts5.Accounts.Dlp.PayloadLog
}

extension CloudflareContracts47.Accounts.Dlp {
    public typealias Profiles = CloudflareContracts5.Accounts.Dlp.Profiles
}

extension CloudflareContracts47.Accounts.Dlp {
    public typealias SensitivityGroups = CloudflareContracts5.Accounts.Dlp.SensitivityGroups
}

extension CloudflareContracts47.Accounts.Dlp {
    public typealias Settings = CloudflareContracts6.Accounts.Dlp.Settings
}

extension CloudflareContracts47.Accounts.Dlp {
    public typealias Validators = CloudflareContracts6.Accounts.Dlp.Validators
}

extension CloudflareContracts47.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EmailSecurity: EmailSecurity.Interface, Sendable {
        public protocol Interface {
            var analytics: CloudflareContracts6.Accounts.EmailSecurity.Analytics { get }
            var investigate: CloudflareContracts6.Accounts.EmailSecurity.Investigate { get }
            var phishguard: CloudflareContracts6.Accounts.EmailSecurity.Phishguard { get }
            var settings: CloudflareContracts6.Accounts.EmailSecurity.Settings { get }
            var submissions: CloudflareContracts7.Accounts.EmailSecurity.Submissions { get }
        }
    }
}

extension CloudflareContracts47.Accounts.EmailSecurity: HTTP.Interface {}

extension CloudflareContracts47.Accounts.EmailSecurity {
    public typealias Analytics = CloudflareContracts6.Accounts.EmailSecurity.Analytics
}

extension CloudflareContracts47.Accounts.EmailSecurity {
    public typealias Investigate = CloudflareContracts6.Accounts.EmailSecurity.Investigate
}

extension CloudflareContracts47.Accounts.EmailSecurity {
    public typealias Phishguard = CloudflareContracts6.Accounts.EmailSecurity.Phishguard
}

extension CloudflareContracts47.Accounts.EmailSecurity {
    public typealias Settings = CloudflareContracts6.Accounts.EmailSecurity.Settings
}

extension CloudflareContracts47.Accounts.EmailSecurity {
    public typealias Submissions = CloudflareContracts7.Accounts.EmailSecurity.Submissions
}

extension CloudflareContracts47.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Magic: Magic.Interface, Sendable {
        public protocol Interface {
            var advancedDnsProtection: CloudflareContracts7.Accounts.Magic.AdvancedDnsProtection { get }
            var advancedTcpProtection: CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection { get }
            var apps: CloudflareContracts7.Accounts.Magic.Apps { get }
            var bgp: CloudflareContracts7.Accounts.Magic.Bgp { get }
            var cf1Sites: CloudflareContracts7.Accounts.Magic.Cf1Sites { get }
            var cfInterconnects: CloudflareContracts7.Accounts.Magic.CfInterconnects { get }
            var connectors: CloudflareContracts7.Accounts.Magic.Connectors { get }
            var greTunnels: CloudflareContracts7.Accounts.Magic.GreTunnels { get }
            var ipsecTunnels: CloudflareContracts7.Accounts.Magic.IpsecTunnels { get }
            var redundancyGroups: CloudflareContracts7.Accounts.Magic.RedundancyGroups { get }
            var routes: CloudflareContracts8.Accounts.Magic.Routes { get }
            var sites: CloudflareContracts8.Accounts.Magic.Sites { get }
        }
    }
}

extension CloudflareContracts47.Accounts.Magic: HTTP.Interface {}

extension CloudflareContracts47.Accounts.Magic {
    public typealias AdvancedDnsProtection = CloudflareContracts7.Accounts.Magic.AdvancedDnsProtection
}

extension CloudflareContracts47.Accounts.Magic {
    public typealias AdvancedTcpProtection = CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection
}

extension CloudflareContracts47.Accounts.Magic {
    public typealias Apps = CloudflareContracts7.Accounts.Magic.Apps
}

extension CloudflareContracts47.Accounts.Magic {
    public typealias Bgp = CloudflareContracts7.Accounts.Magic.Bgp
}

extension CloudflareContracts47.Accounts.Magic {
    public typealias Cf1Sites = CloudflareContracts7.Accounts.Magic.Cf1Sites
}

extension CloudflareContracts47.Accounts.Magic {
    public typealias CfInterconnects = CloudflareContracts7.Accounts.Magic.CfInterconnects
}

extension CloudflareContracts47.Accounts.Magic {
    public typealias Connectors = CloudflareContracts7.Accounts.Magic.Connectors
}

extension CloudflareContracts47.Accounts.Magic {
    public typealias GreTunnels = CloudflareContracts7.Accounts.Magic.GreTunnels
}

extension CloudflareContracts47.Accounts.Magic {
    public typealias IpsecTunnels = CloudflareContracts7.Accounts.Magic.IpsecTunnels
}

extension CloudflareContracts47.Accounts.Magic {
    public typealias RedundancyGroups = CloudflareContracts7.Accounts.Magic.RedundancyGroups
}

extension CloudflareContracts47.Accounts.Magic {
    public typealias Routes = CloudflareContracts8.Accounts.Magic.Routes
}

extension CloudflareContracts47.Accounts.Magic {
    public typealias Sites = CloudflareContracts8.Accounts.Magic.Sites
}

extension CloudflareContracts47.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Realtime: Realtime.Interface, Sendable {
        public protocol Interface {
            var kit: CloudflareContracts8.Accounts.Realtime.Kit { get }
            var sfuApps: CloudflareContracts9.Accounts.Realtime.SfuApps { get }
            var turnKeys: CloudflareContracts9.Accounts.Realtime.TurnKeys { get }
        }
    }
}

extension CloudflareContracts47.Accounts.Realtime: HTTP.Interface {}

extension CloudflareContracts47.Accounts.Realtime {
    public typealias Kit = CloudflareContracts8.Accounts.Realtime.Kit
}

extension CloudflareContracts47.Accounts.Realtime {
    public typealias SfuApps = CloudflareContracts9.Accounts.Realtime.SfuApps
}

extension CloudflareContracts47.Accounts.Realtime {
    public typealias TurnKeys = CloudflareContracts9.Accounts.Realtime.TurnKeys
}

extension CloudflareContracts47.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Workers: Workers.Interface, Sendable {
        public protocol Interface {
            var accountSettings: CloudflareContracts9.Accounts.Workers.AccountSettings { get }
            var assets: CloudflareContracts9.Accounts.Workers.Assets { get }
            var dispatch: CloudflareContracts9.Accounts.Workers.Dispatch { get }
            var domains: CloudflareContracts9.Accounts.Workers.Domains { get }
            var durableObjects: CloudflareContracts9.Accounts.Workers.DurableObjects { get }
            var observability: CloudflareContracts9.Accounts.Workers.Observability { get }
            var placement: CloudflareContracts9.Accounts.Workers.Placement { get }
            var scripts: CloudflareContracts10.Accounts.Workers.Scripts { get }
            var scriptsSearch: CloudflareContracts10.Accounts.Workers.ScriptsSearch { get }
            var services: CloudflareContracts10.Accounts.Workers.Services { get }
            var subdomain: CloudflareContracts10.Accounts.Workers.Subdomain { get }
            var workers: CloudflareContracts10.Accounts.Workers.Workers { get }
        }
    }
}

extension CloudflareContracts47.Accounts.Workers: HTTP.Interface {}

extension CloudflareContracts47.Accounts.Workers {
    public typealias AccountSettings = CloudflareContracts9.Accounts.Workers.AccountSettings
}

extension CloudflareContracts47.Accounts.Workers {
    public typealias Assets = CloudflareContracts9.Accounts.Workers.Assets
}

extension CloudflareContracts47.Accounts.Workers {
    public typealias Dispatch = CloudflareContracts9.Accounts.Workers.Dispatch
}

extension CloudflareContracts47.Accounts.Workers {
    public typealias Domains = CloudflareContracts9.Accounts.Workers.Domains
}

extension CloudflareContracts47.Accounts.Workers {
    public typealias DurableObjects = CloudflareContracts9.Accounts.Workers.DurableObjects
}

extension CloudflareContracts47.Accounts.Workers {
    public typealias Observability = CloudflareContracts9.Accounts.Workers.Observability
}

extension CloudflareContracts47.Accounts.Workers {
    public typealias Placement = CloudflareContracts9.Accounts.Workers.Placement
}

extension CloudflareContracts47.Accounts.Workers {
    public typealias Scripts = CloudflareContracts10.Accounts.Workers.Scripts
}

extension CloudflareContracts47.Accounts.Workers {
    public typealias ScriptsSearch = CloudflareContracts10.Accounts.Workers.ScriptsSearch
}

extension CloudflareContracts47.Accounts.Workers {
    public typealias Services = CloudflareContracts10.Accounts.Workers.Services
}

extension CloudflareContracts47.Accounts.Workers {
    public typealias Subdomain = CloudflareContracts10.Accounts.Workers.Subdomain
}

extension CloudflareContracts47.Accounts.Workers {
    public typealias Workers = CloudflareContracts10.Accounts.Workers.Workers
}

extension CloudflareContracts47 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Radar: Radar.Interface, Sendable {
        public protocol Interface {
            var agentReadiness: CloudflareContracts30.Radar.AgentReadiness { get }
            var ai: CloudflareContracts31.Radar.Ai { get }
            var annotations: CloudflareContracts31.Radar.Annotations { get }
            var as112: CloudflareContracts31.Radar.As112 { get }
            var attacks: CloudflareContracts31.Radar.Attacks { get }
            var bgp: CloudflareContracts32.Radar.Bgp { get }
            var bots: CloudflareContracts32.Radar.Bots { get }
            var ct: CloudflareContracts32.Radar.Ct { get }
            var cves: CloudflareContracts32.Radar.Cves { get }
            var datasets: CloudflareContracts32.Radar.Datasets { get }
            var dns: CloudflareContracts32.Radar.Dns { get }
            var email: CloudflareContracts33.Radar.Email { get }
            var entities: CloudflareContracts33.Radar.Entities { get }
            var geolocations: CloudflareContracts33.Radar.Geolocations { get }
            var http: CloudflareContracts34.Radar.Http { get }
            var leakedCredentialChecks: CloudflareContracts34.Radar.LeakedCredentialChecks { get }
            var netflows: CloudflareContracts34.Radar.Netflows { get }
            var origins: CloudflareContracts34.Radar.Origins { get }
            var postQuantum: CloudflareContracts35.Radar.PostQuantum { get }
            var quality: CloudflareContracts35.Radar.Quality { get }
            var ranking: CloudflareContracts35.Radar.Ranking { get }
            var robotsTxt: CloudflareContracts35.Radar.RobotsTxt { get }
            var search: CloudflareContracts35.Radar.Search { get }
            var tcpResetsTimeouts: CloudflareContracts35.Radar.TcpResetsTimeouts { get }
            var tlds: CloudflareContracts35.Radar.Tlds { get }
            var trafficAnomalies: CloudflareContracts35.Radar.TrafficAnomalies { get }
            var verifiedBots: CloudflareContracts35.Radar.VerifiedBots { get }
            var zeroWire: CloudflareContracts35.Radar.ZeroWire { get }
        }
    }
}

extension CloudflareContracts47.Radar: HTTP.Interface {}

extension CloudflareContracts47.Radar {
    public typealias AgentReadiness = CloudflareContracts30.Radar.AgentReadiness
}

extension CloudflareContracts47.Radar {
    public typealias Ai = CloudflareContracts31.Radar.Ai
}

extension CloudflareContracts47.Radar {
    public typealias Annotations = CloudflareContracts31.Radar.Annotations
}

extension CloudflareContracts47.Radar {
    public typealias As112 = CloudflareContracts31.Radar.As112
}

extension CloudflareContracts47.Radar {
    public typealias Attacks = CloudflareContracts31.Radar.Attacks
}

extension CloudflareContracts47.Radar {
    public typealias Bgp = CloudflareContracts32.Radar.Bgp
}

extension CloudflareContracts47.Radar {
    public typealias Bots = CloudflareContracts32.Radar.Bots
}

extension CloudflareContracts47.Radar {
    public typealias Ct = CloudflareContracts32.Radar.Ct
}

extension CloudflareContracts47.Radar {
    public typealias Cves = CloudflareContracts32.Radar.Cves
}

extension CloudflareContracts47.Radar {
    public typealias Datasets = CloudflareContracts32.Radar.Datasets
}

extension CloudflareContracts47.Radar {
    public typealias Dns = CloudflareContracts32.Radar.Dns
}

extension CloudflareContracts47.Radar {
    public typealias Email = CloudflareContracts33.Radar.Email
}

extension CloudflareContracts47.Radar {
    public typealias Entities = CloudflareContracts33.Radar.Entities
}

extension CloudflareContracts47.Radar {
    public typealias Geolocations = CloudflareContracts33.Radar.Geolocations
}

extension CloudflareContracts47.Radar {
    public typealias Http = CloudflareContracts34.Radar.Http
}

extension CloudflareContracts47.Radar {
    public typealias LeakedCredentialChecks = CloudflareContracts34.Radar.LeakedCredentialChecks
}

extension CloudflareContracts47.Radar {
    public typealias Netflows = CloudflareContracts34.Radar.Netflows
}

extension CloudflareContracts47.Radar {
    public typealias Origins = CloudflareContracts34.Radar.Origins
}

extension CloudflareContracts47.Radar {
    public typealias PostQuantum = CloudflareContracts35.Radar.PostQuantum
}

extension CloudflareContracts47.Radar {
    public typealias Quality = CloudflareContracts35.Radar.Quality
}

extension CloudflareContracts47.Radar {
    public typealias Ranking = CloudflareContracts35.Radar.Ranking
}

extension CloudflareContracts47.Radar {
    public typealias RobotsTxt = CloudflareContracts35.Radar.RobotsTxt
}

extension CloudflareContracts47.Radar {
    public typealias Search = CloudflareContracts35.Radar.Search
}

extension CloudflareContracts47.Radar {
    public typealias TcpResetsTimeouts = CloudflareContracts35.Radar.TcpResetsTimeouts
}

extension CloudflareContracts47.Radar {
    public typealias Tlds = CloudflareContracts35.Radar.Tlds
}

extension CloudflareContracts47.Radar {
    public typealias TrafficAnomalies = CloudflareContracts35.Radar.TrafficAnomalies
}

extension CloudflareContracts47.Radar {
    public typealias VerifiedBots = CloudflareContracts35.Radar.VerifiedBots
}

extension CloudflareContracts47.Radar {
    public typealias ZeroWire = CloudflareContracts35.Radar.ZeroWire
}
