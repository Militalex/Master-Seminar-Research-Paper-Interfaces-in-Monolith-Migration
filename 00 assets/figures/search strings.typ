#import "../template-Functions-V1.3a.typ": *
#set text(8pt)
#figure(
  table(
    columns: (1cm, 1fr, 1fr),
    align: center + top,
    [],[*Abstract-Search*],[*Full-Text-Search*],
    [*ACM*],[
      #contentBox[
      ```yasm
        [[Abstract: microservice] OR [Abstract: micro-service] OR [Abstract: "micro service"] OR [Abstract: "micro services"]]
        AND
        [[Abstract: monolith*] OR [Abstract: legacy]]
        AND
        [[Abstract: migrat*] OR [Abstract: decompos*] OR [Abstract: moderniz*] OR [Abstract: refactor*] OR [Abstract: transformation] OR [Abstract: reengineering]]
        AND
        [[Abstract: interface] OR [Abstract: api] OR [Abstract: communication] OR [Abstract: contract] OR [Abstract: endpoint] OR [Abstract: boundary]]
        ```
      ]
      #v(-1.5em)
      #align(left)[
        Search-String was applied on the _"ACM Guide to Computing Literature"_ containing more records from other digital libraries like Springer or ScienceDirect.
      ]
    ],[
      #contentBox[
      ```yasm
        [[Abstract: microservice] OR [Abstract: micro-service] OR [Abstract: "micro service"] OR [Abstract: "micro services"]]
        AND
        [[Abstract: monolith*] OR [Abstract: legacy]]
        AND
        [[Abstract: migrat*] OR [Abstract: decompos*] OR [Abstract: moderniz*] OR [Abstract: refactor*] OR [Abstract: transformation] OR [Abstract: reengineering]]
        AND
        [[All: interface] OR [All: api] OR [All: communication] OR [All: contract] OR [All: endpoint] OR [All: boundary]]
        ```
      ]
      #v(-0.35em)
      #align(left)[
        Search-String was applied on the _"ACM Full-Text collection"_ containing only records where full-text is available in ACM.
      ]
    ],
    [*IEEE*],[
      #contentBox[
        ```yasm
        ("Abstract":microservice OR "Abstract":micro-service OR "Abstract":"micro service" OR "Abstract":"micro services")
        AND
        ("Abstract":monolith* OR "Abstract":legacy)
        AND
        ("Abstract":migrat* OR "Abstract":decompos* OR "Abstract": moderniz* OR "Abstract":refactor* OR "Abstract":transformation OR "Abstract":reengineering)
        AND
        ("Abstract":interface OR "Abstract":API OR "Abstract":communication OR "Abstract":contract OR "Abstract":endpoint OR "Abstract":boundary)
        ```
      ]
    ],[
      #contentBox[
        ```yasm
        ("Abstract":microservice OR "Abstract":micro-service OR "Abstract":"micro service" OR "Abstract":"micro services")
        AND
        ("Abstract":monolith* OR "Abstract":legacy)
        AND
        ("Abstract":migrat* OR "Abstract":decompos* OR "Abstract": moderniz* OR "Abstract":refactor* OR "Abstract":transformation OR "Abstract":reengineering)
        AND
        ("All Metadata":interface OR "All Metadata":API OR "All Metadata":communication OR "All Metadata":contract OR "All Metadata":endpoint OR "All Metadata":boundary)
        ```
      ]
    ]
  )
)