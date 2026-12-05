# Project 1: E-commerce A/B Test Landing Page Conversion Rate Analysis

## Executive Summary
An e-commerce company developed a new landing page and conducted an A/B testing. They want to know if it can significantly improve the conversion rate of customers, so they can decide whether to replace the old page.


There are **290,583 users** in this analysis, and it compares the conversion performance between the old and new landing pages. The old landing page has a conversion rate of **12.04%**. However, the new landing page only has **11.88%**. In other words, it is a 0.16 percentage point decrease, and it is also a 1.33% relative decline. 

For the hypothesis testing, the p-value is 0.1901, with the 95% confidence interval of -0.08 to 0.39 percentage points. Because the p-value is bigger than 0.05 and the confidence interval includes zero, there is no statistical evidence to prove that the new landing page can improve conversion rates.

In addition, the analysis of different countries also shows inconsistent results. For example, the new landing page is slightly better in the UK (+0.11 pp), but the conversion rates decrease in Canada (-0.69 pp) and the USA (-0.22 pp). The USA has about **70% of the total users** in the experiment, therefore, its decline is very important to the overall result.

Based on the experimental evidence, the company should keep the old landing page and should not use the new version. The company need to conduct more A/B testing with alternative designs before spending more engineering resources on the whole website.

## Full Report

For the complete analysis, including data preparation, statistical testing, recommendations and limitations, see the full R Markdown report:

[View Full Analysis Report](./report/ab_test.pdf)
