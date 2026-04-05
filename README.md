# Video Streaming Database

A relational database that models a YouTube-like platform.
Users, channels, videos, likes, comments, subscriptions —
all connected with proper constraints and relationships.

The interesting part wasn't building the tables.
It was making sure the data stays consistent automatically —
through triggers, procedures, and transactions.

## Schema (simplified)
USER → can create → CHANNEL
CHANNEL → has → VIDEO
USER ↔ VIDEO (many-to-many via LIKES)
USER ↔ CHANNEL (many-to-many via SUBSCRIPTION)

Unique constraints on LIKES and SUBSCRIPTION tables
prevent duplicate entries at the database level.

## The parts worth looking at

Triggers:
Subscriber count updates automatically on follow/unfollow.
No manual update needed.

Stored Procedures:
- update_video_views — straightforward
- add_like — uses transaction + rollback if duplicate
- create_channel_with_video — uses savepoints so partial
  failures don't corrupt the data

Functions:
Channel rating based on average views + total likes

## SQL features used
Joins (INNER, LEFT), GROUP BY, HAVING, ORDER BY,
Subqueries, Aggregation, Cursors

## Tech
MySQL — Triggers, Procedures, Functions, Transactions
