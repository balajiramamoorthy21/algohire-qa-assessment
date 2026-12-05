-- ============================================================================
-- PART 5: SQL DATA VERIFICATION & DATABASE AUDIT
-- Deliverable: sql/queries.sql
-- Engine: PostgreSQL (Tested on dbfiddle.uk)
-- Baseline "Now": 2026-03-01 00:00
-- ============================================================================

-- Query 1: Every room with its number of confirmed bookings and total booked value, showing 0 for rooms with none
-- Explanation: Joins all rooms to confirmed bookings using LEFT JOIN and COALESCE so unbooked rooms display 0 bookings and 0 revenue.
SELECT r.id,
       r.room_number,
       r.room_type,
       COUNT(b.id) AS confirmed_bookings,
       COALESCE(SUM(b.totalprice), 0) AS total_booked_value
FROM rooms r
LEFT JOIN bookings b
  ON r.id = b.room_id
 AND LOWER(b.status) = 'confirmed'
GROUP BY r.id, r.room_number, r.room_type
ORDER BY r.id;


-- Query 2: Guests with more than one booking, using GROUP BY and HAVING
-- Explanation: Groups bookings by guest ID and filters with HAVING COUNT(b.id) > 1 to identify repeat guests.
SELECT g.id,
       g.firstname,
       g.lastname,
       g.email,
       COUNT(b.id) AS booking_count
FROM guests g
JOIN bookings b
  ON g.id = b.guest_id
GROUP BY g.id, g.firstname, g.lastname, g.email
HAVING COUNT(b.id) > 1
ORDER BY g.id;


-- Query 3: Rooms free for every night from 2026-03-12 to the morning of 2026-03-14 (checkout frees room that day)
-- Explanation: Excludes any room that has a confirmed booking overlapping the half-open interval [2026-03-12, 2026-03-14).
SELECT r.id,
       r.room_number,
       r.room_type
FROM rooms r
WHERE r.id NOT IN (
    SELECT room_id
    FROM bookings
    WHERE LOWER(status) = 'confirmed'
      AND checkin < '2026-03-14'
      AND checkout > '2026-03-12'
)
ORDER BY r.id;


-- Query 4: Total nights booked per room in March 2026
-- Explanation: Clips confirmed booking dates to [2026-03-01, 2026-04-01) using GREATEST and LEAST, using CASE to guarantee 0 for unbooked rooms.
SELECT r.id,
       r.room_number,
       r.room_type,
       COALESCE(SUM(
           CASE 
               WHEN b.id IS NOT NULL AND LOWER(b.status) = 'confirmed' THEN 
                   GREATEST(0, LEAST(b.checkout, '2026-04-01'::date) - GREATEST(b.checkin, '2026-03-01'::date))
               ELSE 0 
           END
       ), 0) AS march_nights_booked
FROM rooms r
LEFT JOIN bookings b
  ON r.id = b.room_id
  AND b.checkin < '2026-04-01'
  AND b.checkout > '2026-03-01'
GROUP BY r.id, r.room_number, r.room_type
ORDER BY r.id;