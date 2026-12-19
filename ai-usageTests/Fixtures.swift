import Foundation

/// Response shapes observed on 6 Nov 2026 (see "Claude Card — Usage Page Extraction Guide").
enum Fixtures {

    /// claude.ai `/api/organizations/{org}/usage` with the `limits` array.
    static let usageLimits = """
    {
      "five_hour": { "utilization": 12.0, "resets_at": "2026-11-06T22:00:00.123+00:00" },
      "seven_day": { "utilization": 42.0, "resets_at": "2026-11-07T18:00:00.363699+00:00" },
      "seven_day_opus": null,
      "seven_day_sonnet": null,
      "seven_day_oauth_apps": null,
      "tangelo": null,
      "nimbus_quill": null,
      "limits": [
        { "kind": "weekly_all", "group": "weekly", "percent": 42, "severity": "normal",
          "resets_at": "2026-11-07T18:00:00.101717+00:00", "scope": null, "is_active": false },
        { "kind": "weekly_scoped", "group": "weekly", "percent": 71, "severity": "normal",
          "resets_at": "2026-11-07T18:00:00.101854+00:00",
          "scope": { "model": { "id": null, "display_name": "Fable" }, "surface": null },
          "is_active": true }
      ],
      "weekly_scoped_shares": [
        { "limit_index": 1, "used_percent_of_weekly": 36, "allowance_percent_of_weekly": 50 }
      ]
    }
    """

    /// No `limits`; the old `seven_day_<model>` bucket.
    static let usageLegacy = """
    {
      "seven_day": { "utilization": 38.0, "resets_at": "2026-11-07T18:00:00.363699+00:00" },
      "seven_day_fable": { "utilization": 20.0, "resets_at": "2026-11-07T18:00:00+00:00" },
      "seven_day_oauth_apps": { "utilization": 5.0, "resets_at": null }
    }
    """

    /// An unknown kind, a non-weekly group, a missing percent and a scoped entry without a model.
    static let usageOddLimits = """
    {
      "limits": [
        { "kind": "weekly_all", "group": "weekly", "percent": 10, "resets_at": "2026-11-07T18:00:00Z" },
        { "kind": "brand_new_kind", "group": "weekly", "percent": 50 },
        { "kind": "weekly_scoped", "group": "weekly", "percent": null },
        { "kind": "session", "group": "session", "percent": 5 },
        { "kind": "weekly_scoped", "group": "weekly", "percent": 33,
          "scope": { "model": null, "surface": { "display_name": "Claude Code" } } },
        { "kind": "weekly_scoped", "group": "weekly", "percent": 44, "scope": { "model": null, "surface": null } }
      ]
    }
    """

    static let usageDOM = """
    {"weekly":{"name":"This week","percent":42,"reset":"Resets Saturday 7:00 PM"},\
    "scoped":[{"name":"Fable","percent":71,"reset":"Resets Saturday 7:00 PM"}]}
    """

    static let dashboard = """
    {"credits":"$200.69","spend":"$2.38","spendLimit":"$60","spendPercent":3,"spendResets":"Dec 1",\
    "tokens":"160.5K","tokenTrend":"Up 136","tokenPeriod":"last 7 days",\
    "tokenBars":[12.6,21.6,30.5,21.9,3.7,8.9,21.0]}
    """

    static let dashboardPartial = """
    {"credits":"$200.69","spend":"$2.38","spendLimit":"$60","spendPercent":null,"spendResets":"Dec 1",\
    "tokens":"160.5K","tokenTrend":null,"tokenPeriod":"last 7 days"}
    """

    static let keys = """
    {"keys":[{"name":"coquelicot-goose","scope":"OpenCode","cost":null},\
    {"name":"MacOS OpenCode","scope":"OpenCode","cost":"$0.15"},\
    {"name":"Koneko","scope":"Miau","cost":"$0.52"},\
    {"name":"miau","scope":"Miau","cost":"$0.32"}]}
    """

    /// `PlatformUsage` as cached by the first version of the app.
    static let cachedPlatformV1 = """
    {"organizationCredits":"$42.10","spendThisMonth":"$7.84","tokenVolume":"1.2M"}
    """

    static let mistral = """
    {"api":{"used":"€0.1","limit":"€25.5","reset":"Resets in 24 days","barPercent":0.4},\
    "vibeCode":{"used":"€4.02","limit":"€255","reset":"Resets in 24 days","barPercent":1.58}}
    """

    /// Script output after the heading became "Included Vibe & Studio usage" (23 Nov 2026).
    static let mistralVibeStudio = #"{"api":{"used":"€0.20","limit":"€25.5","reset":"Resets in 7 days","barPercent":0.8},"vibeCode":{"used":"€28.40","limit":"€255","reset":"Resets in 7 days","barPercent":11.1}}"#

    /// `document.body.innerText` of the Subscription page, 23 Nov 2026 (for the text fallback).
    static let mistralPageTextVibeStudio = """
    Subscription
    INCLUDED MONTHLY ALLOWANCE
    Included API usage
    Included allowance for API/Studio usage. Resets on the first day of each calendar month, independently of your subscription renewal.
    €0.22
    €25.5
    Resets in 7 days
    Included Vibe & Studio usage
    Included allowance for Vibe & Studio. Resets on the first day of each calendar month, independently of your subscription renewal.
    €28.36
    €255
    Resets in 7 days
    Pay-as-you-go for Vibe & Studio
    €12.00
    """

    static let mistralNoAPI = """
    {"api":null,"vibeCode":{"used":"€4.02","limit":"€255","reset":"Resets in 24 days","barPercent":1.58}}
    """

    /// Script output after Mistral switched the allowances to percent only (19 Dec 2026): no amounts,
    /// the "% used" line, and the bar (translateX(-99.794%) → 0.206, translateX(-95.6761%) → 4.3239).
    static let mistralPercent = #"{"api":{"used":null,"limit":null,"percentText":"<1% used","reset":"Resets in 12 days","barPercent":0.20600000000000307},"vibeCode":{"used":null,"limit":null,"percentText":"4% used","reset":"Resets in 12 days","barPercent":4.323899999999995}}"#

    /// Percent-only script output where the progress bar could not be read.
    static let mistralPercentNoBar = #"{"api":{"used":null,"limit":null,"percentText":"<1% used","reset":"Resets in 12 days","barPercent":null},"vibeCode":{"used":null,"limit":null,"percentText":"4% used","reset":"Resets in 12 days","barPercent":null}}"#

    /// `document.body.innerText` of the Subscription page, 19 Dec 2026: allowances in percent only,
    /// with other € amounts (spending cap, plan price, taxes, total) elsewhere on the page.
    static let mistralPageTextPercent = """
    Subscription
    INCLUDED MONTHLY ALLOWANCE
    Included API usage
    Included allowance for API usage, renewed every month.
    <1% used
    Resets in 12 days
    Included Vibe usage
    Included allowance for Vibe, renewed every month.
    4% used
    Resets in 12 days
    SPENDING CAP
    €0
    PLAN
    Pro
    €14.99
    Taxes
    €3
    Total
    €17.99
    """

    /// `Allowance` as cached before the percent-only layout (non-optional used/limit, no percentText).
    static let cachedAllowanceV1 = #"{"title":"Vibe & Studio","used":"€28.36","limit":"€255","usedValue":28.36,"limitValue":255,"resetText":"in 7 days","barPercent":11.12}"#

    /// 19 Dec 2026, 12:00 in Paris: 12 days and 11 h before the 1 Jan reset.
    static let decemberNow = date("2026-12-19T11:00:00Z")

    static func date(_ iso: String) -> Date {
        let formatter = ISO8601DateFormatter()
        return formatter.date(from: iso)!
    }

    static let paris = TimeZone(identifier: "Europe/Paris")!

    /// 6 Nov 2026, 19:30 in Paris (18:30 UTC).
    static let now = date("2026-11-06T18:30:00Z")
}
