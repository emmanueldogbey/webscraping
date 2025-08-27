library(rvest)

wjp = read_html("https://apply.workable.com/wateraid/j/F3E318CED8/")

wjp |> 
  html_elements("div") |> 
  html_children()

wjp |> 
  html_element(".cube") |> 
  html_text2()

# Dealing with Javascript heavy sites
# Rvest doesn't work
library(httr)
library(jsonlite)

# Get this URL from developer tools tab
# Under network section, filter by "Fetch/XHR"
# Check responses for correct API url
url = "https://apply.workable.com/api/v2/accounts/wateraid/jobs/F3E318CED8"
response = GET(url)

data = fromJSON(content(response, as="text"))
data$description
