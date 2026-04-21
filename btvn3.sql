select userId, count(*) as totalBookings,
sum(case when status = 'CANCELLED' then 1 else 0 end) as cancelledCount
from bookings
group by userId
having count(*) >= 10 and sum(case when status = 'CANCELLED' then 1 else 0 end) > 5;