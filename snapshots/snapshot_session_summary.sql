{% snapshot snapshot_session_summary %}
{{
  config(
    target_schema='SNAPSHOT',
    unique_key='sessionId',
    strategy='timestamp',
    updated_at='session_end',
    invalidate_hard_deletes=True
  )
}}
select * from {{ ref('session_summary') }}
{% endsnapshot %}

