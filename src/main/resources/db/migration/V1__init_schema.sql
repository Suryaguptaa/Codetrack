CREATE TABLE users (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255),
    username VARCHAR(50) UNIQUE NOT NULL,
    full_name VARCHAR(100),
    avatar_url VARCHAR(500),
    is_public BOOLEAN DEFAULT TRUE,
    auth_provider ENUM('LOCAL', 'GOOGLE'),
    google_id VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login_at TIMESTAMP
);

CREATE TABLE platform_handles (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    user_id BIGINT,
    platform ENUM('LEETCODE', 'CODEFORCES', 'CODECHEF', 'HACKERRANK', 'GFG'),
    handle VARCHAR(100) NOT NULL,
    is_verified BOOLEAN DEFAULT FALSE,
    last_synced_at TIMESTAMP,
    sync_status ENUM('PENDING', 'SUCCESS', 'FAILED', 'PARTIAL'),
    UNIQUE (user_id, platform),
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

CREATE TABLE platform_stats (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    user_id BIGINT,
    platform ENUM('LEETCODE', 'CODEFORCES', 'CODECHEF', 'HACKERRANK', 'GFG'),
    total_solved INT DEFAULT 0,
    easy_solved INT DEFAULT 0,
    medium_solved INT DEFAULT 0,
    hard_solved INT DEFAULT 0,
    current_rating INT,
    max_rating INT,
    global_rank BIGINT,
    fetched_at TIMESTAMP,
    UNIQUE (user_id, platform),
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

CREATE TABLE topic_stats (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    user_id BIGINT,
    platform ENUM('LEETCODE', 'CODEFORCES', 'CODECHEF', 'HACKERRANK', 'GFG'),
    topic_name VARCHAR(100) NOT NULL,
    problem_count INT DEFAULT 0,
    fetched_at TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

CREATE TABLE contest_history (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    user_id BIGINT,
    platform ENUM('LEETCODE', 'CODEFORCES', 'CODECHEF', 'HACKERRANK', 'GFG'),
    contest_name VARCHAR(255) NOT NULL,
    contest_date DATE,
    rank_value INT,
    rating_before INT,
    rating_after INT,
    rating_change INT,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

CREATE TABLE activity_log (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    user_id BIGINT,
    platform ENUM('LEETCODE', 'CODEFORCES', 'CODECHEF', 'HACKERRANK', 'GFG'),
    activity_date DATE NOT NULL,
    solve_count INT DEFAULT 0,
    UNIQUE (user_id, platform, activity_date),
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);
