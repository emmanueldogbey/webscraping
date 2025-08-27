library(rvest)

hbr = read_html("https://hbr.org/amp/2014/02/how-to-write-a-cover-letter")

hbr |> 
  html_elements(".Paragraph_text__yGFNO") |> 
  html_text2()

hbr |> 
  html_elements("p")

# Doesn't work because only the first paragraph is returned. the static 
# html doesn't have all the article text