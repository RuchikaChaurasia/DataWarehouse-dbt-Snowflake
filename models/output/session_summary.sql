with sessions as (
  select userId, sessionId, channel
  from {{ ref('user_session_channel') }}
),
timestamps as (
  select sessionId, ts
  from {{ ref('session_timestamp') }}
)
select
  s.sessionId                                 as SESSIONID,
  min(t.ts)                                   as session_start,
  max(t.ts)                                   as session_end
from sessions   s
join timestamps t on s.sessionId = t.sessionId
group by s.sessionId

