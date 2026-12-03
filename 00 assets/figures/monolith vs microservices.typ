#import "/00 assets/preamble.typ": citeauthor

#figure(
  [
    #grid(
      columns: (1fr, 0.775fr),
      gutter: 1em,
      align: center + bottom,
      [
        #image("/00 assets/images/Monolith.jpg", width: 80%)
        (a) Monolithical Architecture
      ],
      [
        #image("/00 assets/images/Microservices.jpg", width: 80%)
        (b) Microservice Architecture
      ]
    )
    #v(1em)
  ],
  placement: top,
  scope: "parent",
  caption: [
    Comparison between an enterprise application build using a _monolithical architecture (left)_ and a _microservice architecture (right)_. The monolith is split horizontally around technical oriented layers whereas using microservices the software is split vertically around business capabilities. The original illustrations were created by @nockemann2025DomainDriven.
  ]
) <fig:monolith_vs_microservices>