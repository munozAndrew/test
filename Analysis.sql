
--Event count by category
select category, count(*) as total_events
from profiles
group by category
order by total_events desc;

--most abundant event type
select event_type, count(*) as freq
from profiles
group by event_type
order by freq desc;

-- events created by users
select user_id, sum(event_count) as total_activity
from profiles
group by user_id
order by total_activity desc;

-- activity each day
select date(created_at) as day, count(*) as events
from profiles
group by day
order by day

-- Engagement per day (most) usefull for reward users who engage the most up to certain number n 
select user_id, sum(event_count) as engagement_score
from profiles
where category = 'engagement'
group by user_id
order by engagement_score desc
limit 3
