# Research question:
# How is the price of McDonald's menu items related to
# calorie content and the number of nutrients to limit?

# Step 0: load packages ----
library(tidyverse)
library(knitr)
library(kableExtra)

# Reading the McDonald's Specific Data
mcd_raw <- read.csv("Datasets/mcdonalds_menu.csv")

# Copy of Fast Food Data with McDonald's Item Name Change
ff_raw <- read.csv("Datasets/fastfood_calories_renamed.csv")

# Cleaning the McDonald's Menu Data
mcd <- mcd_raw |>
  select(-calorie_density, -price_history) |>
  mutate(
    # "high" means 20% or more of the FDA daily value
    high_sodium = sodium_mg >= 460,
    high_sat_fat = saturated_fat_g >= 4,
    high_sugar = sugars_g >= 10,
    nutrients_to_limit = high_sodium + high_sat_fat + high_sugar
  )

# Clean the fast food data
ff <- ff_raw |>
  select(-X, -salad, -vit_a, -vit_c, -calcium) |>
  distinct() |>
  rename(item_name = item)

# Remove the circle R symbol from item names
ff <- ff |>
  separate_wider_delim(
    cols = item_name,
    delim = "®",
    names = c("name_a", "name_b"),
    too_few = "align_start",
    too_many = "merge"
  ) |>
  unite(col = "item_name", name_a, name_b, sep = "", na.rm = TRUE)

# Join the two data sets
ff_mcd <- ff |>
  filter(restaurant == "Mcdonalds") |>
  select(item_name, calories, sodium, protein) |>
  rename(ff_calories = calories, ff_sodium = sodium, ff_protein = protein)

mcd_joined <- left_join(mcd, ff_mcd, by = join_by(item_name))

# -----------------------------------------------------


# Table 1: how many items are in each category
mcd_joined |>
  count(category) |>
  arrange(desc(n)) |>
  kable(
    caption = "Number of Menu Items by Category",
    col.names = c("Category", "Items")
  ) |>
  kable_classic()

# Table 2: average price and calories by category
mcd_joined |>
  group_by(category) |>
  summarize(
    mean_price = mean(price_usd, na.rm = TRUE),
    mean_calories = mean(calories, na.rm = TRUE)
  ) |>
  arrange(desc(mean_price)) |>
  kable(
    caption = "Average Price and Calories by Category",
    digits = 2,
    col.names = c("Category", "Average Price (USD)", "Average Calories")
  ) |>
  kable_classic()

# Table 3: average price and calories by health score
mcd_joined |>
  group_by(nutrients_to_limit) |>
  summarize(
    mean_price = mean(price_usd, na.rm = TRUE),
    mean_calories = mean(calories, na.rm = TRUE)
  ) |>
  kable(
    caption = "Average Price and Calories by Number of Nutrients to Limit",
    digits = 2,
    col.names = c("Nutrients High In (0 = healthiest)", "Average Price (USD)", "Average Calories")
  ) |>
  kable_classic()

# Table 4: check that the join matched, using items found in both data sets
mcd_joined |>
  filter(!is.na(ff_calories)) |>
  summarize(
    matched_items = n(),
    mean_mcd_calories = mean(calories, na.rm = TRUE),
    mean_ff_calories = mean(ff_calories, na.rm = TRUE)
  ) |>
  kable(
    caption = "Calories in the Menu Data and the Fast Food Data for Matched Items",
    digits = 1,
    col.names = c("Matched Items", "Average Calories (Menu Data)", "Average Calories (Fast Food Data)")
  ) |>
  kable_classic()


# -----------------------------------------------------


# Plot 1: price against calories, colored by category
ggplot(
  data = mcd,
  mapping = aes(x = calories, y = price_usd, color = category)
) +
  geom_point() +
  geom_smooth(aes(group = NA), method = "lm") +
  labs(
    title = "Price and Calories of McDonald's Menu Items",
    x = "Calories",
    y = "Price (USD)",
    color = "Category"
  ) +
  theme_bw()

# Plot 2: price by category
ggplot(
  data = mcd,
  mapping = aes(x = category, y = price_usd)
) +
  geom_boxplot() +
  labs(
    title = "Price of McDonald's Menu Items by Category",
    x = "Category",
    y = "Price (USD)"
  ) +
  theme_bw() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))

# Plot 3: price by health score
ggplot(
  data = mcd,
  mapping = aes(x = nutrients_to_limit, y = price_usd, group = nutrients_to_limit)
) +
  geom_boxplot() +
  labs(
    title = "Price of McDonald's Menu Items by Health Score",
    x = "Number of Nutrients to Limit the Item Is High In (0 = healthiest)",
    y = "Price (USD)"
  ) +
  theme_bw()


