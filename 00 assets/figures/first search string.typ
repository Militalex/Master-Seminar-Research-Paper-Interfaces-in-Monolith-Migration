#import "../template-Functions-V1.3a.typ": *

#figure(
  contentBox[
    ```yasm
    [[Abstract: microservice*] OR [Abstract: micro-service*] OR [Abstract: micro service*]]
    AND
    [[Abstract: monolith*] OR [Abstract: legacy system*] OR [Abstract: legacy software*] OR [Abstract: legacy application*]]
    AND
    [[Abstract: migrat*] OR [Abstract: decompos*] OR [Abstract: moderniz*] OR [Abstract: refactor*] OR [Abstract: transformation] OR [Abstract: reengineering]]
    AND
    [[All: service interface*] OR [All: service contract*] OR [All: api design] OR [All: api specification] OR [All: api contract*] OR [All: interface design] OR [All: interface specification] OR [All: interface selection] OR [All: endpoint design] OR [All: service boundar*] OR [All: communication pattern*]]
    ```
  ],
  placement: top,
  kind: image,
  caption: [
    The first search string returned 85 results in the ACM Digital Library on 7th October 2026. The search string examines microservice, monolith and migration keywords in the abstract whereas interface aspects are allowed to occur everywhere.
  ]
) <fig:first_search_string>