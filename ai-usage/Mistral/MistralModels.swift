import Foundation

/// One included monthly allowance from admin.mistral.ai → Subscription
/// (e.g. "Included API usage: <1% used, resets in 12 days"; before 19 Dec 2026 the page showed
/// amounts instead: "€0.1 of €25.5").
struct Allowance: Codable, Hashable, Identifiable {
    var id: String { title }
    let title: String
    /// Amounts exactly as the page shows them, e.g. "€0.1" and "€25.5". `nil` since Mistral
    /// switched the allowances to percent only (19 Dec 2026). Optional so both layouts and
    /// older cached JSON decode.
    var used: String? = nil
    var limit: String? = nil
    var usedValue: Double? = nil
    var limitValue: Double? = nil
    /// The page's percentage line, e.g. "<1% used" or "4% used" (whole percent). `nil` in the old layout.
    var percentText: String? = nil
    /// e.g. "in 25 days".
    var resetText: String? = nil
    /// Next reset (00:00 on the 1st of next month, Europe/Paris), only when it agrees with
    /// the page's "in N days". Optional so older cached JSON still decodes.
    var resetsAt: Date? = nil
    /// Percent read from the page's progress bar. In the percent-only layout it is the only
    /// precise value (e.g. 0.206 where the text says "<1% used").
    var barPercent: Double? = nil

    /// 0...100: used ÷ limit when both amounts parse (old layout), else the bar, else the number in
    /// `percentText`.
    var percentUsed: Double? {
        if let usedValue, let limitValue, limitValue > 0 { return usedValue / limitValue * 100 }
        if let barPercent { return barPercent }
        return percentText.flatMap(Self.percent(fromText:))
    }

    /// "4% used" → 4, "12.5 % used" → 12.5. "<N% used" → N / 2, so "<1% used" → 0.5: halfway
    /// between 0 and 1, which keeps a visible sliver on the bar without claiming a precise value.
    static func percent(fromText text: String) -> Double? {
        let trimmed = text.trimmingCharacters(in: .whitespaces)
        guard let match = trimmed.range(of: #"^(<\s*)?\d+(\.\d+)?(?=\s*%)"#, options: .regularExpression)
        else { return nil }
        let token = String(trimmed[match])
        guard token.hasPrefix("<") else { return Double(token) }
        return Double(token.dropFirst().trimmingCharacters(in: .whitespaces)).map { $0 / 2 }
    }
}

struct MistralUsage: Codable, Hashable {
    var api: Allowance?
    var vibeCode: Allowance?

    var isEmpty: Bool { api == nil && vibeCode == nil }
    var allowances: [Allowance] { [api, vibeCode].compactMap { $0 } }

    /// Note shown on the card when only one allowance was found (e.g. a plan without it).
    var missingNote: String? {
        switch (api, vibeCode) {
        case (nil, .some): "API allowance not found"
        case (.some, nil): "Vibe allowance not found"
        default: nil
        }
    }
}
