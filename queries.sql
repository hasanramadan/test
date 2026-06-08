


-- =========================
-- 1. USERS TABLE
-- Stores main account information for all users
-- Roles can be: Student, Alumni, or Admin
-- =========================

CREATE TABLE Users (
    user_id INTEGER PRIMARY KEY,
    full_name TEXT,
    email TEXT,
    password_hash TEXT,
    role TEXT,
    created_at TEXT
);


-- =========================
-- 2. PROFILES TABLE
-- Stores extra user information
-- Each profile belongs to one user
-- =========================

CREATE TABLE Profiles (
    profile_id INTEGER PRIMARY KEY,
    user_id INTEGER,
    bio TEXT,
    skills TEXT,
    interests TEXT,
    experience TEXT,
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
);


-- =========================
-- 3. MENTORSHIP REQUESTS TABLE
-- Stores requests sent from students to alumni
-- =========================

CREATE TABLE MentorshipRequests (
    request_id INTEGER PRIMARY KEY,
    student_id INTEGER,
    alumni_id INTEGER,
    status TEXT,
    message TEXT,
    created_at TEXT,
    FOREIGN KEY (student_id) REFERENCES Users(user_id),
    FOREIGN KEY (alumni_id) REFERENCES Users(user_id)
);


-- =========================
-- 4. MESSAGES TABLE
-- Stores direct messages between users
-- =========================

CREATE TABLE Messages (
    message_id INTEGER PRIMARY KEY,
    sender_id INTEGER,
    receiver_id INTEGER,
    message_text TEXT,
    sent_at TEXT,
    FOREIGN KEY (sender_id) REFERENCES Users(user_id),
    FOREIGN KEY (receiver_id) REFERENCES Users(user_id)
);


-- =========================
-- 5. POSTS TABLE
-- Stores announcements, resources, or community posts
-- =========================

CREATE TABLE Posts (
    post_id INTEGER PRIMARY KEY,
    user_id INTEGER,
    title TEXT,
    content TEXT,
    created_at TEXT,
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
);


-- =========================
-- 6. NOTIFICATIONS TABLE
-- Stores system alerts for users
-- =========================

CREATE TABLE Notifications (
    notification_id INTEGER PRIMARY KEY,
    user_id INTEGER,
    type TEXT,
    content TEXT,
    is_read INTEGER,
    created_at TEXT,
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
);


-- =========================
-- 7. CONVERSATIONS TABLE
-- Opens a conversation when mentorship request is accepted
-- =========================

CREATE TABLE Conversations (
    conversation_id INTEGER PRIMARY KEY,
    request_id INTEGER,
    created_at TEXT,
    FOREIGN KEY (request_id) REFERENCES MentorshipRequests(request_id)
);


-- =========================
-- 8. WEBINARS TABLE
-- Stores webinars hosted by alumni/admins
-- =========================

CREATE TABLE Webinars (
    webinar_id INTEGER PRIMARY KEY,
    host_id INTEGER,
    title TEXT,
    description TEXT,
    scheduled_at TEXT,
    meeting_url TEXT,
    created_at TEXT,
    FOREIGN KEY (host_id) REFERENCES Users(user_id)
);


-- =========================
-- 9. WEBINAR REGISTRATIONS TABLE
-- Stores users registered for webinars
-- =========================

CREATE TABLE WebinarRegistrations (
    registration_id INTEGER PRIMARY KEY,
    webinar_id INTEGER,
    user_id INTEGER,
    registered_at TEXT,
    FOREIGN KEY (webinar_id) REFERENCES Webinars(webinar_id),
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
);


-- =========================
-- 10. SEARCH FILTERS TABLE
-- Stores user search preferences
-- =========================

CREATE TABLE SearchFilters (
    filter_id INTEGER PRIMARY KEY,
    user_id INTEGER,
    searches TEXT,
    keywords TEXT,
    specialization TEXT,
    created_at TEXT,
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
);


-- =====================================================
-- NORMALIZATION NOTES
-- =====================================================

-- 1NF:
-- Each table has a primary key.
-- Each column stores one type of value.
-- There are no repeating groups inside one table.

-- 2NF:
-- Each non-key column depends on the full primary key of its table.
-- Example: profile information depends on profile_id.
-- Request information depends on request_id.

-- 3NF:
-- Unrelated data is separated into different tables.
-- Example: user accounts are in Users, profile details are in Profiles,
-- messages are in Messages, and webinars are in Webinars.


-- This database design is normalized up to 3NF.
-- It reduces repeated data and connects tables using foreign keys.