library(jsonlite)


# 1: Get Data (iTunes Top 100)

url <- "http://ax.itunes.apple.com/WebObjects/MZStoreServices.woa/ws/RSS/topsongs/limit=100/json"
data1 <- fromJSON(url, simplifyDataFrame = FALSE)

songs <- data1$feed$entry
songs <- songs[1:20]
n <- length(songs)


# 2: iTunes Data

song_names <- sapply(1:n, function(i) songs[[i]]$title$label)

artist_names <- sapply(1:n, function(i) songs[[i]]$`im:artist`$label)

genres <- sapply(1:n, function(i) songs[[i]]$category$attributes$term)

prices <- sapply(1:n, function(i) {
  as.numeric(songs[[i]]$`im:price`$attributes$amount)
})


# 3: Data Frame

top20_df <- data.frame(
  iTunes_Rank = 1:n,
  Song = song_names,
  Artist = artist_names,
  Genre = genres,
  Price = prices,
  stringsAsFactors = FALSE
)

# 4: API Key

# You have to use your own API Key (Google Cloud) here for the project to work

api_key <- "Insert Your API Key Here"


# 5: Clean YouTube Data Function

get_youtube_data <- function(song, artist){
  
  # Clean Title
  song_clean <- gsub(" - .*", "", song)
  song_clean <- gsub("&", "", song_clean)
  song_clean <- gsub("[^[:alnum:] ]", "", song_clean)
  
  query_raw <- paste(song_clean, artist, "official music video")
  query <- URLencode(query_raw, reserved = TRUE)
  
  search_url <- paste0(
    "https://www.googleapis.com/youtube/v3/search?",
    "part=snippet&type=video&maxResults=1&q=",
    query,
    "&key=", api_key
  )
  
  search <- fromJSON(search_url)
  
  if(length(search$items) == 0){
    return(c(NA, NA))
  }
  
  vid <- search$items$id$videoId[1]
  
  youtube_url <- paste0("https://www.youtube.com/watch?v=", vid)
  
  stats_url <- paste0(
    "https://www.googleapis.com/youtube/v3/videos?",
    "part=statistics&id=",
    vid,
    "&key=", api_key
  )
  
  stats <- fromJSON(stats_url)
  
  if(length(stats$items) == 0){
    views <- NA
  } else {
    views <- as.numeric(stats$items$statistics$viewCount[1])
  }
  
  return(c(youtube_url, views))
}


# 6. Get YouTube Data

youtube_links <- c()
views <- c()

for(i in 1:nrow(top20_df)){
  
  result <- get_youtube_data(
    top20_df$Song[i],
    top20_df$Artist[i]
  )
  
  youtube_links[i] <- result[1]
  views[i] <- result[2]
  
  Sys.sleep(1)
}

top20_df$YouTube_URL <- youtube_links
top20_df$Views <- as.numeric(views)


# 7. YouTube Rank

top20_df$YouTube_Rank <- rank(-top20_df$Views, ties.method = "first")


# 8: Save CSV File

write.csv(
  top20_df,
  paste0("Top20_iTunes_YouTube_", Sys.Date(), ".csv"),
  row.names = FALSE
)


# 9: View

View(top20_df)
print(top20_df)