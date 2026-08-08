# Project 1: E-commerce A/B Test Landing Page Conversion Rate Analysis

## Executive Summary
An e-commerce company developed a new landing page and conducted A/B testing to determine if it could significantly improve customer conversion rates, thus justifying the replacement of the old page.

The analysis used **290,583** users and compared conversion performance between the old and new landing pages. The old landing page achieved a conversion rate of **12.04%**, while the new landing page achieved **11.88%**, representing a 0.16 percentage point decrease and a 1.33% relative decline.

Hypothesis testing produced a **p-value of 0.1901**, with a **95% confidence interval of -0.08 to 0.39 percentage points**. Since the p-value was greater 0.05 and the confidence interval included zero, there was insufficient statistical evidence to conclude that the new landing page significantly improved conversion rates.

Country-level analysis also showed inconsistent results. The new landing page performed slightly better in the UK (+0.11 pp), but conversion rates decreased in Canada (-0.69 pp) and the USA (-0.22 pp). As the USA represented approximately **70% of the total users** in the experiment, its decline was particularly relevant to the overall result.

Based on the experimental evidence, **the company should retain the old landing page rather than fully rollout the new version**. Further A/B testing should be conducted with alternative designs before investing more engineering resources in a site-wide deployment.

## Full Report

For the complete analysis, including data preparation, statistical testing, recommendations and limitations, see the full R Markdown report:

[View Full Analysis Report](./report/ab_testing_report.html)
