 CREATE TABLE web_logs (
     timestamp DateTime,
     user_id String,
     url String,
     response_time UInt32,
     status_code UInt16
 ) ENGINE = MergeTree()
 ORDER BY timestamp;
     
SELECT 
	timestamp::date AS day, 
	count(*) AS cnt_response
FROM web_logs
GROUP BY day
ORDER BY day DESC;

SELECT 
	url, 
	avg(response_time) AS avg_response_time
FROM web_logs
GROUP BY url
ORDER BY avg_response_time DESC;

SELECT 
	toString(status_code), 
	count() AS cnt_status_code
FROM web_logs
WHERE startsWith(toString(status_code),  '4') OR startsWith(toString(status_code),  '5')
GROUP BY toString(status_code);

SELECT 
	user_id, 
	count() AS cnt_response
FROM web_logs
GROUP BY user_id
ORDER BY cnt_response DESC 
LIMIT 10;

 CREATE TABLE web_logs_part (
     timestamp DateTime,
     user_id String,
     url String,
     response_time UInt32,
     status_code UInt16
 ) ENGINE = MergeTree()
 PARTITION BY toYYYYMM(timestamp)
 ORDER BY (timestamp, status_code, user_id);
 
 INSERT INTO web_logs_part SELECT * FROM web_logs;
 
 SELECT 
	timestamp::date AS day, 
	count(timestamp) AS cnt_response
FROM web_logs_part
GROUP BY day
ORDER BY day DESC;

SELECT 
	url, 
	avg(response_time) AS avg_response_time
FROM web_logs_part
GROUP BY url
ORDER BY avg_response_time DESC;

SELECT 
	toString(status_code), 
	count(status_code) AS cnt_status_code
FROM web_logs_part
WHERE startsWith(toString(status_code),  '4') OR startsWith(toString(status_code),  '5')
GROUP BY toString(status_code);

SELECT 
	user_id, 
	count(user_id) AS cnt_response
FROM web_logs
GROUP BY user_id
ORDER BY cnt_response DESC 
LIMIT 10;

 
 