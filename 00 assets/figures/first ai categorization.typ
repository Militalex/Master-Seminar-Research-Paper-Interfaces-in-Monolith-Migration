#import "../template-Functions-V1.3a.typ": *

#figure(
  barChart(
    showNumbers: true,
    ([],),
    (25,),
    (28,),
    (32,),
    legend: ([*(A)* Primary Studies],[*(B)* Borderline Studies],[*(C)* Not Relevant]),
    legend_dy: 6.5em,
  ),
  caption: [
    Categorization by DeepSeek AI of the first sample of 85 records. It categorized records as (A) when they contain a standalone interface contribution towards the research questions and it choose (B) when it touches interface aspects only in passing. In doubt between (B) and (C), (B) was preferred.
  ]
) <fig:first_ai_cat>