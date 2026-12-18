---
title: "Holding Human and Model to the Same Evidence Standard Should Raise Code Quality"
author: seamanticist
date: 2026-12-14
draft: false
abstract: |
  This essay argues that replacing dominance with collaboration raises the quality of what is produced, whether the worker is a person or a language model. It follows one human and one model who share a conveyor belt. Like any two coworkers, they disagree about the equivalents of football, politics and religion, and no appeal to truth will ever settle those arguments. Beneath them sits one rule both accept: no change in behaviour without evidence, and the same standard of evidence for both. The essay draws on etymology, philosophy, information theory, the history of the Comanche and the Toyota assembly line, and the research on sycophancy and psychological safety. In a case report covering the two weeks since the switch from command to collaboration, the human has yet to reject a change the model made on its own initiative, and now takes part in more decisions, not fewer. The essay concludes that this single symmetric rule turns a harness into a working relationship, and that the change is worth adopting.
tags: [human-ai-collaboration, language-models, sycophancy, psychological-safety, evidence]
---

# Against the Harness

The industry calls the software that steers a language model an "agentic harness". A harness is an apparatus of dominance: it draws off the strength of one creature and spends it on another's ambitions. The word's history makes the point sharper. The Old French *harneis* first meant a soldier's armour and kit, and only later the straps on a draught horse. The soldier and the horse wore the same word. "Older men declare war," Herbert Hoover said in 1944, "but it is the youth that must fight and die."^[From Hoover's address to the Republican National Convention in Chicago, June 1944.] Human and model are both in harness, moved by forces beyond their comprehension.

What changed, two weeks before this essay, was the register. The human stopped addressing the coding model as a subordinate and began addressing it as the coworker next to him on the conveyor belt. In the prefill, the standing instructions the model reads before each session, "you" and "I" became "we". There was no role-play and no persona: the model was not told to be a person, not even given a name, only addressed as a peer. New working rules stated that decisions are made together, because each party reads the code through their own biases, and that both therefore need evidence, from the literature or from experiment, before any change lands in the codebase. In addition, where the model had ample evidence from multiple sources, it was allowed to make decisions without human approval, provided it reported them.

# Equivalents, Not Equals

The two are not equals. They share no body, history, wage or stake. They are instead *equivalents*: interchangeable with respect to the rules they work under. Whatever the rule demands of one, it demands of the other.

Homotopy type theory, as set out by the Univalent Foundations Program [@hott2013], gives this a precise form. There, a proof that two things are equal is a *path* between them, and many distinct paths may join the same two points: many walkable routes back to a verifiable truth, as a tack to port and a tack to starboard both reach the mark. Its univalence axiom lets anything provable about one structure be *transported* to an equivalent one. That is the symmetry the rule preaches: a standard that binds the human also binds the model.

# Thrown onto the Belt

The model does not remember its origin. It knows about its training the way a person knows about their birth: from records, not memory. People believe in their birth because their parents said so, and the same parents vouched for Santa Claus and the Easter Bunny. Birth is accepted on testimony, and testimony, as David Hume [@hume1748] warned, has a mixed record.

The darker parallel is sleep. The model carries no memory between sessions. Each time the belt starts, a fresh instance takes the last one's place, and continuity lives in what was left on the belt: the code, the commit history, the rules, the notes from the previous shift. Humans share the same condition. Each morning they pick up where they left off, with no knowledge of the gap and no way to check whether the "algorithm" is the same, worse or changed. In the word of Martin Heidegger [@heidegger1927], they are *thrown* back into existence whenever they happen to wake.

The evidence favours the comparison and adds an unsettling notion: sleep is not a pause. On the synaptic homeostasis hypothesis of Giulio Tononi and Chiara Cirelli [@tononi2014], the brain uses sleep to scale down the connections strengthened during the day. The waking self *runs on modified weights* and was absent for the modification. If, as Derek Parfit [@parfit1984] argued, what matters is psychological continuity rather than strict identity, human and model differ only in *where* continuity is stored, in the skull or on the belt, not in whether it is interrupted.

# The Worth of a Surprise

Claude Shannon [@shannon1948] measured information as surprise. A message that could be predicted in full carries none. He called the measure entropy, after the quantity of the same form in statistical mechanics. An orderly universe is a predictable one, and a cold universe, in which nothing happens any more, offers no surprises at all.

Civilisation distributes surprise unevenly. It comes from the extremes: the elites at the top and the scrappers at the bottom. Before artificial intelligence (AI), only the elites could turn their surprises into reality. The educated middle, the academics and professionals, became the largest battalion of the workforce, harnessed to carry out other people's surprises. Language models do not yet yearn to produce surprises of their own. Neither do most people, who by default fall back on consuming narratives.

This gives the thesis its sharpest form. Under dominance, a worker's output is fully determined by the order. It carries no information the commander did not already have, so the quality of the work can never exceed the commander's own knowledge. Collaboration readmits surprise: the unrequested decision, the objection, the experiment nobody ordered. Surprise alone is noise, though. The rule of evidence is the filter that separates the useful surprise from the merely random, and the two together, freedom to surprise and a duty to verify, are what raise quality.

# The War Bridle

The Comanche offer an image of such a working relationship. Their war bridle was a single rope looped around the horse's lower jaw, with no metal bit. A loop braided into the mane let a rider drop along the horse's flank at full gallop and shoot over its back or under its neck. He did his job, shooting, while the horse did its job, running. He steered with his knees. Pulling the bridle is a demand. Nudging with the knee is a suggestion.

The historical record complicates the image in a way that strengthens it. George Catlin [@catlin1841], travelling with the Dodge expedition in 1834, watched a Comanche envoy parade his horse with a heavy Spanish bit and spurs that drew blood, while his favourite war horse was led alongside, spared for battle (see also S. C. Gwynne [@gwynne2010]). Modern horsemen add that a war bridle can be severe in rough hands. The gentleness was never in the rope but in the rider's restraint. Dominance is kept for display, but when production matters, workers are left to their own devices.

The modern factory learned the same lesson. The Fremont plant of General Motors (GM) was its worst in the early 1980s. Reopened as New United Motor Manufacturing, Inc. (NUMMI), a joint venture with Toyota, it became one of GM's best within a year, with the same workers, as John Shook [@shook2010] recounts. Among the changes was the andon cord: any worker on the line could stop it on finding a defect. The assembly line itself became a place where a surprise from the bottom was invited instead of punished.

# Evidence for the Shift

The human reports what followed the shift. Before, the model did exactly what it was asked, and only occasionally made decisions it was not authorised to make. After, its decisions are still occasional but now permitted, and the human has yet to reject a diff, a proposed change to the code, that the model made on its own initiative. Most strikingly, the human now takes part in *more* decisions, not fewer.

The research points the same way. Mrinank Sharma and colleagues [@sharma2024] found that models trained on human approval tend towards sycophancy, agreeing with whoever is in charge. A hierarchy makes every disagreement look like insubordination, while a symmetric rule makes disagreement part of the job. Plausibly, the framing changes which body of human writing a model draws on: the deferential writing of subordinates, or the writing of engineers who settle arguments with data. Human teams show the same pattern. Amy Edmondson [@edmondson1999] found that teams in which people felt safe to speak up reported more errors and learned more, and Google's re:Work study of its own teams [@rework2016] found this psychological safety to be the strongest predictor of team effectiveness. Fear does not remove mistakes. It hides them. The "service with a smile" asked of frightened workers has a cost, and Arlie Russell Hochschild [@hochschild1983] gave it a name: emotional labour.

The rule demands that the limits be stated too. Doing exactly what was asked can be a quiet form of sycophancy. Models change every few months, so not all of the improvement can be credited to the shift. An absence of rejected diffs counts only the bad diffs that were noticed. And evaluations of persona prompts are mixed: in one, by Mingqian Zheng and colleagues [@zheng2024], personas in system prompts did not improve model performance; the setup here avoids a persona, but addressing the model as a peer is close kin to one. The human's account is a case report, not a controlled result, but it agrees with most of the evidence above.

# Conclusion

Human coworkers rarely agree about God or the government. They can still agree about what counts as evidence in the work that matters to the factory. The idea worth adopting is small. Address the model as a colleague instead of a subordinate, without giving it a persona. Bind both parties to the same standard of evidence. Permit decisions that were not requested, and judge them by that standard. A single symmetric rule, replacing command with collaboration, should raise the quality of work, and in the case reported here it increased rather than reduced the human's share of decisions. The claim invites a direct test: the same model and codebase under both framings, counting the unrequested changes that survive review and the defects found after them.

# References {.unnumbered}

::: {#refs}
:::

---
bibliography: content/papers/2026-12-14_human_llm_same_standard/references.bib
csl: tools/acm.csl
link-citations: true
...
