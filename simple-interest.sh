#!/bin/bash
# Simple Interest Calculator
# Calculates simple interest based on user input:
# principal, rate of interest and time period.

echo "Enter the principal amount:"
read principal

echo "Enter the rate of interest (per year, in %):"
read rate

echo "Enter the time period (in years):"
read time

# Simple Interest = (Principal * Rate * Time) / 100
simple_interest=$(awk -v p="$principal" -v r="$rate" -v t="$time" 'BEGIN { printf "%.2f", (p * r * t) / 100 }')
total_amount=$(awk -v p="$principal" -v si="$simple_interest" 'BEGIN { printf "%.2f", p + si }')

echo "Simple Interest: $simple_interest"
echo "Total Amount: $total_amount"
