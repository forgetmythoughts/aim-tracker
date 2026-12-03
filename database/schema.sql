-- Aim Tracker database
-- Run this in phpMyAdmin (http://localhost/phpmyadmin) -> SQL tab -> paste -> Go

CREATE DATABASE IF NOT EXISTS aim_tracker
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE aim_tracker;

-- Every scenario in the benchmark
CREATE TABLE scenarios (
  id          INT AUTO_INCREMENT PRIMARY KEY,
  name        VARCHAR(120) NOT NULL,
  category    VARCHAR(50)  NOT NULL,   -- e.g. Control Tracking
  subcategory VARCHAR(50)  NOT NULL,   -- e.g. Wrist
  difficulty  VARCHAR(20)  NOT NULL DEFAULT 'Medium',
  UNIQUE KEY uq_scenario (name, difficulty)
);

-- One training session (one day of aim training)
CREATE TABLE sessions (
  id           INT AUTO_INCREMENT PRIMARY KEY,
  session_date DATE NOT NULL,
  notes        TEXT NULL,
  created_at   TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- One score = one run of one scenario in one session
CREATE TABLE scores (
  id          INT AUTO_INCREMENT PRIMARY KEY,
  session_id  INT NOT NULL,
  scenario_id INT NOT NULL,
  score       DECIMAL(10,2) NOT NULL,
  accuracy    DECIMAL(5,2)  NULL,      -- percentage, e.g. 52.78
  created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_scores_session  FOREIGN KEY (session_id)  REFERENCES sessions(id)  ON DELETE CASCADE,
  CONSTRAINT fk_scores_scenario FOREIGN KEY (scenario_id) REFERENCES scenarios(id)
);

-- Viscose Benchmarks S2 - Medium (39 scenarios)
INSERT INTO scenarios (name, category, subcategory) VALUES
  ('Smoothsphere Viscose',                       'Control Tracking',  'Arm'),
  ('Whisphere Viscose',                          'Control Tracking',  'Arm'),
  ('SmoothBot Perfected',                        'Control Tracking',  'Arm'),
  ('Leapstrafes Control wobin',                  'Control Tracking',  'Wrist'),
  ('Controlsphere SuperbAim Viscose',            'Control Tracking',  'Wrist'),
  ('VT Controlsphere Viscose',                   'Control Tracking',  'Wrist'),
  ('Air Angelic 4 Voltaic Easy 90%',             'Control Tracking',  'Fingertip'),
  ('cloverRawControl Viscose 50cm',              'Control Tracking',  'Fingertip'),
  ('Flower 50cm',                                'Control Tracking',  'Fingertip'),
  ('VT PreciseOrb Intermediate 15% Slower',      'Control Tracking',  'Blending'),
  ('Air CELESTIAL No UFO Medium',                'Control Tracking',  'Blending'),
  ('RawControlSphere',                           'Control Tracking',  'Blending'),
  ('Ground Plaza Sparky V3',                     'Reactive Tracking', 'Control'),
  ('Air Spectral Easy',                          'Reactive Tracking', 'Control'),
  ('VT Aether Novice S5 Hard Bot 1 90%',         'Reactive Tracking', 'Speed'),
  ('Plink Palace Easy',                          'Reactive Tracking', 'Speed'),
  ('Air Pure Medium',                            'Reactive Tracking', 'Reading'),
  ('Air Voltaic Invincible 4 Medium',            'Reactive Tracking', 'Reading'),
  ('ww4t Voltaic',                               'Flick Tech',        'Speed'),
  ('voxTargetSwitch 2',                          'Flick Tech',        'Speed'),
  ('aimerz+ Static Switching 5 Bot Slightly Larger', 'Flick Tech',    'Speed'),
  ('1w6ts reload v2',                            'Flick Tech',        'Stability'),
  ('beanTS',                                     'Flick Tech',        'Stability'),
  ('StaticSwitchingVox Small',                   'Flick Tech',        'Stability'),
  ('1w2ts reload smallflicks slightly larger',   'Flick Tech',        'Micro'),
  ('eth Pasu Micro Medium',                      'Flick Tech',        'Micro'),
  ('waldoTS Intermediate',                       'Flick Tech',        'Micro'),
  ('kinTS Voltaic Easy',                         'Flick Tech',        'Post-Flick'),
  ('domiSwitch Easy',                            'Flick Tech',        'Post-Flick'),
  ('B180T Voltaic Easy',                         'Flick Tech',        'Post-Flick'),
  ('Pasu Voltaic Reload Easy',                   'Click Timing',      'Reading'),
  ('VT Bounceshot Viscose Medium',               'Click Timing',      'Reading'),
  ('CatClick Medium',                            'Click Timing',      'Reading'),
  ('1w3ts Pasu Perfected Micro Goated Larger',   'Click Timing',      'Precision'),
  ('Popcorn MV Medium',                          'Click Timing',      'Precision'),
  ('skyClick Goated Medium',                     'Click Timing',      'Precision'),
  ('VoxTS Click Medium',                         'Click Timing',      'Stability'),
  ('VT Floating Heads Viscose Medium',           'Click Timing',      'Stability'),
  ('psalmTS Viscose Click',                      'Click Timing',      'Stability');
