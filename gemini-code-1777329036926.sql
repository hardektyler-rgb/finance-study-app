-- Create a table for Exam Categories
CREATE TABLE exams (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  name TEXT NOT NULL, -- e.g., 'Series 7', 'CFA Level 1'
  description TEXT
);

-- Create a table for Units/Modules
CREATE TABLE units (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  exam_id UUID REFERENCES exams(id),
  title TEXT NOT NULL,
  content TEXT -- The lesson text/markdown
);

-- Create the Quiz Questions
CREATE TABLE questions (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  unit_id UUID REFERENCES units(id),
  question_text TEXT NOT NULL,
  options JSONB NOT NULL, -- ['A', 'B', 'C', 'D']
  correct_answer TEXT NOT NULL,
  explanation TEXT
);

-- TRACKING: This is how we identify weak areas
CREATE TABLE user_quiz_responses (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID REFERENCES auth.users(id),
  question_id UUID REFERENCES questions(id),
  is_correct BOOLEAN NOT NULL,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);