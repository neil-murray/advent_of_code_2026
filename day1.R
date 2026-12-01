# Author:   Neil Murray
# Created:  2026-12-01
# Project:  Advent of Code 2026 
# Title:    Day 1 submission


library(tidyverse)

# Load input
input <- read_delim("input_day1.txt", delim = ",", col_names = "id")



# Day 1 - Part 1

# Find 3 most common IDs and multiply together
prep <- input |> group_by(id) |> 
                 count(sort = T) |> 
                 ungroup() 


ans1 <- prep |> slice_head(n = 3) |> 
                summarise(answer = prod(id))


# Day 1 - Part 2 

# Find 3 least common IDs and multiply together

ans2 <- prep |> slice_tail(n = 3) |> 
                summarise(answer = prod(id))
