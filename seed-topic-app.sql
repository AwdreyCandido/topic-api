-- ========================================
-- TOPIC DATABASE SETUP
-- ========================================

CREATE DATABASE topic_app;
USE topic_app;

-- ========================================
-- TABLES
-- ========================================

-- USERS
CREATE TABLE users (
  id INT PRIMARY KEY AUTO_INCREMENT,
  email VARCHAR(255) NOT NULL UNIQUE,
  password_hash VARCHAR(255) NOT NULL,
  verified BOOLEAN DEFAULT FALSE,
  username VARCHAR(100) NOT NULL UNIQUE,
  name VARCHAR(255),
  avatar VARCHAR(255),
  created_at DATETIME(3),
  updated_at DATETIME(3)
);


-- SUBJECTS
CREATE TABLE subjects (
  id INT PRIMARY KEY AUTO_INCREMENT,
  user_id INT NOT NULL,
  name VARCHAR(255) NOT NULL,
  path VARCHAR(255) UNIQUE NOT NULL,
  description TEXT,
  created_at DATETIME,
  updated_at DATETIME,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- TOPICS
CREATE TABLE topics (
  id INT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(255) NOT NULL,
  path VARCHAR(255) UNIQUE NOT NULL,
  description TEXT,
  subject_id INT NOT NULL,
  created_at DATETIME,
  updated_at DATETIME,
  FOREIGN KEY (subject_id) REFERENCES subjects(id) ON DELETE CASCADE
);

-- FLASHCARDS
CREATE TABLE flashcards (
  id INT PRIMARY KEY AUTO_INCREMENT,
  question TEXT NOT NULL,
  answer TEXT NOT NULL,
  topic_id INT NOT NULL,
  created_at DATETIME,
  updated_at DATETIME,
  FOREIGN KEY (topic_id) REFERENCES topics(id) ON DELETE CASCADE
);

-- TAGS
CREATE TABLE tags (
  id INT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(100) NOT NULL,
  color VARCHAR(20)
);

-- FLASHCARD_TAGS (Many-to-Many)
CREATE TABLE flashcard_tags (
  flashcard_id INT,
  tag_id INT,
  PRIMARY KEY (flashcard_id, tag_id),
  FOREIGN KEY (flashcard_id) REFERENCES flashcards(id) ON DELETE CASCADE,
  FOREIGN KEY (tag_id) REFERENCES tags(id) ON DELETE CASCADE
);

-- ========================================
-- SEED DATA
-- ========================================

-- USERS
INSERT INTO users (
   id, email, password_hash, verified, username, name, avatar, created_at, updated_at
) VALUES
(
  1,
  'test@example.com',
  '12345',
  TRUE,
  'test',
  'test',
  'avatar.png',
  '2022-01-01 10:00:00.123',
  '2022-01-01 10:00:00.123'
);

-- SUBJECTS
INSERT INTO subjects (id, user_id, name, path, description, created_at, updated_at) VALUES
(1, 1, 'Web Development', 'web-development', 'Frontend and Backend concepts', '2025-04-01 12:00:00', '2025-04-01 12:00:00'),
(2, 1, 'Computer Science', 'computer-science', 'Core CS concepts and algorithms', '2025-04-06 10:00:00', '2025-04-06 10:00:00');

-- TOPICS
INSERT INTO topics (id, name, path, description, subject_id, created_at, updated_at) VALUES
(1, 'JavaScript Basics', 'javascript-basics', 'Flashcards covering fundamental JavaScript concepts', 1, '2025-04-01 12:00:00', '2025-04-01 12:00:00'),
(2, 'React Fundamentals', 'react-fundamentals', 'Flashcards covering React.js basics', 1, '2025-04-01 12:10:00', '2025-04-01 12:10:00'),
(3, 'CSS & Styling', 'css-styling', 'Modern CSS techniques and best practices', 1, '2025-04-05 10:00:00', '2025-04-05 10:00:00'),
(4, 'Data Structures', 'data-structures', 'Arrays, linked lists, trees, graphs', 2, '2025-04-06 10:00:00', '2025-04-06 10:00:00');

-- FLASHCARDS
INSERT INTO flashcards (id, question, answer, topic_id, created_at, updated_at) VALUES
(101, 'What is a closure?', 'A closure is a function that retains access to its lexical scope, even when executed outside that scope.', 1, '2025-04-01 12:00:00', '2025-04-01 12:00:00'),
(102, 'What is async/await in JavaScript?', 'async/await is syntactic sugar over Promises.', 1, '2025-04-02 10:00:00', '2025-04-02 10:00:00'),
(103, 'What is the difference between == and ===?', '== uses coercion, === is strict.', 1, '2025-04-03 09:00:00', '2025-04-03 09:00:00'),
(104, 'What is event delegation?', 'Attach one listener to parent.', 1, '2025-04-04 11:00:00', '2025-04-04 11:00:00'),
(201, 'What is the virtual DOM?', 'A lightweight DOM copy.', 2, '2025-04-01 12:10:00', '2025-04-01 12:10:00'),
(202, 'What are React hooks?', 'Functions for state/lifecycle.', 2, '2025-04-02 12:10:00', '2025-04-02 12:10:00'),
(203, 'Props vs State?', 'Props = read-only, State = mutable.', 2, '2025-04-03 12:10:00', '2025-04-03 12:10:00'),
(301, 'What is the CSS box model?', 'Content, padding, border, margin.', 3, '2025-04-05 10:00:00', '2025-04-05 10:00:00'),
(401, 'What is a hash table?', 'Key-value via hash.', 4, '2025-04-06 10:00:00', '2025-04-06 10:00:00'),
(402, 'What is a BST?', 'Ordered binary tree.', 4, '2025-04-07 10:00:00', '2025-04-07 10:00:00');

-- TAGS
INSERT INTO tags (id, name, color) VALUES
(1, 'javascript', '#FFBF00'),
(2, 'react', '#3AA2FF'),
(3, 'oop', '#3AA2FF'),
(4, 'methods', '#F84AA7');

-- FLASHCARD_TAGS
INSERT INTO flashcard_tags (flashcard_id, tag_id) VALUES
(101, 1), (101, 3),
(102, 1),
(103, 1),
(104, 1), (104, 3),
(201, 2),
(202, 2),
(203, 2);


COMMIT;