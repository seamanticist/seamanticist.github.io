---
title: "Who Owns Compute, Two Months On: The Lease Is Still Unwritten"
author: seamanticist
date: 2026-12-07
draft: false
abstract: |
  In October 2026 we argued that a small state hosting artificial intelligence (AI) datacentres for foreign customers risks a failure of entitlement rather than of supply: full granaries protect only those with a claim on their contents. Using New Zealand as the case, we held that the host's leverage peaks before construction and set four falsifiable markers to 2028. This note scores those markers two months later against company filings, regulatory releases and press reporting to 6 December 2026. Two Crown-majority generators now own about 24% of Datagrid, the Singapore-registered developer of the Southland campus, and hold power options that together cover its entire 280 MW consented first phase. The project still awaits a final investment decision, and one power option still needs clearance from the electricity regulator. The United States has rewritten its chip export controls, removing the 2025 country tiers and making advanced chips for Singapore subject to licence. Yet no consent, contract or investment condition reserves any capacity for New Zealand users, every party's data-centre policy addresses power supply rather than access, and the government is in caretaker mode after a hung election. The window described in the original paper remains open, the state's leverage has grown, and it has not been used.
tags: [compute-governance, digital-sovereignty, datacentres, export-controls, new-zealand]
---

# Why an Update

The original paper argued that famine follows the loss of a claim on food, not the absence of food, and that the same holds for compute [@seamanticist2026owns]. A small state can host the world's AI datacentres on its own power and still hold no claim on their output when a shock arrives. The paper modelled hosting as a sequential game in which the host's bargaining power is spent at a few early moves (the land-purchase screen, the resource consent and the power contract) and is gone once the concrete is poured and customer contracts set priority. It closed with four markers, on a horizon to October 2028.

This note does not restate that argument. It reports what has changed since October, scores the four markers, and asks whether the game looks different now. The short answer is that the state's leverage has grown, the moves at which it can be used are still open, and none of it has been used.

# The Host Now Owns a Quarter of the Operator

In July 2026, Mercury paid US\$30 million for 12.7% of Datagrid's holding company and holds a 15-year option to supply 140 MW [@mercury2026datagrid]. On 25 November, Meridian paid another US\$30 million for 11.27%, signed a second 140 MW, 15-year option starting between July 2028 and January 2029, and placed its chief executive on Datagrid's board [@meridian2026nzx; @datagrid2026meridian]. The Crown must hold at least 51% of both generators, so its indirect stake in Datagrid has roughly doubled, from about 6.5% to about 12%. Control remains with the founders' Singapore-registered vehicle, which completed its buy-out of BW Digital with Overseas Investment Office consent in November 2025 [@linz2025datagrid].

Two facts change the shape of the game. First, the two Crown-majority generators' options together total 280 MW, equal to the campus's consented first phase. The original paper described the power contract as covering about half the first phase; the Crown's companies are now on the supply side of all of it. Second, both generators' chief executives now sit on the operator's board. In the terms of the original model, the host is no longer only a host: through companies it controls, it is also a shareholder and the sole contracted supplier.

Datagrid has described the campus as 300 MW, still subject to a final investment decision, which it has said it expects to take before the end of December [@meridian2026nzx; @dcnz2026predictions]. Its customers remain undisclosed [@dcnz2026datagrid].

# A Move the Original Model Missed

The original paper treated the power contract as a single early move. It is in fact two. Meridian's option is conditional on clearance by the Electricity Authority under its materially large contracts regime [@meridian2026nzx], which bars generators from giving effect to contracts of net 150 MW or more unless the Authority is satisfied [@ea_mlc]. Together with the pending investment decision, this means that at least two moves still lie between the present and construction of the main campus, and the state, through the regulator and through its majority-owned generators, sits at both.

Datagrid has also committed to "a set of good corporate citizen principles" as part of Meridian's investment, but has not published them [@dux2026wmedia]. If those principles contain a reserved-capacity or call-back clause, the second marker below would be met. TODO: obtain the text of the principles, by request to Meridian or Datagrid.

The precedent the original paper relied on was also renewed. On 17 November, Contact Energy and the Tiwai Point smelter signed a 50 MW contract to restart the smelter's fourth potline, structured to drop to 25 MW over the winter months to protect national supply [@morris2026line4]. A new export load, written in November 2026, carries a seasonal call-back from its first day. The instrument the original paper proposed for compute is being drafted for aluminium in the same month.

# The Exporting State Moved First

The original paper warned that a small country holds its export-control status at another government's pleasure. On 16 November the United States Bureau of Industry and Security issued an interim final rule, effective 19 November, on remote access to advanced chips [@bis2026remote]. It does three things that matter here [@mayerbrown2026remote; @rajahtann2026remote]:

- It formally removes the country tiers of the 2025 AI Diffusion Framework, and with them the 2025 controls on model weights that the original paper cited.
- It requires a licence for advanced chips shipped to or within Singapore, Malaysia, Indonesia, Thailand and Brazil, unless the recipient is headquartered in the United States.
- It requires a licence for chips supplied to any datacentre, anywhere, that provides significant compute to companies headquartered in China or other embargoed countries.

New Zealand is not on the new list. Singapore, home of Datagrid's controlling vehicle and of the buyer pool the original paper discussed, went overnight from one of the easiest destinations for advanced chips to a licensed one. Ten days later, NVIDIA reportedly told its server partners to halt AI server shipments to four of the five countries [@certstrat2026nvidia]. On 20 November, the US president also threatened a "tremendous tax" on American companies that build datacentres abroad, without giving details [@politico2026tax].

The rule cuts both ways for a small host. Because it applies to the destination of the chips, a Singapore-controlled campus in New Zealand is not caught by the Singapore licence, and demand displaced from Southeast Asia may flow toward it. But the rule shows how quickly the status that makes New Zealand attractive can change, and the proposed tax, if enacted, would deter the US cloud providers most likely to be its customers. Either way, the shock arrived from the exporting state, as the model predicted, and it arrived while New Zealand's own rules were unwritten.

# Nobody Asked

On 27 July, the Prime Minister directed officials to draft a "compact" of rules for large datacentres [@hu2026compact]. Nothing had been published by the 7 November election. Every party that set out a datacentre policy before the vote addressed power supply: the Greens proposed a one-year moratorium on consents, and Labour and National both asked large campuses to bring their own generation [@dcnz2026parties]. None addressed priority or access to capacity in a shock. The election produced no majority; the incumbent bloc holds 65 of 130 seats and needs a new centrist party to govern, so the government is in caretaker mode [@guardian2026election].

Investment screening moved the other way. Reforms in force since 6 March 2026 replaced the previous tests with a single national interest test and a ministerial directive toward lighter, risk-based screening [@heskethhenry2026oia]. Environmental groups have asked that the next large project, Contact Energy's 250 MW campus at Stratford, be halted until national rules exist [@rnz2026stratford]. Across the Tasman, Australia announced a mandatory national framework requiring large datacentres to be net generators of power, and is considering folding its expectations into foreign investment review [@gtlaw2026australia].

This is the pattern the original paper predicted for ordinary times. Everyone's interests line up around investment and power prices; nobody gains by raising entitlement, so nobody does. The concern has entered public debate only in commentary [@gunasekara2026hormuz].

TODO: the Ministry of Business, Innovation and Employment's briefing of 2 July 2026, "Data centres: options to capture benefits and manage risks", was proactively released but could not be retrieved for this note. If it discusses reserved capacity or call-back rights, this section must be revised.

# The Markers, Scored

::: landscape
| Marker | Status at 6 December 2026 | Evidence |
|:---|:---:|:---:|
| **Who buys Southland** | Unresolved | Datagrid's customers are undisclosed [@dcnz2026datagrid]; Sharon AI's lab is unnamed [@sharonai2026q3]. Anthropic registered a New Zealand company three days before Sharon AI's announcement [@businessdesk2026anthropic], which is suggestive but not evidence. |
| **A written lease** | Not met | No published consent, contract or investment condition reserves capacity. Datagrid's "good corporate citizen principles" are the only candidate and are unpublished [@dux2026wmedia]. |
| **A national floor** | Unresolved | REANNZ's request for information closed in December 2025 [@reannz2025rfi]; no award or funding has been found. |
| **Export-control status** | Triggered | The US removed the 2025 tiers and licensed chips to five countries, including Singapore; New Zealand is unlisted [@mayerbrown2026remote]. |

Table: The four markers from the original paper, two months on. One has been triggered by the exporting state, and the one the host controls has not moved.
:::

# Limitations

Two months is a short interval, and two markers remain open. Several sources could not be read in full: the MBIE briefing cited above, a Newsroom report of a redesign of the Southland campus, and paywalled New Zealand Herald coverage. Datagrid's statements on lower water use and fewer generators are not yet reflected in its consents. The Crown's indirect stake is computed from the announced percentages; Meridian notes that the two generators invested on different terms, which may change their ultimate shares. The author declares no relevant financial interests.

# Conclusion

Two months on, the granary is larger, the host owns more of it, and the shock the original paper anticipated has come, from Washington rather than from the grid. The host has not used any of this. The state's companies now sit on the operator's board and hold options over all of its first-phase power; a regulatory clearance and a final investment decision both remain ahead; and a call-back clause was written for a smelter in the same month. The cheapest moment to secure a claim on Southland's capacity is still before the concrete sets, and that moment has, if anything, been extended.

The next checks are concrete. Whether Datagrid takes its final investment decision in December, and on what terms. Whether the Electricity Authority clears Meridian's option, and whether anyone asks for conditions. Whether the "good corporate citizen principles" are published, and what they contain. And whether the government formed after the election publishes its datacentre compact with anything in it beyond power supply. Each is a move in the game; each can still be made.

# References {.unnumbered}

::: {#refs}
:::

---
bibliography: content/papers/2026-12-07_who_owns_compute_update/references.bib
csl: tools/acm.csl
link-citations: true
...
