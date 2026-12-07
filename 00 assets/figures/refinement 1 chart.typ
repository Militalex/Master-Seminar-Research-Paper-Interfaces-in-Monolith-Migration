#import "../template-Functions-V1.3a.typ": *
#v(1em)
#figure(
  barChart(
    showNumbers: true,
    ([Final], [ACM], [IEEE]),
    (180, 83, 97),
    (259, 95, 164),
    (137, 34, 97),
    (302, 144, 164),
    legend: ([Abstract-Search],[Full-Text-Search],[Duplicates],[De-duplicated]),
    legend_dy: -1.5em
  ),
  caption:[
    Amount of records obtained using the above described Abstract- and Full-Text-Search methodology. Furthermore, it shows the results from Refinement Step 1.
  ]
) <fig:refinement_1_results>