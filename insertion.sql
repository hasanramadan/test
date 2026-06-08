-- INSERT USERS
INSERT INTO Users (user_id, full_name, email, password_hash, role, created_at)
VALUES
(1, 'Hasan Ramadan', 'hasan@example.com', '12345', 'Alumni', '2026-05-23'),
(2, 'Mazen Shaaban', 'mazen@example.com', '12345', 'Student', '2026-05-23'),
(3, 'Faten Al Ahmadieh', 'faten@example.com', '12345', 'Admin', '2026-05-23'),
(4, 'Salam Bou Hamdane', 'salam@example.com', '12345', 'Student', '2026-05-23');


-- INSERT PROFILES
INSERT INTO Profiles (profile_id, user_id, bio, skills, interests, experience)
VALUES
(1, 1, 'Data Analyst', 'SQL, Power BI', 'Analytics', '2 years'),
(2, 2, 'Computer Science Student', 'Java, SQL', 'Backend', 'Beginner'),
(3, 4, 'Business Analytics Student', 'SQL, Tableau', 'Data Analytics', 'Intermediate');


-- INSERT MENTORSHIP REQUESTS
INSERT INTO MentorshipRequests (request_id, student_id, alumni_id, status, message, created_at)
VALUES
(1, 2, 1, 'Pending', 'I need help in data analytics', '2026-05-23'),
(2, 4, 1, 'Accepted', 'Can you mentor me in SQL?', '2026-05-23');


-- INSERT MESSAGES
INSERT INTO Messages (message_id, sender_id, receiver_id, message_text, sent_at)
VALUES
(1, 2, 1, 'Hello Hasan, can you mentor me?', '2026-05-23'),
(2, 4, 1, 'I need advice about dashboards.', '2026-05-23');


-- INSERT POSTS
INSERT INTO Posts (post_id, user_id, title, content, created_at)
VALUES
(1, 1, 'Welcome Webinar', 'Join our webinar this week.', '2026-05-23'),
(2, 3, 'Platform Rules', 'Be respectful to all members.', '2026-05-23');


-- INSERT NOTIFICATIONS
INSERT INTO Notifications (notification_id, user_id, type, content, is_read, created_at)
VALUES
(1, 2, 'Mentorship', 'Your request was sent successfully.', 0, '2026-05-23'),
(2, 1, 'Message', 'You received a new message.', 0, '2026-05-23');


-- INSERT CONVERSATIONS
INSERT INTO Conversations (conversation_id, request_id, created_at)
VALUES
(1, 2, '2026-05-23');


-- INSERT WEBINARS
INSERT INTO Webinars (webinar_id, host_id, title, description, scheduled_at, meeting_url, created_at)
VALUES
(1, 1, 'Career Guidance', 'Tips to become a data analyst.', '2026-06-01', 'zoomlink.com', '2026-05-23');


-- INSERT WEBINAR REGISTRATIONS
INSERT INTO WebinarRegistrations (registration_id, webinar_id, user_id, registered_at)
VALUES
(1, 1, 2, '2026-05-23'),
(2, 1, 4, '2026-05-23');


-- INSERT SEARCH FILTERS
INSERT INTO SearchFilters (filter_id, user_id, searches, keywords, specialization, created_at)
VALUES
(1, 2, 'Data Mentors', 'SQL, Power BI', 'Analytics', '2026-05-23'),
(2, 4, 'SQL Mentors', 'SQL, Databases', 'Database Design', '2026-05-23');

-- SIMPLE SELECTS

SELECT * FROM Users;
-- Shows all users.

SELECT full_name, role FROM Users;
-- Shows only names and roles.

SELECT * FROM Users
WHERE role = 'Student';
-- Shows only students.

SELECT * FROM MentorshipRequests
WHERE status = 'Pending';
-- Shows pending mentorship requests.

-- JOINS

SELECT Users.full_name, Profiles.skills, Profiles.interests
FROM Users
JOIN Profiles
ON Users.user_id = Profiles.user_id;
-- Shows each user with their profile skills and interests.

SELECT 
    student.full_name AS student_name,
    alumni.full_name AS alumni_name,
    MentorshipRequests.status,
    MentorshipRequests.message
FROM MentorshipRequests
JOIN Users AS student
ON MentorshipRequests.student_id = student.user_id
JOIN Users AS alumni
ON MentorshipRequests.alumni_id = alumni.user_id;
-- Shows who requested mentorship from whom.

SELECT 
    Users.full_name,
    Webinars.title,
    WebinarRegistrations.registered_at
FROM WebinarRegistrations
JOIN Users
ON WebinarRegistrations.user_id = Users.user_id
JOIN Webinars
ON WebinarRegistrations.webinar_id = Webinars.webinar_id;
-- Shows which users registered for webinars.


-- UPDATES

UPDATE Users
SET role = 'Alumni'
WHERE user_id = 2;
-- Changes Mazen from Student to Alumni.

UPDATE MentorshipRequests
SET status = 'Accepted'
WHERE request_id = 1;
-- Accepts a pending mentorship request.

UPDATE Notifications
SET is_read = 1
WHERE notification_id = 1;
-- Marks a notification as read.

-- DELETE

DELETE FROM SearchFilters
WHERE filter_id = 2;
-- Deletes one saved search filter.

DELETE FROM Notifications
WHERE is_read = 1;
-- Deletes notifications that were already read.

