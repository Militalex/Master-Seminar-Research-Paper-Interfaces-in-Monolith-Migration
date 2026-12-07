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

= Methods
This works seeks to answer the in @table:research_questions stated research questions by applying a _Systematic Literature Review (SLR)_ which is a standardized and repeatable procedure in research proposed by #citeauthor(<kitchenham2004Procedures>).

The SLR methodology invented by #citeauthor(<kitchenham2004Procedures>) is divided into three phases: (1) Planning Phase, (2) Conducting Phase and (3) Reporting Phase.

== Planning Phase
Before a SLR can be performed it is necessary to confirm the need for such a review inside the research field. In order to achieve this a first AI-guided literature review with _backwards snowballing_ was performed. _Backwards snowballing_ is the procedure to find literature using the references of already found literature @wohlin2014Guidelines. Because SLRs cover typically other relevant reviews, all relevant SLR-Literature could be obtained applying the above mentioned procedure. The resulting and most relevant reviews are presented in @sec:existing_slrs.

=== Examining the research landscape
To examine the research landscape, an iterative search on the _ACM Digital Library_ was performed by constructing first Search Strings.

#note[
  - AI was helpful to supply Search Strings with synonym keywords
    - seems like research field may be scattered over several keyword synonyms
  - the in @fig:first_search_string presented Search String was the first search string that yielded to satisfying amount of results.
  - while examining literature abstracts, it was noticed that relevant literature often mentions microservice, monolith and migration keywords in abstracts whereas interface aspects may occur everywhere

  #include "/00 assets/figures/first search string.typ"
]

=== Search Strings

#note[
  == Planning Phase
  - Identify the need for a review and the development of a review protocol
    - leading to the development of research questions

  === Identify the Need for an SLR
  - Explain why your SLR is necessary?
  - Which gap does it close?
  - Which other Literature does exist (only coarse, in a nutshell, not detailed)?
  - Why would be an SLR beneficial for your area?

  === Specifying the Research questions
  - What are your research questions?

  === Defining and Evaluating the Review Protocol
  - Where and who has performed the SLR? Which university?
    - Who lead the SLR, who wrote the protocol and who performed the Evaluations?
  - What are your IC and ECs?

  == Review Phase

  === Selection of Primary Studies
  - Talk about your identified Keywords.
    - What were your initial keywords? What synonyms did you found?
  - Which Search Strings did you used?
  - Explain how you selected the studies. Which inner phases and refinements the studies went through?
  - What happened during the semester? Which meetings, how often you have meet with the supervisor?
  - Explain _Snowballing_. What iterations did you do applying snowballing?
  - How many Paper are included thank to snowballing
  - Provide a figure showing the progress the paper went through and show how many are discarded in each step.
  - Provide a table with all selected studies, including title, number, Type, Year and so on...

  === Analysis of the Data
  - Explain how you extracted the Data. Which Tools did you use?
  - What Data did you extract?
  - Which data was obvious and inviolable?
]

= Results

#note[
  Present the Results of your Literature Review
  == Stats over the selected studies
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