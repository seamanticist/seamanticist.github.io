---
title: "Who Owns Compute: A Small Host State's Claim on AI Capacity Is Won Before Construction"
author: seamanticist
date: 2026-10-09
abstract: |
  Artificial intelligence (AI) datacentres are being built on the power grids of small states to serve customers abroad. Sen's entitlement approach holds that famine follows the loss of a claim on food, not its absence; in Sweden's famine of 1867–69, the largest estates exported grain while the north starved. We ask whether a small state that hosts AI compute holds any claim on it when a shock arrives. Modelling hosting as a sequential game between the host state, a foreign-controlled operator, its offshore customers and the chip-exporting state, we test the question on New Zealand using company records, screening decisions, briefings, power contracts and energy statistics. Datagrid's Southland campus, controlled from Singapore, is designed for 280 MW in its first phase, about 6% of national electricity consumption, and Sharon AI has contracted New Zealand capacity to an unnamed global AI laboratory for US\$1.32 billion. The screening of Datagrid's land purchase monitored jobs and spending but said nothing about access to capacity, and no published consent, contract or investment condition reserves any for New Zealand users. Yet New Zealand already uses the right instrument elsewhere: Tiwai Point smelter's power contracts let generators call back 185 MW, a right exercised in 2024. For a small host the danger is not scarcity but the absence of entitlement, and its leverage peaks before construction. The cheapest protection is a layered floor: national custody of open-weight models, a modest owned inference platform, and call-back rights written into consents and power contracts before the concrete sets.
tags: [compute-governance, digital-sovereignty, datacentres, entitlement, new-zealand]
---

# Famine Is a Failure of Entitlement

Sen showed that famines can happen without any fall in food supply. People starve when they lose their claim on food that exists, through wages, prices or rights [@sen1981poverty]. Sweden's famine of 1867–69 is a sharp case. A cold spring and early frosts in 1867, followed by drought in 1868, destroyed harvests in the north [@smhi2017konsekvenser; @smhi1868nodaren]. Västerbotten was hit hardest, and its mortality doubled in 1868 [@forsberg2023svalten]. Estimates of the death toll range from about two thousand to ten thousand [@johansson2017svalt; @wikipedia_swedishfamine]. Yet 1867 was reportedly a good year for Swedish cereal exports, as the largest estates shipped their harvests, mostly oats, to Britain [@hager1978satans]. Relief failed to reach the north because the railway was unfinished and ice closed the sea routes [@johansson2017svalt]. The lesson is not that markets export food during famines. It is that **full granaries protect only those with a claim on their contents.**

Compute now has granaries. A datacentre turns a nation's power, land and cool air into tokens, the units of text that language models read and write, and the tokens go to whoever holds the contract. In ordinary times a small country buys artificial intelligence (AI) services from many sellers and never has to ask who has priority. In a shock, such as an export directive, a priority contract or a price spike, that becomes the only question that matters: does any institution in the country hold a legal or contractual claim on capacity physically inside its borders?

Hosting compute gives a state leverage to impose its rules on AI systems [@lehdonvirta2024compute], but only if it uses that leverage, and only while the rules are still being written. This paper describes the game in which that leverage is won or lost, using New Zealand as the case.

# The Game

**The players.** Five players matter. The *host state* controls land, consents and, through Crown-owned generators, part of the power supply ("the Crown" is the New Zealand state). The *operator*, usually foreign-controlled, builds and runs the datacentre. *Anchor customers*, usually offshore, buy its capacity. The *chip-exporting state*, today chiefly the United States (US), licenses the hardware. *Domestic users*, meaning public services, researchers and firms, rent AI services on the open market. Each controls a different layer, and each layer can be withdrawn by someone different, as the table below shows.

| Layer | What can be withdrawn | By whom |
|:---|:---:|:---:|
| Energy | Supply and price | Generators, the grid, the weather |
| Land and jurisdiction | Consents, applicable law | The host state |
| Ownership and contracts | Priority, price, tenancy | The operator and its anchor customers |
| Chips | Supply and licences | The exporting state |
| Models and weights | Access and licence terms | Model vendors; export rules on closed models |
| Connectivity | International links | Accidents, disasters, states |

Table: Layers of the compute supply chain, and who can withdraw each. The host holds only the first two outright.

The host holds the first two layers outright. The question is whether, while it still can, it turns them into a claim on the third.

**A small host is not a small buyer.** As a *buyer*, a country of five million takes whatever price is offered. As a *host*, it supplies inputs the industry struggles to find elsewhere: cheap renewable power, a cool climate, land, stable law and, until recently, favourable export-control status. That gives the host bargaining power.

**The order of moves.** That power can be used only at a few points in a fixed sequence: the land-purchase screen, the resource consent and the power contract. Construction follows, and then the operator signs customer contracts that set who gets priority. Once the concrete is poured and those contracts are signed, the host has nothing left to trade. Its terms are whatever it wrote at the earlier stages.

**Why nobody asks.** In ordinary times everyone's interests line up. The host gets investment, jobs and power revenue. The operator sells capacity to the highest bidder. Domestic users rent from a competitive market at home and abroad. Nobody gains by raising the question of entitlement, so nobody does. In a shock, those interests split. The operator serves the contracts that pay it. The exporting state's rules apply whatever the host prefers. Domestic users without a reserved claim get whatever is left over. A clause that costs almost nothing to agree in ordinary times is impossible to obtain once the shock has arrived.

# New Zealand: The Case

**The granary.** In Makarewa, ten minutes north of Invercargill in the Southland region, Datagrid is building a NZ\$3.5 billion AI datacentre campus designed for 280 MW in its first phase [@onenews2026southland; @datacentresnz2026datagrid], which it has presented to officials as scaling to a gigawatt [@mbie2025datagrid]. Resource consent was granted in March 2026, construction began in August 2026, and the first phase is due in 2028 [@onenews2026southland; @datacentresnz2026datagrid]. A 15-year power-purchase option agreement with Mercury, a New Zealand generator, covers up to 140 MW, about half the first phase [@datacentresnz2026datagrid; @dcd2026mercury]. At full first-phase load the campus would use about 2,450 GWh a year. That is some 6% of the 40,583 GWh New Zealand consumed in 2025 [@mbie2026energy], and would make it the country's second-largest electricity user after the Tiwai Point smelter [@odt2026southland]. New Zealand's electricity is 88.5% renewable [@mbie2026energy], which is what makes the site attractive.

**Who owns it.** Datagrid was founded in 2021 by Rémi Galasso, founder of the Hawaiki subsea cable, and Malcolm Dick [@mbie2025datagrid; @odt2026southland]. The sole shareholder of its New Zealand general partner is registered in Singapore [@companiesnz_datagrid]. Singapore's BW Digital held about 37.5% until the founders' vehicle began buying it out in 2025 [@datacentresnz2026datagrid]. Mercury bought 12.7% for NZ\$53 million in July 2026 [@dcd2026mercury]. Mercury is a mixed-ownership company in which the Crown must hold at least 51% [@treasury_mercury; @pfa1989s45r], so the Crown holds an indirect stake of roughly 6.5% and a seat at the power contract. Control sits in Singapore; a minority lever sits in Wellington.

**Who it serves.** Datagrid has not disclosed its customers [@odt2026southland]. Reporting describes the capacity as sent offshore by subsea cable to serve overseas markets [@odt2026southland], through Datagrid's own planned cable to Australia [@datacentresnz2026datagrid]. Datagrid is not the only operator doing this. Sharon AI, an Australian provider of graphics processing unit (GPU) cloud capacity, has signed a five-year US\$1.32 billion contract to serve an unnamed global AI laboratory from New Zealand datacentres [@dcd2026sharon]. It expects more than 62,000 NVIDIA GPUs across its operations by mid-2027 [@techcapital2026sharon]. The pattern is clear: New Zealand's power is being contracted, through foreign operators, to foreign customers.

**What New Zealand asked for.** In December 2021 the Overseas Investment Office (OIO) approved Datagrid's purchase of 42.8 hectares of farmland. It judged the deal not to be a transaction of national interest, because it involved neither a government investor nor a strategically important business [@oio2021datagrid]. The conditions were five years of monitoring of jobs, contractors and spending [@oio2021datagrid]. None addressed access to the capacity the land would host. By contrast, Microsoft's 2020 datacentre land purchase did trigger a national-interest assessment, because Microsoft supplies government agencies [@oio2020microsoft]. New Zealand screened the *supplier to the state*; it did not screen the *granary*.

**The precedent New Zealand already has.** The country already knows how to write a national claim into a giant export load. Tiwai Point's power contracts, running to 2044, give the generators Meridian and Contact the right to call back up to 185 MW of the smelter's demand [@meridian2024nzas; @nzas2024tiwai]. In July 2024, with hydro lakes near record lows, the smelter cut 185 MW, about 4% of national consumption, to keep the grid supplied [@nzas2024tiwai]. Aluminium is energy exported in solid form; tokens are energy exported as data. The same call-back clause could protect New Zealand institutions from the second as it protects households from the first.

**Where the shocks would come from.**

- *Chips and controls.* The US AI Diffusion Framework of January 2025 put New Zealand in Tier 1, with licence-free access to advanced chips, and Singapore in Tier 2, with caps [@ashurst2025diffusion]. The US withdrew it on 13 May 2025 [@kirkland2025rescission]. Three weeks later, an officials' briefing for a meeting with Datagrid still cited Tier 1 status as a competitive advantage [@mbie2025datagrid]. A small country holds its export-control status at another government's pleasure. When a US directive in June 2026 led Anthropic to suspend two frontier models, they were suspended for every customer, New Zealand's included [@anthropic2026access].
- *A divided market.* China takes about a fifth of New Zealand's exports [@kiwibank2024china], while New Zealand sits within Western security arrangements. When a host's largest customer and its closest allies diverge, there are more ways for it to be squeezed.
- *The buyer pool.* Singapore froze new datacentre construction from 2019 to 2022 and now rations capacity through allocation calls [@morganlewis2026singapore]. Markets that cap their own capacity push demand elsewhere, and a Singapore-controlled campus in Southland is a natural destination for it, although nothing published shows that Datagrid's buyers are in Singapore.
- *Cables.* When the January 2022 eruption cut Tonga's only international cable, the country was largely offline for 38 days [@techxplore2022tonga]. Until Datagrid's cable lands, all of New Zealand's international cables land in the North Island [@datacentresnz2026datagrid].

**What New Zealand owns.** Little. The national AI strategy of July 2025 prioritizes adopting AI over developing it and says nothing about domestic compute [@mbie2025aistrategy]. REANNZ (Research and Education Advanced Network New Zealand) asked for proposals in November 2025 for national GPU capacity "at a scale not currently seen" in the country [@reannz2025rfi]. Microsoft and Amazon Web Services (AWS) operate cloud regions in New Zealand [@dcd2025aws], but they are rented on their owners' terms. The strongest sovereign capability may be the smallest: Te Hiku Media built speech recognition for te reo Māori (the Māori language) and released it under a licence restricting its use to the benefit of Māori [@winkless2026maori].

# The Famine Scenario, Tested

Each part of the granary analogy can now be checked against the record.

- *Full granaries, exported.* Supported. Two foreign-controlled operators are contracting New Zealand power and land to overseas markets and to an unnamed global laboratory [@odt2026southland; @dcd2026sharon].
- *Sold to undisclosed buyers.* Partly supported. Singapore's rationed market is a plausible buyer pool [@morganlewis2026singapore], but the one disclosed contract is with an unnamed global laboratory [@dcd2026sharon].
- *The locals go without.* In a shock, yes, because priority, price and export rules then decide, and no New Zealand institution holds a reserved claim. In ordinary times, no: New Zealand can rent from Australia and from local cloud regions.

The danger is not scarcity but the absence of entitlement. **New Zealand is not a small buyer. It is a landlord that has not yet written the lease.**

# Options for a Small State

Open-weight models are those whose trained parameters, or *weights*, are published, so anyone holding a copy can run and adapt them. Five instruments are available, set out in the table below. They protect against different shocks and cost very different amounts.

::: landscape
| Option | Protects against | Cost | Weakness |
|:---|:---:|:---:|:---:|
| **Model custody**: hold open weights, licences and fine-tunes nationally | Model withdrawal, licence changes | Low | Weights go stale [@somala2025consumer]; custody must be continuous |
| **Owned floor**: a national inference platform | Loss of priority, price shocks, withdrawal | Moderate | Chips still imported under foreign rules; depreciation |
| **Conditioned hosting**: reserved capacity and call-back rights in consents, power contracts and investment conditions | Loss of priority, emergency price shocks | Low to the Crown; negotiated | Must be agreed before construction |
| **Allied pooling**: reserved access in a partner's facilities | Local outages | Low to moderate | Depends on the ally's politics |
| **Distributed floor**: unified-memory machines in universities, agencies and firms | Total cut-off | Low per unit | Small models only |

Table: Options for a small state. The cheapest instruments are contractual, and conditioned hosting is the only one with a deadline.
:::

**Model custody** is the cheapest and most robust layer. Even the strictest US rule of 2025 controlled only *closed* models trained with more than $10^{26}$ operations; open-weight models were expressly excluded [@ashurst2025diffusion]. A small state can also build its own. Switzerland's Apertus, released with its weights, data and code, shows what a country of nine million can do [@epfl2025apertus]. New Zealand does not need to train a frontier model. It needs a national registry of open models it has the right to use and adapt, refreshed as they go stale.

**An owned floor** is affordable at New Zealand's scale. Canada's Sovereign AI Compute Strategy commits up to C\$2 billion [@ised2024canada]. Scaled to a population about one-eighth the size, that is roughly C\$250 million. REANNZ's procurement is the natural starting point [@reannz2025rfi]. The floor does not need to match Southland's ambitions. It needs to keep essential public services and research running when everything else is rationed.

**Conditioned hosting** is an instrument New Zealand has already used but has not yet applied to compute. Reserving 5% of Datagrid's first phase, 14 MW, would host about 6,000–7,000 GPUs, using the ratio in Sharon AI's announcement [@techcapital2026sharon]. Call-back rights like Tiwai's [@meridian2024nzas], written into a power contract to which a Crown-majority company is now a party [@dcd2026mercury; @pfa1989s45r], would cost little to the Crown or the operator in ordinary years.

**Verdict.** Not a gigawatt sovereign campus, but a layered floor: custody of the weights, a modest owned platform, and call-back rights on the granaries already being built. The cheapest sovereignty is written into contracts, not poured into concrete.

# What to Do Now

For small states, with New Zealand as the worked example:

1. **Hold the weights nationally.** Keep a public registry of open models the country has the right to use, with licences, checksums and local adaptations, and refresh it as models go stale.
2. **Write the lease before the concrete sets.** Make reserved capacity and emergency call-back rights a condition of resource consents, overseas-investment approvals and power contracts for AI datacentres: the Tiwai model, applied to tokens.
3. **Own a floor.** Size a national inference platform to keep essential public services and research running under rationing, not to compete with the largest cloud providers.
4. **Screen granaries, not only suppliers.** Treat large AI datacentres as strategically important infrastructure in investment screening, whoever their customers are.
5. **Keep two ways out.** Maintain diverse cable routes and at least one allied arrangement for reserved capacity, and test both.

# Related Work

Compute has been proposed as the main lever for governing AI [@sastry2024compute]. Digital sovereignty has been mapped as a contested political concept [@pohle2020sovereignty] and argued for as control over the digital layer of the state [@floridi2020sovereignty]. @lehdonvirta2024compute map where public-cloud GPUs sit, divide the world into compute-hosting, inference-only and compute-desert countries, and show that hosting compute strengthens a state's regulatory hand. National programmes now act on this: Canada funds sovereign compute [@ised2024canada], and Switzerland has released a fully open national model [@epfl2025apertus]. Sen's entitlement approach supplies the frame for access under scarcity [@sen1981poverty], and work on the Swedish famine links shortage, distribution and migration [@forsberg2023svalten; @karadja2019exit]. To our knowledge, no prior work applies the entitlement lens to a nation's access to compute built on its own soil, or describes the timing of the host's leverage as the deciding variable.

# Limitations and Disclosure

Datagrid's ownership, Mercury's stake and Sharon AI's contract are weeks or months old, and parts of the record rest on company statements and press reporting. Datagrid's customers, the New Zealand site of Sharon AI's contracted capacity and Datagrid's ownership after the founders' buy-out are not public. The export detail of the Swedish famine rests on a 1978 Swedish account cited through a secondary summary, and mortality estimates vary widely.

The author declares having no relevant or material financial interests that relate to the research described in this paper.

# Conclusion: A Landlord Without a Lease

A small country can host the world's compute and own none of it. It can supply the power and hold no claim on the tokens. New Zealand is building such granaries now, with its own renewable power, for customers overseas. Sweden in 1867 had grain and still had hunger, because a full granary feeds only those with a claim on it. Whether the coming AI build-out leaves small states as landlords or as tenants on their own land is being decided now, one consent and one power contract at a time. A country that hosts others' compute should make sure, before the concrete sets, that it holds a claim on some of it.

Four markers, on a horizon to October 2028, would test this argument:

- **Who buys Southland.** If Datagrid's and Sharon AI's anchor customers, once disclosed, are mostly New Zealand institutions, the granary thesis weakens; if they are mostly offshore, it holds.
- **A written lease.** If any New Zealand consent, power contract or investment condition for an AI datacentre reserves capacity or emergency priority for New Zealand users, conditioned hosting has been taken up. If none does, the window has largely closed.
- **A national floor.** Once REANNZ's GPU platform is procured, a platform able to serve essential public and research workloads under rationing confirms the owned-floor path; a token purchase does not.
- **Export-control status.** If new US rules re-tier countries or extend controls to open weights, custody and an owned floor become more urgent; continued open access makes them less so.

# References {.unnumbered}

::: {#refs}
:::

---
bibliography: content/papers/2026-10-09_who_owns_compute/references.bib
csl: tools/acm.csl
link-citations: true
...
