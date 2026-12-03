#import "/00 assets/preamble.typ": citeauthor

#figure(
  [
    #grid(
      columns: (1fr, 0.775fr),
      gutter: 1em,
      [
        #set align(center)
        #image("/00 assets/images/Monolith.jpg", width: 80%)
        (a) Monolithical Architecture
      ],
      [
        #set align(center)
        #image("/00 assets/images/Microservices.jpg", width: 80%)
        (b) Microservice Architecture
      ]
    )
    #v(1em)
  ],
  placement: top,
  scope: "parent",
  caption: [Difference between a _Monolithical Architecture_ _(left)_ and a _Microservice Architecture_ _(right)_. Original illustration by #citeauthor(<nockemann2025DomainDriven>).]
) <fig:monolith_vs_microservices>