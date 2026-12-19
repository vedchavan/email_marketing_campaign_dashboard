CREATE TABLE email_campaigns (
	campaign_id VARCHAR(50) PRIMARY KEY,
	send_datetime TIMESTAMP NOT NULL,
	campaign_type VARCHAR(50),
	subject_line_style VARCHAR(50),
	audience_segment VARCHAR(50),
	emails_sent INTEGER,
	emails_delivered INTEGER,
	unique_opens INTEGER,
	unique_clicks INTEGER,
	conversions INTEGER,
	revenue NUMERIC(10, 2),
	unsubscribes INTEGER
);




SELECT
	*
FROM
	email_campaigns;




-- Q1. What are the average open rate, click-through rate, click-to-open rate, conversion rate, 
--   and revenue per email delivered? How have they trended over the two years?

SELECT
    DATE_PART('year', send_datetime) AS year,
    ROUND(AVG(unique_opens) * 100.0 / AVG(emails_delivered), 2) AS open_rate_pct,
    ROUND(AVG(unique_clicks) * 100.0 / AVG(emails_delivered), 2) AS ctr_pct,
    ROUND(AVG(unique_clicks) * 100.0 / AVG(unique_opens), 2) AS ctor_pct,
    ROUND(AVG(conversions) * 100.0 / AVG(emails_delivered), 2) AS conversion_rate_pct,
    ROUND(AVG(revenue) / AVG(emails_delivered), 4) AS rev_per_email_delivered
FROM
    email_campaigns
GROUP BY
    year
ORDER BY
    year;
-- there is a no significant change in trend of unique_opens,unique_clicks,conversions and revenue


-- Q2. Which campaign types and subject line styles perform best on opens, clicks, and revenue?
-- Do the winners differ by metric?

With cte as(SELECT
    campaign_type,
	subject_line_style,
    ROUND(AVG(unique_opens) * 100.0 / AVG(emails_delivered), 2) AS open_rate_pct,
    ROUND(AVG(unique_clicks) * 100.0 / AVG(emails_delivered), 2) AS ctr_pct,
    ROUND(AVG(unique_clicks) * 100.0 / AVG(unique_opens), 2) AS ctor_pct,
    ROUND(AVG(conversions) * 100.0 / AVG(emails_delivered), 2) AS conversion_rate_pct,
    ROUND(AVG(revenue) / AVG(emails_delivered), 4) AS rev_per_email_delivered
FROM
    email_campaigns
GROUP BY
    campaign_type,subject_line_style
)
SELECT campaign_type,subject_line_style,open_rate_pct
from cte
ORDER by open_rate_pct DESC;


With cte as(SELECT
    campaign_type,
	subject_line_style,
    ROUND(AVG(unique_opens) * 100.0 / AVG(emails_delivered), 2) AS open_rate_pct,
    ROUND(AVG(unique_clicks) * 100.0 / AVG(emails_delivered), 2) AS ctr_pct,
    ROUND(AVG(unique_clicks) * 100.0 / AVG(unique_opens), 2) AS ctor_pct,
    ROUND(AVG(conversions) * 100.0 / AVG(emails_delivered), 2) AS conversion_rate_pct,
    ROUND(AVG(revenue) / AVG(emails_delivered), 4) AS rev_per_email_delivered
FROM
    email_campaigns
GROUP BY
    campaign_type,subject_line_style
)
SELECT campaign_type,subject_line_style,ctr_pct
from cte
ORDER by ctr_pct DESC;



With cte as(SELECT
    campaign_type,
	subject_line_style,
    ROUND(AVG(unique_opens) * 100.0 / AVG(emails_delivered), 2) AS open_rate_pct,
    ROUND(AVG(unique_clicks) * 100.0 / AVG(emails_delivered), 2) AS ctr_pct,
    ROUND(AVG(unique_clicks) * 100.0 / AVG(unique_opens), 2) AS ctor_pct,
    ROUND(AVG(conversions) * 100.0 / AVG(emails_delivered), 2) AS conversion_rate_pct,
    ROUND(AVG(revenue) / AVG(emails_delivered), 4) AS rev_per_email_delivered
FROM
    email_campaigns
GROUP BY
    campaign_type,subject_line_style
)
SELECT campaign_type,subject_line_style,ctor_pct
from cte
ORDER by ctor_pct DESC;



With cte as(SELECT
    campaign_type,
	subject_line_style,
    ROUND(AVG(unique_opens) * 100.0 / AVG(emails_delivered), 2) AS open_rate_pct,
    ROUND(AVG(unique_clicks) * 100.0 / AVG(emails_delivered), 2) AS ctr_pct,
    ROUND(AVG(unique_clicks) * 100.0 / AVG(unique_opens), 2) AS ctor_pct,
    ROUND(AVG(conversions) * 100.0 / AVG(emails_delivered), 2) AS conversion_rate_pct,
    ROUND(AVG(revenue) / AVG(emails_delivered), 4) AS rev_per_email_delivered
FROM
    email_campaigns
GROUP BY
    campaign_type,subject_line_style
)
SELECT campaign_type,subject_line_style,rev_per_email_delivered
from cte
ORDER by rev_per_email_delivered DESC;


With cte as(SELECT
    campaign_type,
	subject_line_style,
    ROUND(AVG(unique_opens) * 100.0 / AVG(emails_delivered), 2) AS open_rate_pct,
    ROUND(AVG(unique_clicks) * 100.0 / AVG(emails_delivered), 2) AS ctr_pct,
    ROUND(AVG(unique_clicks) * 100.0 / AVG(unique_opens), 2) AS ctor_pct,
    ROUND(AVG(conversions) * 100.0 / AVG(emails_delivered), 2) AS conversion_rate_pct,
    ROUND(AVG(revenue) / AVG(emails_delivered), 4) AS rev_per_email_delivered
FROM
    email_campaigns
GROUP BY
    campaign_type,subject_line_style
)
SELECT campaign_type,
	subject_line_style,
	open_rate_pct ,  rank() over(order by open_rate_pct DESC) as rank_open_rate,
	ctr_pct ,  rank() over(order by ctr_pct DESC) as rank_ctr ,
	ctor_pct ,  rank() over(order by ctor_pct DESC) as rank_ctor,
	rev_per_email_delivered ,  rank() over(order by rev_per_email_delivered DESC) as rank_rev_per_email
from cte;


-- Q3. How do audience segments compare? How well do re-engagement emails to lapsed subscribers work?
With cte as(SELECT 
    audience_segment,
    ROUND(AVG(unique_opens) * 100.0 / AVG(emails_delivered), 2) AS open_rate_pct,
    ROUND(AVG(unique_clicks) * 100.0 / AVG(emails_delivered), 2) AS ctr_pct,
    ROUND(AVG(unique_clicks) * 100.0 / AVG(unique_opens), 2) AS ctor_pct,
    ROUND(AVG(conversions) * 100.0 / AVG(emails_delivered), 2) AS conversion_rate_pct,
    ROUND(AVG(revenue) / AVG(emails_delivered), 4) AS rev_per_email_delivered,
	ROUND(AVG(unsubscribes) * 100.0 / AVG(emails_delivered), 4) AS unsubscribes_rate
FROM
    email_campaigns
GROUP BY
    audience_segment
)
SELECT 
	audience_segment,
	open_rate_pct ,  rank() over(order by open_rate_pct DESC) as rank_open_rate,
	ctr_pct ,  rank() over(order by ctr_pct DESC) as rank_ctr ,
	ctor_pct ,  rank() over(order by ctor_pct DESC) as rank_ctor,
	rev_per_email_delivered ,  rank() over(order by rev_per_email_delivered DESC) as rank_rev_per_email,
	 unsubscribes_rate,  rank() over(order by unsubscribes_rate DESC) as rank_unsubscribes_rate
from cte;


-- Q4. What day of the week and time of day produce the best open rates?
With cte as(SELECT 
    TO_CHAR(send_datetime, 'FMDay') as day,
	DATE_PART('hour', send_datetime) AS hour ,
    ROUND(AVG(unique_opens) * 100.0 / AVG(emails_delivered), 2) AS open_rate_pct,
    ROUND(AVG(unique_clicks) * 100.0 / AVG(emails_delivered), 2) AS ctr_pct,
    ROUND(AVG(unique_clicks) * 100.0 / AVG(unique_opens), 2) AS ctor_pct,
    ROUND(AVG(conversions) * 100.0 / AVG(emails_delivered), 2) AS conversion_rate_pct,
    ROUND(AVG(revenue) / AVG(emails_delivered), 4) AS rev_per_email_delivered,
	ROUND(AVG(unsubscribes) * 100.0 / AVG(emails_delivered), 4) AS unsubscribes_rate
FROM
    email_campaigns
GROUP BY
    1,2
)
SELECT day ,  rank() over(order by day DESC) as rank_day ,
	hour ,  rank() over(order by open_rate_pct DESC) as rank_hour, open_rate_pct
from cte;


--Q5. Does sending more emails in a week increase unsubscribes and lower engagement?
--Recommend a weekly sending limit and estimate the trade-off in revenue vs. list health.
WITH cte  as (Select 
	DATE_TRUNC('week',send_datetime) as week,
	round(SUM(revenue),2) AS weekly_revenue,
	ROUnd(count(*),2) as  campaigns_per_week ,
	round(sum(unsubscribes),2) as sum_unsub,
	ROUND(AVG(unique_opens) * 100.0 / AVG(emails_delivered), 2) AS open_rate_pct,
    ROUND(AVG(unique_clicks) * 100.0 / AVG(emails_delivered), 2) AS ctr_pct,
    ROUND(AVG(unique_clicks) * 100.0 / AVG(unique_opens), 2) AS ctor_pct,
    ROUND(AVG(conversions) * 100.0 / AVG(emails_delivered), 2) AS conversion_rate_pct,
    ROUND(AVG(revenue) / AVG(emails_delivered), 4) AS rev_per_email_delivered,
	ROUND(AVG(unsubscribes) * 100.0 / AVG(emails_delivered), 4) AS unsubscribes_rate
FROM email_campaigns
GROUP BY Week
)
SELECT
    campaigns_per_week,
    COUNT(*) AS num_weeks,
    ROUND(AVG(open_rate_pct), 2) AS avg_open_rate_pct,
    ROUND(AVG(ctr_pct), 2) AS avg_ctr_pct,
    ROUND(AVG(unsubscribes_rate), 4) AS avg_unsub_rate_pct,
    ROUND(AVG(sum_unsub), 1) AS avg_weekly_unsubs,
    ROUND(AVG(weekly_revenue), 2) AS avg_weekly_revenue
FROM cte
GROUP BY campaigns_per_week
ORDER BY campaigns_per_week;
		

