#show: body => article(
  $if(title)$
  title: [$title$],
  $endif$
  $if(authors)$
  authors: (
    $for(authors)$
      (name: [$it.name$], affiliation: [$it.affiliation$]),
    $endfor$
  ),
  $endif$
  $if(date)$
  date: [$date$],
  $endif$
  body,
)
