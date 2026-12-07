#import "../00 assets/preamble.typ": *

#show: template-setup.with(
  doc-title: [Interface Design after Monolith Decomposition during the Migration to Microservices:\ A Systematic Literature Review],
  doc-abstract: [

  ],
  render-notes: false,
)

= Introduction
In software engineering of business applications, the resulting software product have traditionally been built as a single deployable unit. This architectural style is known as _monolithic architecture_, or simply a _monolith_. @lewis2014Microservices @abgaz2023Decomposition

Such applications have often been organised around technical layers, such as _user interface (UI)_, _business logic_ and _database_ @lewis2014Microservices. The left-hand side of @fig:monolith_vs_microservices illustrates an application build as a monolith.

Even small changes to a monolith can require the coordination across multiple teams which is relevant to _Conway's Law_ quoted in @quote:conways_law. _Conway's Law_ states that the structure of a system tends to reflect the communication structure of the organization that designs it.

#include "../00 assets/figures/conways law.typ"

As monoliths grow in size and complexity, their inner components can become highly coupled and have low cohesion. _High coupling_ means that components depend heavily on one another, while _low cohesion_ means that a component does not fullfil a single responsibility but groups several together. These properties can make changes more difficult and can negatively affect desired qualities such as _scalability_, _maintainability_ and _deployability_. @lewis2014Microservices @abgaz2023Decomposition

The _microservice architectural_ style, or simply _microservices_, aims to address the above mentioned limitations. As illustrated on the right-hand side of @fig:monolith_vs_microservices, it decompose a system into relatively small services organized around business capabilities. Each component is intended to be independently deployable and capable of being maintained and scaled individually. @lewis2014Microservices @abgaz2023Decomposition

Organizations with a large and complex monolith may consider migrating it to a microservice architecture @abgaz2023Decomposition. However, this migration is a resource-intensive task: it involves identifying service boundaries and decomposing the monolith, then packaging service candidates into deployable services with defined interfaces, commonly exposed through application programming interfaces (APIs).

According to #citeauthor(<trabelsi2025Systematic>) some migration phases, including service identification and decomposition, have received more research attention than later activities such as packaging service candidates and generating the code needed for their interfaces and APIs.

#include "../00 assets/figures/monolith vs microservices.typ"

#todo[Complete the research-background overview: summarize the state of research and the scope and findings of the relevant SLRs.]

An initial search for related reviews conducted of this study did not identify an dedicated SLR focusing on service interfaces in the context of monolith-to-microservice migration. Defining and implementing interfaces for service candidates is an important step in making those candidates functional microservices. However, the literature identified so far appears to mention interface-related aspects more often in passing than to examine them as a primary focus. #todo[Support this research-gap statement with the completed review of related SLRs.]

This study therefore conducts a _systematic literature review (SLR)_ to examine interface design during the monolith-to-microservice migration. It addresses the research questions presented in @table:research_questions.

#include "/00 assets/figures/research questions.typ"

#todo[
  == Methodology section
  - Summarize how the SLR was conducted.
  - Report the number of included primary studies.

  == Results section
  - Summarize the main findings.

  == Paper structure
  - Briefly describe the organization of the paper.
]

= Background and Related Work
== Monolith vs. Microservices
#note[
  === Monoliths @lewis2014Microservices
  - *Enterprise Applications often consists of three main parts:*
    - User Interface (UI)
    - Server-side application
    - Database (DB)
  - *Monoliths are built as one single deployable unit*
    - all logic for handling a request runs just in a single process
    - any (even small) changes involve building and deploying a new version of the entire application
    - people are facing frustrations with monoliths as applications are more deployed to the cloud
  - *Monoliths are horizontally scalable* by deploying multiple instances of the monolith itself rather scaling of single parts of the monolith is not possible
  - *Monoliths struggle over time to maintain a good modular structure*
    - using just the provided features of the used programming language to divide and structure the application
    - hard to keep changes being only limited to one module/place in code
      - often affects many places in the code

  === Monolithical Architectures
  In Software Engineering of business applications, the architecture and organization of software components are playing a pivotal rule to enable desired features like _scalability_, _maintainability_ and _deployability_.

  As software become more and more complex these features are more and more less achieved due to the predominant implementation of _Monolithical Architectures_ @abgaz2023Decomposition.

  _Monolithtical Architectures_ decompose the software according horizontal and technical oriented layers, which is illustrated in @fig:monolith_vs_microservices. Between these layers are often lots of dependencies resulting in a loss of flexibility whenever the software have to be adapted hindering _deployability_ and _maintenance_. @lewis2014Microservices

  Monoliths are traditionally built as a single unit which can only be deployed and scaled as single unit. Therefore the deployability and scalability using a Monolithical Architecture is limited. @abgaz2023Decomposition
  #todo[Letzten beiden Abschnitte anpassen]

  As the requirements towards the software are evolving there is need for software to be flexible, adaptable and deployable without influencing other parts of the software.

  === Microservices @lewis2014Microservices
  - The authors #citeauthor(<lewis2014Microservices>) proposed the following description: @lewis2014Microservices #quote(block: true)[
    _"The microservice architectural style is an approach to developing a single application as a suite of small services, each running in its own process and communicating with lightweight mechanisms, often an HTTP resource API [today often a RESTful API @garriga2018Taxonomy]. These services are built around business capabilities and independently deployable by fully automated deployment machinery. There is a bare minimum of centralized management of these services, which may be written in different programming languages and use different data storage technologies."_
  ]
  - seeks to build applications as suites of services
  - services seek to be independently deployable and therefore scalable
    - Microservice adds an opportunity for more granular release planning
    - Can speed up release process
  - each service may use different programming languages and technology stacks to fit their central business capability the best

  #figure(
    image("/00 assets/images/Scaling of monoliths and microservices.png", width: 75%),
    caption: [Difference in scaling of monoliths and microservices. @lewis2014Microservices],
    placement: auto,
    scope: "parent"
  )

  === Microservice Architecture
  Due to the downsides of Monolithtical Architectures, researchers has reached out to other software paradigms @daoud2020Automatic.

  _Microservice Architectures_ seeks to overcome the shortcomings of monoliths and have therefore gained significant attraction @garriga2018Taxonomy @abgaz2023Decomposition. The core idea behind this novel kind of software organization is to decompose the software vertically along enterprise business capabilities as illustrated in @fig:monolith_vs_microservices.

  #citeauthor(<lewis2014Microservices>) described the _Microservice Architecture_ as follows: #quote(block: true)[
    "The microservice architectural style is an approach to developing a single application as a suite of small services, each running in its own process and communicating with lightweight mechanisms, often an HTTP resource API [today often a RESTful API @garriga2018Taxonomy]. These services are built around business capabilities and independently deployable by fully automated deployment machinery. There is a bare minimum of centralized management of these services, which may be written in different programming languages and use different data storage technologies."
  ]

  Microservices are typically build in a way that they encapsulate one single business capability which can encompass:

  + User-Interface (UI) technology
  + Business logic
  + Database technology

  Microservices seek to be as independent as possible by trying to minimize dependencies to other services. Therefore they can be maintained, adapted and deployed individually which satisfy more adequate companies desire for agile software development. #todo[Quelle?]
  - microservice architectures are distributed and favour the decomposition of systems into various independent components which may invoked as required @abgaz2023Decomposition
  - benefits: increased scalability and improved deployment frequency @abgaz2023Decomposition

  === Team Management @lewis2014Microservices
  #quote(block: true, attribution: [Conways Law])[_"Any organization that designs a system (defined broadly) will produce a design whose structure is a copy of the organization's communication structure."_]
    - this means the decomposition of teams and their communication structure will become mirrored in the resulting software architecture
  - *Splitting around technical Layers:* Management often focus
    to split large application according technology layer leading to UI Teams, Server-Side-Logic Teams and Database Teams
    - even simple changes can result in a multi-team project resulting in scattered logic
  - *Splitting around business capabilities:* when teams become
    decomposed around business capabilities where each team include the full range of skills (From UI specialists to DB specialists) allowing them to use the full software stack (UI, BL and DB) this will result according Conway's Law in a software which is as well organized around business capabilities
    - explicit separation which is enforced due to the usage of service components make its easier to keep team responsibilities boundaries clear
]

== Migration
#note[
  - companies which have implemented monolithical architectures may consider to migrate to a Microservice Architecture
  - for companies with existing monolith-based system it is a challenge to decompose their system into coherent microservice-based implementations @abgaz2023Decomposition
    - may require existing application experts to devote a considerable volume of time @abgaz2023Decomposition
  - migration involves identifying service boundaries and packaging them into self-contained microservices with defined APIs @trabelsi2025Systematic
  - effective migration require robust strategies for deploying microservices and guaranteeing desired features like scalability, security and fault tolerance @trabelsi2025Systematic
  - the authors #citeauthor(<abgaz2023Decomposition>) presented as a result of their research question to identify the primary phases of monolith-to-microservices decomposition the following phases:
    + *Input Collection:* Acquire data that describes the essential characteristics of the monolith application e.g. domain models, codebases, log files or code versions.
    + *Monolith Analysis:* Focus on filtering and transforming the collected data into a representation being suitable for subsequent phases. It may include multiple stages of analysis including domain analysis and static analysis of code to extract structural relationships. Dynamic Analysis and Version Analysis focus on enriching the relationships with frequencies and associations.
    + *Microservice Identification:* Uses heuristics to guide the microservice identification process by partitioning the monolith into microservice candidates. Often clustering algorithms are widely used to extract microservices. They represent the monolith as a graph or matrix and treat the identification problem as a clustering problem.
    + *Microservice Optimisation:* This phase may not be implemented, but in case this phase is executed this approach first generate large pools of possible microservice partitions and seeks to select the optimal partition.
    + *Microservice Evaluation:*
    + *Microservice Deployment:*

  === Migration Techniques
  - decomposing software into smaller parts have always been a challenge in software engineering and remains a complex and resource intensive task @gysel2016Service @trabelsi2025Systematic
  - decomposition sometimes focussed on supporting migration engineers in the microservice identification phase by for analyzing the applications domain @abgaz2023Decomposition
  - other techniques may involve analyzing source code, execution traces and version related information @abgaz2023Decomposition
  - existing published material tends to focus on addressing specific scenarios, domains or programming languages @abgaz2023Decomposition
  - monolith decomposition remains at an early stage and remains a complicated and expensive task event though it has gained more attracrion @abgaz2023Decomposition
    - lack of integrated, comprehensive data collection and analysis methods with respect to crucial monolith aspects
    - lack of comparison between various decomposition methods
    - insufficient tool support, standardized metrics and datasets

  ==== Domain-Driven Design (DDD)
  - let migration engineer analyse and identify application's domain using techniques like _Domain-Driven Design (DDD)_ to obtain service boundaries @gysel2016Service
  - DDD is a collection of abstract concepts helping to model complex and large software with respect to the domain @nockemann2025DomainDriven #todo[In Seminararbeit DDD vielleicht genauer erklären und hier nur kurz]

  ==== Machine Learning (ML) @trabelsi2025Systematic
  - ML offer a promising avenue to tackle the manuel intervention and adaptability challenges
    - ML can further improve service boundary identification, analysing interdependencies and predicting failures
      - can assist in automating repetitive and error-prone tasks such as clustering related components or optimising deployment strategies
    - ML perform well in processing large and complex datasets and can uncover invisible patterns
    $=>$ can support decision-making processes which would be otherwise difficult to achieve with traditional methods
]

=== Migration Phases
#note[
   === Migration Strategies (according #citeauthor(<abdellatif2021taxonomy>))
  The authors #citeauthor(<abdellatif2021taxonomy>) suggest three general strategies of migrating a legacy system into a SOA: _top-down-_, _bottom-up-_ and _hybrid strategies_

  //#include "../00 assets/mindmaps/Migration Strategies according Abdellatif.typ"

  === Domain-Driven Design (DDD)
  #todo[DDD Buch verwenden und referenzieren]
  - tactical design and strategiel design
  - tactical design defines how the domain model is composed #todo[Beispiel einbauen?] and to identify bounded Contexts
  - strategiel design defines how the bounded contexts communicates
]

== Microservice Interfaces

== Existing SLR's <sec:existing_slrs>

= Methodoloy
This study addresses the research questions in @table:research_questions through a _systematic literature review (SLR)_. It follows the standardized and repeatable procedure described by #citeauthor(<kitchenham2004Procedures>), which is divided into three phases: (1) Planning, (2) Conducting, and (3) Reporting.

All phases were conducted by one master's student in computer science at Bonn-Rhein-Sieg University of Applied Sciences as part of a required master's seminar.

== Planning Phase
Before conducting an SLR, the need for a new review should be assessed. To explore the field and locate related reviews, an initial AI-guided literature search was performed, followed by _backward snowballing_: identifying potentially relevant studies by examining the references of studies already found @wohlin2014Guidelines. This exploratory step informed the assessment of the review's need. The most relevant reviws identified are discussed in @sec:existing_slrs.

To further examine the research landscape and assess whether sufficient literature might be available to answer the research questions, an iterative search was conducted in the _ACM Digital Library_ while constructing initial search strings.

DeepSeek AI#footnote[The exact model could not be determined.] helped identify synonyms for the searchh strings. During this exploratory search, relevant studies were observed to mention monolith, microservice and migration concepts in their abstracts, while discussion of interface related aspects could only appear in the full text. The initial search string shown in @fig:first_search_string was designed to reflect this pattern and returned 85 Records.

#include "/00 assets/figures/first search string.typ"

To obtain a first indication of whether the 85 records might contain enough information to address the research questions, an AI-assisted categorization was performed using the same AI service as mentioned before. The results are shown in @fig:first_ai_cat. A record was classified as a (A) primary study if it appeared to make a substantive contribution concerning interfaces relevant to the research questions, or as a (B) borderline study if it addressed interface aspects only in passing. When there was uncertainty between the categories (B) and (C), the AI assigned category (B).

These preliminary results suggest that there may be enough literature to proceed with the SLR. This AI-assisted categorization served only as initial estimate. The following subsections describes how the SLR is conducted.

== Conducting Phase
After the need for the SLR  and the availability of relevant literature was confirmed., the review proceed with searches across selected digital libraries. Records were then collected, deduplicated, and assessed against the inclusion and exclusion criteria.

#include "/00 assets/figures/first ai categorization.typ"

=== Search Setup <sec:search_setup>
The final search strategy was based on the approach illustrated in @fig:first_search_string. It searches for monolith, microservice, and migration terms in abstracts, while interface-related terms were searched across the full text.

This sensitive search was combined with a more precise search that also restricted interface-related terms to abstracts. The two searches were intended to identify and access primary student more easily and faster without retaining potentially relevant borderline studies.

In this paper, the precise strategy is called the _abstract search_ and the sensitive strategy the _full-text search_. Only the search fields used for the interface-related terms were toggled between abstract-only and full-text search.

In the following paper the precise search strategy will be called _Abstract -Search_ and the sensitive strategy will be called _Full-Text-Search_ where it is important to note, that only the interface keywords are toggled between abstract-only and full-text-search.

The complete search setup, including the exact search strings, is provided in @sec:appendix_search_setup.

=== Used Digital Libraries
The final searches were conducted using the _ACM Digital Library#footnote[#customLink("https://dl.acm.org/")[https://dl.acm.org/]]_ and _IEEE Xplore#footnote[#customLink("https://ieeexplore.ieee.org/Xplore/home.jsp")[https://ieeexplore.ieee.org/Xplore/home.jsp]]_.

_Springer#footnote[#customLink("https://link.springer.com/")[https://link.springer.com/]]_ was also considered because it returned promising results during exploration. However, its search interface did not allow terms to be restricted to abstracts, which resulted in many records outside the scope of this review. Rather than conduct a separate search using Springer, the ACM abstract search was extended to the _ACM Guide to Computing Literature_.

Compared with the _ACM Full-Text collection_, the Guide provides broader bibliographic coverage and includes records discoverable through other digital libraries, including Springer and provides abstracts rather than full text. This offered a practical compromise: the search could be extended to encompass multiple digital libraries without a dedicated search and circumvent Springer's missing feature to restrict keywords to abstracts.

=== Refinement Setup
After the searches described in @sec:search_setup, the records passed through the following refinement steps:

#[
  #set enum(numbering: num => {
    [*Ref. #num:*]
  })
  1. Merge the search results and remove duplicates.
  2. Screen titles against the inclusion and exclusion criteria (ICs/ECs).
  3. Screen abstracts against the ICs/ECs.
  4. Screen introductions/conclusions against the ICs/ECs.
  5. Read the full text and make a final eligibility decision.
  6. Perform snowballing and assess the resulting records through refinement steps 1-5.
]

The flow chart in @fig:refinement_setup summarizes the refinement process, including the results at each stage.
The records were managed using the reference manager Zotero#footnote[#customLink("https://www.zotero.org/")[https://www.zotero.org/]].

#todo[Clarify whether a separate quality step was performed; if not, explain why no such step was included.]

=== Inclusion and Exclusion Criteria
The following inclusion and exclusion criteria were applied during the refinement steps:

#include "/00 assets/figures/inclusion criteria.typ"
#include "/00 assets/figures/exclusion criteria.typ"

A study was eligible only if it met all inclusion criteria and none of the exclusion criteria.

=== Data Extraction

#todo[
  - Describe how data were extracted and which tools were used.
  - Specify the data items recorded from each included study.
  - Explain how ambiguous or missing data were handled.
]

== Reporting Phase
In the reporting phase, data extracted from the primary studies are synthesized and presented in an accessible form, including visualizations such as flow charts and bar charts.

= Results
#include "/00 assets/figures/refinement setup.typ"
#include "/00 assets/figures/other sources chart.typ"
#include "/00 assets/figures/refinement 1 chart.typ"
#note[
  Present the Results of your Literature Review

  == Results of the Refinements
  The bar chart in @fig:refinement_1_results illustrates the search results per used digital library whereas it also includes the results of the first refinement step which is discussed in the next subsection. The chart in @fig:other_sources shows the distribution of other sources of the ACM Abstract-Search using the above mentioned _ACM Guide to Computing Literature_.

  == Stats over the primary studies
  === Temporal distribution of the studies
  - Provide a stats about paper per year

  === Publication venue
  - Which are the (Main-) Conferences, Journals usw...?
  - Which are the search platforms?
]

= Discussion

= Conclusion

#bibliography("/00 assets/refs.bib", style: "ieee", title: [References])

#include "appendix.typ"