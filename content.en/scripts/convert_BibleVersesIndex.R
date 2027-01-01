

format_verses <- function(text) {
  lines <- if (length(text) == 1) strsplit(text, "\r?\n")[[1]] else text
  
  # Identify verse lines (skip reference headers containing chapter:verse)
  is_ref <- grepl("\\d+:\\d+", lines)
  
  # 1. Inline verse numbers: break the line before the span
  lines[!is_ref] <- gsub(
    "\\s+(\\d+)(?=\\s+[A-Za-z])",
    '\n<br><span style = "font-size: 0.5rem; vertical-align: super;">\\1</span>',
    lines[!is_ref],
    perl = TRUE
  )
  
  # 2. Verse numbers at the start of a line
  lines[!is_ref] <- sub(
    "^(\\d+)(?=\\s+[A-Za-z])",
    '<span style = "font-size: 0.5rem; vertical-align: super;">\\1</span>',
    lines[!is_ref],
    perl = TRUE
  )
  
  lines
}



passage <- "
Romans 11:33-36 KJV
33 O the depth of the riches both of the wisdom and knowledge of God! how unsearchable are his judgments, and his ways past finding out!
34 For who hath known the mind of the Lord? or who hath been his counsellor?
35 Or who hath first given to him, and it shall be recompensed unto him again?
36 For of him, and through him, and to him, are all things: to whom be glory for ever. Amen.
"

out <- format_verses(passage)

cat(format_verses(passage), sep = "\n")

#out <- cat(out, sep = "\n")

writeClipboard(out)
