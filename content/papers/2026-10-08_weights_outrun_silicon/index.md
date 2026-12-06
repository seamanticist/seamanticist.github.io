---
title: "Weights Outrun Silicon: Weight Lifetime, Not Architecture, Decides Model-Specific Inference Chips"
author: seamanticist
date: 2026-10-08
abstract: |
  Two hardware paths now compete to run large language models (LLMs). One etches a single model's weights into silicon: Taalas's HC1 serves Meta's Llama 3.1 8B at about 17,000 tokens per second per user, two to three orders of magnitude faster than a desktop computer, and can run no other model. The other keeps weights as files and uses software to move them across memory that users already own. The choice decides not only speed, but who can change the model. We argue that fixed silicon lives or dies on how quickly a model's weights go stale, not on whether the transformer architecture has settled, and test the one-to-three-year weight lifetimes assumed by hardwiring proposals against HC1's release lag, benchmark progress and adoption lifespans. Within HC1's 19-month lag behind its model, an open model of equal size more than doubled its score on a graduate-level science benchmark, from 26 to 61. Frozen weights also push knowledge into the prompt, where fixed silicon is weakest, while community engines such as the khazlas-engine fork of llama.cpp stretch ageing consumer hardware through software alone. The two largest graphics processing unit (GPU) vendors are hedged across both paths: AMD has agreed to acquire Taalas, and NVIDIA has licensed Groq's inference technology and agreed to acquire Hugging Face. The fork is resolving into a hybrid stack: fixed silicon for narrow, stable workloads, and general-purpose improvement, with authorship of the model, in software the backyard tinkerer can change.
tags: [llm-inference, hardware-specialization, model-specific-accelerators, memory-hierarchy, open-weights]
---

# The Fork

A large language model (LLM) is, physically, a file of numbers: its *weights*. Running it means streaming those weights through a processor once for every *token*, or word fragment, that it produces. In 2026 the industry split over where those weights should live.

On the *silicon branch*, they are etched into the chip. Taalas's HC1 holds Meta's Llama 3.1 8B, a model of 8 billion parameters, in the wiring of a single die and serves it at about 17,000 tokens per second to each user [@taalas_hc1; @aufranc2026hc1]. On the *weights branch*, they stay a file, and the engineering effort goes into software that moves them cheaply between the memories a computer already has. That branch runs any model, on hardware people already own, at a fraction of the speed.

This paper follows the fork to where it leads. The next section shows what the silicon branch buys and what it gives up. The section after argues that the deciding variable is not whether the transformer architecture has settled, but how long one specific set of weights stays worth serving, and that this lifetime is shrinking. We then turn to the weights branch and to the people driving it: tinkerers extending old hardware through software. Finally, we show that the two largest graphics processing unit (GPU) vendors have bought into both branches. The conclusion is that the fork is becoming a merger, and that what is really at stake is who keeps authorship of the model.

# Silicon-etched models

HC1 stores its weights in mask read-only memory (mask-ROM), fixed during manufacture, and keeps a small static random-access memory (SRAM) beside it for working state [@dcd2026taalas]. Taalas's own measurements, with 1,000-token prompts and answers, put it at about 17,000 output tokens per second per user [@taalas_hc1].

The comparison that matters is with the alternative. Generating text for a single user reads every weight once per token, so speed is capped by memory bandwidth divided by model size. A 4-bit copy of Llama 3.1 8B occupies about 4.9 GB. A desktop reading it from ordinary DDR5 (double-data-rate, fifth-generation) memory manages about 16 tokens per second; the new unified-memory machines, in which the central processing unit (CPU) and GPU share one large pool, such as AMD's Strix Halo and NVIDIA's DGX Spark, about 55 [@register2025amd; @nvidia_dgxspark]. On the model it was built for, HC1 is two to three orders of magnitude faster. On any other model, it does not run at all.

That is the price of fixity, and it comes in three parts.

*The model cannot change.* After manufacture, behaviour can be steered only through the prompt and through low-rank adaptation (LoRA) adapters, small trainable matrices placed beside the frozen weights [@aufranc2026hc1]. To fit on the die, first silicon also uses an aggressive 3- and 6-bit quantization that Taalas admits costs quality [@aufranc2026hc1; @willison2026taalas].

*The model's knowledge is frozen.* Llama 3.1 8B's training data ends in December 2023; the model was released in July 2024 [@meta2024llama31card] and unveiled in silicon in February 2026 [@willison2026taalas]. Anything more recent must be retrieved and placed in the prompt.

*The prompt is where the chip is weakest.* To read a prompt, a model stores a key–value (KV) cache, the attention state for every token in context. For Llama 3.1 8B at 16-bit precision that is 128 KiB per token [@grattafiori2024llama3]: about 125 MiB for Taalas's 1,000-token benchmark, but about 16 GiB for the model's full 128,000-token window [@meta2024llama31card]. Taalas has not published HC1's SRAM capacity, but on a die given over mostly to weights, gigabytes per user are unlikely. This is the silicon branch's paradox: **frozen weights push knowledge into the prompt, and long prompts are where frozen silicon is weakest.**

# Silicon Can Wait for an Architecture, Not for Weights

Whether fixed hardware pays is an old question with a known answer. A chip built for one job wins when the job stays defined for longer than it takes to design, fabricate and pay off the chip; programmable hardware wins while the job keeps moving [@hennessy2019golden]. Studies of application-specific integrated circuits (ASICs) in datacentres made the rule precise: they pay off only when the workload's lifetime cost far exceeds the design cost and the chip clearly beats general hardware [@magaki2016asic; @khazraee2017moonwalk]. Bitcoin mining is the clean case, because its hash function has not changed since 2009 [@magaki2016asic]. Specialization also has a social cost: it splits computing into a fast lane for those whose work fits the chip and a slow lane for everyone else [@thompson2021decline].

Tesla's driving computer shows where the line falls for neural networks. Tesla built custom silicon because the network *operators*, the matrix multiplications and convolutions, were stable, while the networks running on them were updated over the air [@talpes2020tesla]. Specialize the operators; keep the weights soft.

HC1 goes one step further and specializes the weights. For the silicon branch, then, a settled architecture is not enough. Taalas changes only two mask layers per model [@dcd2026taalas], so a stable architecture buys it fast turnaround and nothing more. What decides its economics is **whether a given set of weights stays worth serving for longer than the chip's design-to-retirement cycle.**

Published hardwiring proposals answer that question by assumption: one plans yearly weight re-spins over a three-year model life [@liu2025hnlpu], another a refresh every one to two years [@li2026immutable]. The record answers it by measurement. HC1 reached the public 19 months after its model. Within that window, an open model of the same size more than doubled its score on GPQA (Graduate-Level Google-Proof Q&A) Diamond, a graduate-level science benchmark: Llama 3.1 8B scores 26; a distillation of DeepSeek R1 into Qwen3 8B, released nine months before HC1 appeared, scores 61 [@somala2025consumer]. Across more than 108,000 scientific papers citing LLMs, each later release year is associated with a useful lifespan about 23% shorter [@trisovic2026lifespan]. The architecture held still; the weights did not.

Nor is there a sign that weights are about to settle. Frontier capability on Epoch AI's Capabilities Index rose about 8 points a year before April 2024 and about 15 after [@epoch2025accelerated; @epoch2026accelerated], driven by reasoning models whose gains come from post-training and inference-time compute, not from new architectures [@epoch2026ecitrend]. A reanalysis finds a steady linear trend rather than an acceleration [@kedrosky2026reaccel]; a steady climb is still not a plateau. The context models can use effectively is growing faster still [@epoch2025context], which rewards large, cheap working memory, the opposite of what HC1 offers. And the consumer tier keeps pace: open models that fit on one consumer GPU match frontier performance within 6 to 12 months [@somala2025consumer].

The silicon branch's market is therefore real but narrow: workloads where the task itself defines "good enough", such as speech interfaces, classification, extraction and scripted assistants. For general-purpose models, **silicon can wait for an architecture. It cannot wait for weights.**

# Garage Tinkering

The weights branch starts from the opposite premise. In single-user generation, memory capacity and bandwidth set the limit, not arithmetic, and software can move that limit. Research systems showed how: by keeping rarely used parameters in host memory [@song2024powerinfer; @chen2025ktransformers; @sheng2023flexgen], by streaming them from storage [@alizadeh2024flash], and by reusing the KV cache of repeated prompts across requests [@kwon2023paged; @zheng2024sglang]. The newest builders of this branch are not labs. They are tinkerers in the slow lane, and they are making it faster without new silicon.

The khazlas-engine fork of llama.cpp, published in October 2026 under the MIT licence, is the case examined here [@khazlabz2026engine]. By the project's own measurements, it lets a GPU built into an ordinary CPU read weights from main memory at 96% of the speed it achieves on its dedicated memory, stretches a discrete GPU with 8 GiB of memory into a 40 GiB working tier, and, by caching repeated prompt prefixes, served 99.6% of its test workload's prompts without recomputation. These figures await independent reproduction. What matters is their form: none needs new hardware. Each is a change to how a desktop moves weights and KV state across memory it already has, shipped as code that anyone can build, modify and audit.

Old hardware matters because new hardware has become dear. Consumer DDR5 prices rose about 500% in a year as supply moved to artificial intelligence (AI) datacentres [@hwbusters2026ddr5]. The cheapest way into the weights branch is engine software on machines already in the drawer, at the cost of running models that trail the frontier by 6 to 12 months [@somala2025consumer].

Could the silicon branch reach the same desk? Bandwidth is no obstacle: with the KV cache on the chip, the host only exchanges tokens, about 68 KB/s at full speed. Power is: each HC1 card draws about 200–250 W and Taalas sizes the product as a ten-card server [@wardfoxton2026taalas; @morgan2026taalas], and HC1 has so far been sold only as a hosted service [@yang2026ertas]. A workstation card for one stable model is plausible. But it would change only the *placement* of the model, not its *authorship*. LoRA adapters steer a fixed model; they cannot raise its ceiling or rewrite what it knows. An open-weight model etched into silicon is open in licence and closed in practice [@widder2024open], and a fixed model shipped in millions of devices is a monoculture by construction, with known welfare costs when many decisions rest on one algorithm [@kleinberg2021monoculture]. **Ubiquitous fixed models would spread access and concentrate authorship in the same motion.**

Authorship matters even to a single user, because rented models change under their users. When GPT-5 launched in August 2025, OpenAI withdrew GPT-4o from ChatGPT and restored it days later after users cancelled subscriptions [@techrepublic2025gpt4o]; the measured behaviour of a model under the same name has drifted substantially within months [@chen2024chatgpt]; and in June 2026 Anthropic suspended two frontier models for every customer for nearly three weeks to comply with a United States export-control directive [@anthropic2026access]. Open weights in one's own custody, run by an engine one can change, turn such events from outages into inconveniences. The claim is not that local beats rented. It is that the tinkerer keeps a floor of capability no one else can switch off, and that improvements to that floor land in software anyone can write, fork and audit.

# Both Vendors, Both Branches

From outside, the fork looks like a contest. From the balance sheets of the two largest GPU vendors, it looks like a hedge.

AMD already sells Strix Halo to the weights branch. In August 2026 it agreed to acquire Taalas, planning products that pair Taalas silicon with its Instinct datacentre GPUs [@amd2026taalas]. Press reports anticipate a division of labour in which GPUs handle *prefill*, the reading of the prompt, and Taalas silicon handles *decode*, the generation of tokens [@newsbytes2026amd; @thakker2026explainx; @spheron2026amd]: the prompt paradox described earlier, patched with a GPU.

NVIDIA already sells DGX Spark to the weights branch. Its roughly US\$20 billion licensing deal with Groq, a maker of specialized inference chips, in December 2025 gave it a fixed-function option [@schuler2026implicator; @ostwal2026adweek]. In September 2026 it agreed to acquire Hugging Face, the main hub where open models are published and found, for US\$12.93 billion [@nvidia2026form8k].

Alliances between labs, clouds and chipmakers had been mapped before [@aguirre2024labs]; what is new is that they now span both branches and the hub between them. The near-term result is a hybrid stack, with GPUs for prompts and frontier models and fixed silicon for high-volume generation from stable models, sold by the same two firms.

Owning the hub does not set the pace of model change; labs and the open community do. It shapes discovery: which of Hugging Face's 1.86 million models [@laufer2025anatomy] are found, which become defaults, and which providers receive the traffic. NVIDIA has pledged that its hardware will not be required to use the hub [@huang2026hf]; analysts note that the pledge says nothing about ranking, search or routing [@schuman2026infoworld]. Open weights can be re-hosted anywhere. **What cannot be forked is default placement.**

# Related Work

The economics of specialization are well studied: domain-specific hardware as the main route to further performance [@hennessy2019golden], the break-even rule for ASICs [@magaki2016asic; @khazraee2017moonwalk], diminishing returns [@fuchs2019wall], the cost to users left in the slow lane [@thompson2021decline], and the way ideas succeed by fitting the hardware at hand [@hooker2021lottery]. Weight-fixed designs have been proposed [@liu2025hnlpu; @li2026immutable], and the memory-bound nature of generation [@pope2023scaling; @gholami2024memory], weight offloading [@song2024powerinfer; @chen2025ktransformers; @sheng2023flexgen; @alizadeh2024flash] and KV-cache reuse [@kwon2023paged; @zheng2024sglang] are mature topics. Work on openness treats release as a gradient [@solaiman2023gradient], weighs the risks and benefits of open weights [@kapoor2024societal], and shows that "open" AI rests on concentrated resources [@widder2024open]. This paper adds an empirical test of weight lifetime against the first weight-fixed chip in public use, the prompt paradox, and the link between the obsolescence economics of fixed silicon and the question of who keeps authorship of the model.

# Limitations and Disclosure

The AMD–Taalas and NVIDIA–Hugging Face agreements had not closed at the time of writing, and parts of the record rest on company statements and press reporting. HC1's performance and power figures are the company's own, from a single device, and its SRAM capacity is unpublished. The khazlas-engine figures are the project's own and have not been independently reproduced.

The author declares having no relevant or material financial interests that relate to the research described in this paper.

# Conclusion: A Merger, Not a Fork

October 2026 looks less like a fork than a merger. Fixed-model silicon and software-defined memory are becoming two layers of one inference stack, and the same two vendors are moving to own both layers and the hub between them. No general-purpose model is freezing; weights are changing faster, at the frontier and on the desk, which confines fixed silicon to narrow, stable work.

The contest that remains is over where improvement lives and who sets the defaults. Where improvement lives in open engines on hardware people already own, capability spreads and many people can check it. Where it lives in silicon and in placement chosen by a few, access spreads while authorship concentrates. The tinkerer's response is modest and available now: keep the weights you depend on, with their licences and checksums, in custody you control; prefer hardware whose improvements arrive as software; and watch what the new owners of the hub do with ranking and routing.

Four markers, on a horizon to October 2028, would show this argument wrong. AMD and Taalas etching a recent frontier-class model within about six months of its release would show weight churn to be a smaller barrier than argued here. Top open models holding their rank for longer, or usable context ceasing to grow, would weaken the case against freezing [@epoch2026ecitrend; @epoch2025context]. Measurable drift, or its absence, in how Hugging Face places non-NVIDIA providers will test the concern about default placement. And independent reproduction of the khazlas-engine figures, or their failure, will set the size of the tinkerer's lever.

# References {.unnumbered}

::: {#refs}
:::

---
bibliography: content/papers/2026-10-08_weights_outrun_silicon/references.bib
csl: tools/acm.csl
link-citations: true
...
