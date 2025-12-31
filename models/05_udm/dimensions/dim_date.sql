with bounds as (
  select
    min(order_date) as min_date,
    max(order_date) as max_date
  from {{ ref('stg_raw__orders') }}
),
calendar as (
  select dateadd(day, seq4(), min_date) as date_day
  from bounds, table(generator(rowcount => 5000))
  where dateadd(day, seq4(), min_date) <= max_date
)
select
  date_day as date_key,
  year(date_day) as year,
  month(date_day) as month,
  day(date_day) as day,
  quarter(date_day) as quarter,
  to_char(date_day, 'YYYY-MM') as year_month,
  dayofweekiso(date_day) as day_of_week
from calendar
