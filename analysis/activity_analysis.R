# Mouse activity
#test
# Import data ----

data_path <- "data/example_data.csv"
if (!file.exists(data_path)) {
  stop("Input not found. Run the script from the Project repository root.")
}
dat <- read.csv(data_path, stringsAsFactors = FALSE)

# QC ----

required_columns <- c("mouse_id", "batch", "group", "movement_per_hour")
if (!all(required_columns %in% names(dat))) stop("Missing input columns.")
if (anyNA(dat[required_columns])) stop("Missing values in required columns.")
if (anyDuplicated(dat$mouse_id)) stop("Mouse IDs must be unique.")
if (!is.numeric(dat$movement_per_hour) ||
    any(!is.finite(dat$movement_per_hour)) ||
    any(dat$movement_per_hour < 0)) stop("Activity must be finite and nonnegative.")
if (!setequal(unique(dat$group), c("CON", "SIS"))) {
  stop("Expected group labels CON and SIS.")
}
dat$group <- factor(dat$group, levels = c("CON", "SIS"))
dat$batch <- factor(dat$batch)

# Descriptive statistics ----

group_means <- aggregate(movement_per_hour ~ group, data = dat, FUN = mean)
print(group_means)

# Plot ----

dir.create("results", showWarnings = FALSE)
png("results/activity_by_group.png", width = 960, height = 640)
boxplot(
  movement_per_hour ~ group,
  data = dat,
  xlab = "Experimental group",
  ylab = "Movement events per hour",
  main = "Activity by group",
  col = c("grey85", "lightblue")
)
set.seed(42)
stripchart(
  movement_per_hour ~ group,
  data = dat,
  method = "jitter",
  vertical = TRUE,
  add = TRUE,
  pch = 16
)
dev.off()

# Linear models ----

unadjusted <- lm(movement_per_hour ~ group, data = dat)
batch_adjusted <- lm(movement_per_hour ~ group + batch, data = dat)
cat("\nGroup-only model:\n")
print(summary(unadjusted))
cat("\nBatch-adjusted model:\n")
print(summary(batch_adjusted))

#can i add that here
print(summary(unadjusted))

#another change is made 

print(summary(unadjusted)) # imporvement 3

# Export ----

write.csv(group_means, "results/group_means.csv", row.names = FALSE)
capture.output(summary(batch_adjusted), file = "results/batch_adjusted_model.txt")
capture.output(sessionInfo(), file = "results/session_info.txt")
