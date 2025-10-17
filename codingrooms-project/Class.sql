DROP DATABASE IF EXISTS cs125_detective;
CREATE DATABASE cs125_detective;
USE cs125_detective;

CREATE TABLE Suspect
(
    id                    INT PRIMARY KEY,
    full_name             VARCHAR(60),
    age                   INT,
    city                  VARCHAR(40),
    occupation            VARCHAR(40),
    relation_to_victim    VARCHAR(20),       -- e.g., 'Coworker', 'Client', 'Neighbor', 'Ex', 'Spouse'
    last_seen_place       VARCHAR(60),       -- free text; may contain typos
    last_seen_at          DATETIME     NULL, -- when last seen on 2025-09-15 (or NULL)
    alibi                 VARCHAR(120) NULL, -- description or NULL
    alibi_verified        BOOLEAN      NULL, -- TRUE, FALSE, or NULL (unknown)
    handedness            CHAR(1),           -- 'L' or 'R' or NULL
    has_cut_on_right_hand BOOLEAN      NULL,
    favorite_drink        VARCHAR(40)  NULL,
    owns_candlestick      BOOLEAN      NULL,
    notes                 VARCHAR(200) NULL,
    car_color             VARCHAR(20)  NULL
);

INSERT INTO Suspect
VALUES (1, 'Theo Pike', 45, 'Santa Barbara', 'Driver', 'Client', 'Lighthouse Cafe', '2025-09-15 20:36:00', NULL, NULL,
        'L', TRUE, 'Green tea', TRUE, 'Bronze medallion', 'blue'),
       (2, 'Mika Soto', 29, 'Goleta', 'Barista', 'Neighbor', 'Light House Cafe', '2025-09-15 19:58:00',
        'Closing shift at Beans&Roses', TRUE, 'R', FALSE, 'Matcha', FALSE, 'Drives a subcompact', 'Blue '),
       (3, 'Jordan “J” Hale', 41, 'Santa Barbara', 'Freelance Dev', 'Client', 'Lighthose Cafe', '2025-09-15 20:35:00',
        NULL, FALSE, NULL, TRUE, 'earl gray', FALSE, 'Typing injury on LEFT hand last week', 'navy'),
       (4, 'Casey Leigh', 27, 'Carpinteria', 'Photographer', 'Ex', 'Lighthouse Cafe', '2025-09-15 21:05:00',
        'At a gallery opening', TRUE, 'L', TRUE, 'Chai', FALSE, 'Old Volvo, teal-ish', 'teal'),
       (5, 'Avery Kim', 46, 'Santa Barbara', 'Attorney', 'Coworker', 'Lighthouse Café', '2025-09-15 20:10:00',
        'Was in court prep', FALSE, 'R', NULL, 'Americano', FALSE, 'Collects silver, not brass', 'black'),
       (6, 'Riley Nguyen', 31, 'Santa Barbara', 'Accountant', 'Client', 'Lt. House Cafe', '2025-09-15 20:17:00', NULL,
        NULL, 'L', TRUE, 'Earl Gray', NULL, 'Owns “metal décor”; car wrap changed recently', 'blue'),
       (7, 'Sage Patel', 38, 'Isla Vista', 'Grad Student', 'Neighbor', NULL, NULL, 'Studying in the library', FALSE,
        'R', FALSE, 'Green tea', FALSE, 'Bike commuter', 'NULL'),
       (8, 'Parker Osei', 33, 'Santa Barbara', 'Antique Dealer', 'Coworker', 'Lighthouse Cafe', '2025-09-15 19:40:00',
        NULL, NULL, 'L', TRUE, 'Earl Grey', TRUE, 'Specializes in BRASS candlesticks', 'blue'),
       (9, 'Emery Zhao', 30, 'Goleta', 'QA Engineer', 'Client', 'Lighthouse Cafe', '2025-09-15 20:50:00',
        'Zoom call with timestamp', TRUE, 'L', FALSE, 'Earl Grey', FALSE, 'Plays violin, right-handed bowing', 'blue'),
       (10, 'Noa Marin', 42, 'Santa Barbara', 'Chef', 'Spouse', 'Lighthouse cafe', '2025-09-15 20:25:00',
        'Was on shift across town', FALSE, 'R', TRUE, 'Espresso', TRUE, 'Collects copper pans', 'blue'),
       (11, 'Taylor Quinn', 28, 'Summerland', 'Sales Rep', 'Coworker', 'Arroyo Park', '2025-09-15 20:15:00',
        'Running group', TRUE, 'L', TRUE, 'Herbal', FALSE, 'Blue sedan; mud on shoes', 'blue'),
       (12, 'Morgan Diaz', 35, 'Santa Barbara', 'UX Researcher', 'Client', 'Lighthouse Cafe', '2025-09-15 20:05:00',
        NULL, NULL, 'L', TRUE, 'Early Grey', TRUE, 'Brass bookends, “blueish” car', 'Blue'),
       (13, 'Jamie Cross', 32, 'Santa Barbara', 'Copywriter', 'Client', 'Lighthouse Cafe', '2025-09-15 20:12:00', NULL,
        NULL, 'L', TRUE, 'Americano', TRUE, 'Owns bronze sculptures', 'blue'),
       (14, 'Devon Hart', 36, 'Goleta', 'Teacher', 'Coworker', 'Lighthouse Cafe', '2025-09-15 20:18:00', NULL, NULL,
        'R', TRUE, 'Earl Grey', TRUE, 'Brass lamp collector', 'blue'),
       (15, 'Kendall Rivers', 29, 'Santa Barbara', 'Nurse', 'Client', 'Lighthouse Cafe', '2025-09-15 20:30:00',
        'On-shift badge logs', TRUE, 'L', TRUE, 'Earl Grey', TRUE, 'Owns brass candlestick set', 'blue'),
       (16, 'Harper Lin', 41, 'Isla Vista', 'PhD Student', 'Neighbor', 'Lighthouse Cafe', '2025-09-15 20:40:00', NULL,
        NULL, 'L', TRUE, 'Earl Grey', TRUE, 'Thrifted brass trays', 'blue'),
       (17, 'Chris Park', 33, 'Carpinteria', 'Designer', 'Client', 'Lighthouse Cafe', '2025-09-15 19:30:00', NULL, NULL,
        'L', TRUE, 'Earl Grey', TRUE, 'Estate-sale brass items', 'blue'),
       (18, 'Alex Moon', 30, 'Santa Barbara', 'Journalist', 'Coworker', 'Arroyo Park', '2025-09-15 20:22:00', NULL,
        NULL, 'L', TRUE, 'Earl Grey', TRUE, 'Antique markets on Sundays', 'blue'),
       (19, 'Sydney Cole', 35, 'Santa Barbara', 'Account Exec', 'Client', 'Lighthouse Cafe', '2025-09-15 20:10:00',
        NULL, NULL, 'L', FALSE, 'Earl Grey', TRUE, 'Brass photo frames at home', 'blue'),
       (20, 'Rory Bell', 38, 'Goleta', 'Chef', 'Coworker', 'Lighthouse Cafe', '2025-09-15 20:33:00', NULL, NULL, 'L',
        TRUE, 'Earl Grey', TRUE, 'Antique fairs; bronze medals', 'black'),
       (21, 'Taylor Ng', 22, 'Santa Barbara', 'Intern', 'Client', 'Lighthouse Cafe', '2025-09-15 20:05:00', NULL, NULL,
        'L', TRUE, 'Earl Grey', TRUE, 'Small brass trinkets', 'blue'),
       (22, 'Jules Avery', 52, 'Santa Barbara', 'Attorney', 'Coworker', 'Lighthouse Cafe', '2025-09-15 20:41:00', NULL,
        NULL, 'L', TRUE, 'Earl Grey', TRUE, 'Collects brass bookends', 'blue'),
       (23, 'Casey Zhou', 40, 'Goleta', 'Analyst', 'Client', 'Lighthouse Cafe', '2025-09-15 20:16:00', NULL, NULL, 'L',
        TRUE, 'Earl Grey', FALSE, 'Prefers stainless steel', 'blue'),
       (24, 'Adi Shah', 31, 'Santa Barbara', 'Paramedic', 'Coworker', 'Lighthouse Cafe', '2025-09-15 20:12:30',
        'Ambulance GPS logs', TRUE, 'L', TRUE, 'Earl Grey', TRUE, 'Brass wall sconces at home', 'blue'),
       (25, 'Robin Steele', 45, 'Santa Barbara', 'Consultant', 'Ex', 'Lighthouse Cafe', '2025-09-15 20:27:00', NULL,
        NULL, 'L', TRUE, 'Earl Grey', TRUE, 'Yard-sale brass knickknacks', 'blue'),
       (26, 'Quinn Ellis', 34, 'Goleta', 'Engineer', 'Client', 'Lighthouse Cafe', '2025-09-15 20:50:00',
        'Slack huddle recording', TRUE, 'L', TRUE, 'Earl Gray', TRUE, 'Brass picture frames', 'blue'),
       (27, 'Ari Blake', 39, 'Isla Vista', 'Lecturer', 'Coworker', 'Lighthouse Cafe', '2025-09-15 20:38:00', NULL, NULL,
        'R', TRUE, 'Earl Grey', TRUE, 'Bronze chess set', 'blue'),
       (28, 'Micah Stone', 28, 'Santa Barbara', 'Data Tech', 'Client', 'Harbor Pier', '2025-09-15 20:14:00', NULL, NULL,
        'L', TRUE, 'Earl Grey', TRUE, 'Brass anchor bookends', 'blue'),
       (29, 'Skyler Cho', 44, 'Goleta', 'Auditor', 'Coworker', 'Lighthouse Cafe', '2025-09-15 20:02:00', NULL, NULL,
        'L', NULL, 'Earl Grey', TRUE, 'Antique bronze bells', 'blue'),
       (30, 'Noel Pratt', 37, 'Santa Barbara', 'QA Lead', 'Client', 'Lighthouse Cafe', '2025-09-15 20:55:00',
        'Ring doorbell footage', TRUE, 'L', TRUE, 'Earl Grey', TRUE, 'Brass desk lamp', 'navy'),
       (31, 'Shawn Vega', 40, 'Santa Barbara', 'Real Estate', 'Coworker', 'Lighthouse Cafe', '2025-09-15 21:10:00',
        NULL, NULL, 'L', TRUE, 'Earl Grey', TRUE, 'Collects bronze coins', 'blue'),
       (32, 'Blair Han', 29, 'Goleta', 'Tutor', 'Neighbor', 'Lighthouse Cafe', '2025-09-15 20:07:00', NULL, NULL, 'L',
        TRUE, 'Earl Grey', TRUE, 'Brass drawer pulls', 'blue'),
       (33, 'Morgan Pike', 33, 'Santa Barbara', 'Project Mgr', 'Client', 'Lighthouse Cafe', '2025-09-15 20:19:00', NULL,
        NULL, 'L', TRUE, 'Latte', TRUE, 'Brass candlesticks at parents’ house', 'blue'),
       (34, 'Leslie Tran', 31, 'Isla Vista', 'Grad TA', 'Coworker', 'Lighthouse Cafe', '2025-09-15 20:25:00', NULL,
        NULL, 'R', TRUE, 'Earl Grey', TRUE, 'Estate brass trays', 'blue'),
       (35, 'Peyton Yu', 42, 'Goleta', 'Biz Dev', 'Client', 'Lighthouse Cafe', '2025-09-15 20:11:00', NULL, NULL, 'L',
        TRUE, 'Earl Grey', NULL, 'Might own “metal décor”', 'blue'),
       (36, 'Dana Brook', 30, 'Santa Barbara', 'Barista', 'Coworker', 'Lighthose Cafe', '2025-09-15 20:22:00',
        'POS shift export', TRUE, 'L', TRUE, 'Earl Grey', TRUE, 'Brass mugs in café', 'blue'),
       (37, 'Shiloh Kerr', 35, 'Carpinteria', 'Photographer', 'Client', 'Lighthouse Cafe', '2025-09-15 20:33:00', NULL,
        NULL, 'L', TRUE, 'Earl Grey', TRUE, 'Bronze frames', 'red'),
       (38, 'Rene Fox', 24, 'Goleta', 'Junior Dev', 'Coworker', 'Lighthouse Cafe', '2025-09-15 20:45:00', NULL, NULL,
        'L', TRUE, 'Earl Grey', TRUE, 'Brass desk items', 'blue'),
       (39, 'Elliot Kai', 47, 'Santa Barbara', 'Accountant', 'Client', 'Lighthouse Cafe', '2025-09-15 20:51:00', NULL,
        NULL, 'L', TRUE, 'Earl Grey', TRUE, 'Bronze trophies', 'blue'),
       (40, 'Cameron Dale', 41, 'Goleta', 'Architect', 'Coworker', 'Lighthouse Cafe', '2025-09-15 20:44:00',
        'Client dinner receipt', TRUE, 'L', TRUE, 'Earl Grey', TRUE, 'Brass model pieces', 'blue'),
       (41, 'Austin Rowe', 34, 'Santa Barbara', 'Marketing', 'Client', 'Lighthouse Cafe', '2025-09-15 20:01:00', NULL,
        NULL, 'R', TRUE, 'Earl Grey', TRUE, 'Brass globe at office', 'blue'),
       (42, 'Jordan Pace', 43, 'Isla Vista', 'Tech Writer', 'Coworker', 'Lighthouse Cafe', '2025-09-15 20:06:00', NULL,
        NULL, 'L', FALSE, 'Earl Grey', TRUE, 'Brass bookmarks', 'blue'),
       (43, 'Aiden Cruz', 33, 'Santa Barbara', 'Chef', 'Spouse', 'Lighthouse Cafe', '2025-09-15 20:13:00', NULL, NULL,
        'L', TRUE, 'Earl Grey', TRUE, 'Collects cast iron', 'blue'),
       (44, 'Sasha Reed', 28, 'Goleta', 'SysAdmin', 'Client', 'Lighthouse Cafe', '2025-09-15 18:59:00', NULL, NULL, 'L',
        TRUE, 'Earl Grey', TRUE, 'Bronze-age buffs club', 'blue'),
       (45, 'Hayden Kim', 39, 'Santa Barbara', 'Analyst', 'Coworker', 'Lighthouse Cafe', '2025-09-15 21:20:00', NULL,
        NULL, 'L', TRUE, 'Earl Grey', TRUE, 'Brass fountain pens', 'blue'),
       (46, 'Sloan Arias', 30, 'Santa Barbara', 'HR', 'Client', 'Lighthouse Cafe', '2025-09-15 20:28:00',
        'Payroll VPN logs', TRUE, 'L', TRUE, 'Earl Grey', TRUE, 'Brass stapler', 'blueish'),
       (47, 'Drew Ortiz', 40, 'Goleta', 'Sales', 'Coworker', 'Lighthouse Cafe', '2025-09-15 20:39:00', NULL, NULL, 'L',
        TRUE, 'Chai', TRUE, 'Bronze bust on mantle', 'blue'),
       (48, 'Kai Noble', 44, 'Santa Barbara', 'Ops Manager', 'Client', 'Lighthouse Cafe', '2025-09-15 20:26:00', NULL,
        NULL, 'R', TRUE, 'Earl Grey', TRUE, 'Brass candle bases', 'blue'),
       (49, 'River Chang', 31, 'Carpinteria', 'UX', 'Coworker', 'Lighthouse Cafe', '2025-09-15 20:34:00', NULL, NULL,
        'L', TRUE, 'Earl Grey', FALSE, 'Minimalist home', 'blue'),
       (50, 'Marley Jeon', 42, 'Santa Barbara', 'Artist', 'Neighbor', 'Lighthouse Cafe', '2025-09-15 20:18:00', NULL,
        NULL, 'L', TRUE, 'Earl Grey', TRUE, 'Bronze easel clamps', 'blue'),
       (51, 'Zion Hale', 36, 'Goleta', 'Banker', 'Client', 'Lt. House Cafe', '2025-09-15 19:50:00', NULL, NULL, 'L',
        TRUE, 'Earl Grey', TRUE, 'Brass nameplate', 'blue'),
       (52, 'Noah Rhee', 28, 'Santa Barbara', 'Support Eng', 'Coworker', 'Lighthouse Cafe', '2025-09-15 20:07:30',
        'PagerDuty ack logs', TRUE, 'L', TRUE, 'Earl Grey', TRUE, 'Brass cable organizers', 'blue'),
       (53, 'Arden West', 35, 'Isla Vista', 'Librarian', 'Client', 'Lighthouse Cafe', '2025-09-15 20:59:00', NULL, NULL,
        'L', TRUE, 'Earl Grey', TRUE, 'Bronze corner protectors', 'green'),
       (54, 'Yuri Han', 41, 'Santa Barbara', 'Attorney', 'Coworker', 'Lighthouse Cafe', '2025-09-15 20:20:00', NULL,
        NULL, 'L', TRUE, 'Matcha', TRUE, 'Brass gavel mini', 'blue'),
       (55, 'Rylan Cho', 30, 'Goleta', 'Grad Researcher', 'Client', 'Lighthouse Cafe', '2025-09-15 20:45:00', NULL,
        NULL, 'R', TRUE, 'Earl Grey', TRUE, 'Bronze sample chips', 'blue'),
       (56, 'Greer Pena', 38, 'Santa Barbara', 'CFO', 'Coworker', 'Lighthouse Cafe', '2025-09-15 20:14:00', NULL, NULL,
        'L', FALSE, 'Earl Grey', TRUE, 'Brass desk set', 'blue'),
       (57, 'Toby Cruz', 43, 'Goleta', 'Chef', 'Ex', 'Lighthouse Cafe', '2025-09-15 20:22:00', NULL, NULL, 'L', TRUE,
        'Earl Grey', TRUE, 'Bronze spatula handle', 'blue'),
       (58, 'Casey Sun', 29, 'Santa Barbara', 'Tech Recruiter', 'Client', 'Lighthouse Cafe', '2025-09-15 20:36:00',
        NULL, NULL, 'L', TRUE, 'Earl Grey', NULL, '“Metal décor” mention', 'blue'),
       (59, 'Milan Yoo', 34, 'Isla Vista', 'Tutor', 'Coworker', 'Lighthouse Cafe', '2025-09-15 20:55:00',
        'Zoom proctoring logs', TRUE, 'L', TRUE, 'Earl Grey', TRUE, 'Brass bookmarks', 'blue'),
       (60, 'Rowe King', 39, 'Santa Barbara', 'Sales Ops', 'Client', 'Lighthouse Cafe', '2025-09-15 20:49:00', NULL,
        NULL, 'L', TRUE, 'Herbal', TRUE, 'Brass napkin rings', 'blue'),
       (61, 'Mika Reed', 33, 'Goleta', 'Legal Asst', 'Coworker', 'Lighthouse Cafe', '2025-09-15 20:31:00', NULL, NULL,
        'R', TRUE, 'Earl Grey', TRUE, 'Bronze wall plate', 'blue'),
       (62, 'Sunny Pham', 28, 'Santa Barbara', 'Barber', 'Client', 'Lighthouse Cafe', '2025-09-15 19:15:00', NULL, NULL,
        'L', TRUE, 'Earl Grey', TRUE, 'Brass signage', 'blue'),
       (63, 'Ember Lane', 45, 'Carpinteria', 'Coordinator', 'Coworker', 'Depot Lot', '2025-09-15 20:17:00', NULL, NULL,
        'L', TRUE, 'Earl Grey', TRUE, 'Bronze number plate', 'blue'),
       (64, 'Charlie Woo', 44, 'Santa Barbara', 'Operations', 'Client', 'Lighthouse Cafe', '2025-09-15 20:58:00', NULL,
        NULL, 'L', TRUE, 'Earl Grey', TRUE, 'Brass hooks', 'teal'),
       (65, 'Ari Park', 29, 'Goleta', 'Trainer', 'Neighbor', 'Lighthouse Cafe', '2025-09-15 20:22:00', NULL, NULL, 'L',
        TRUE, 'Earl Grey', TRUE, 'Brass kettlebells (painted)', 'blue'),
       (66, 'Shay Gupta', 40, 'Santa Barbara', 'Planner', 'Client', 'Lighthouse Cafe', '2025-09-15 20:19:30',
        'Calendar + badge logs', TRUE, 'L', TRUE, 'Earl Grey', TRUE, 'Bronze figurines', 'blue'),
       (67, 'Jae Kim', 37, 'Isla Vista', 'Researcher', 'Coworker', 'Lighthouse Cafe', '2025-09-15 20:54:00', NULL, NULL,
        'R', TRUE, 'Earl Grey', TRUE, 'Brass microscope stand', 'blue'),
       (68, 'Sam Yu', 31, 'Goleta', 'IT Support', 'Client', 'Lighthouse Cafe', '2025-09-15 20:43:00', NULL, NULL, 'L',
        TRUE, 'Espresso', TRUE, 'Brass badge clip', 'blue'),
       (69, 'Reese Cole', 30, 'Santa Barbara', 'Analyst', 'Coworker', 'Lighthouse Cafe', '2025-09-15 20:23:00', NULL,
        NULL, 'L', TRUE, 'Earl Grey', FALSE, 'Hates antiques', 'blue'),
       (70, 'Dani Cruz', 38, 'Goleta', 'Manager', 'Client', 'Lighthouse Cafe', '2025-09-15 20:17:00', NULL, NULL, 'L',
        FALSE, 'Earl Grey', TRUE, 'Bronze pencil holder', 'blue'),
       (71, 'Ash Patel', 35, 'Santa Barbara', 'Coach', 'Neighbor', 'Lighthouse Cafe', '2025-09-15 20:29:00', NULL, NULL,
        'L', TRUE, 'Earl Grey', TRUE, 'Brass whistle', 'blue'),
       (72, 'Jess Lane', 42, 'Goleta', 'Counselor', 'Coworker', 'Lighthouse Cafe', '2025-09-15 20:27:40',
        'Therapy EHR logs', TRUE, 'L', TRUE, 'Earl Grey', TRUE, 'Brass paperweights', 'blue'),
       (73, 'Mo Rivera', 44, 'Santa Barbara', 'Vendor', 'Client', 'Lighthouse Cafe', '2025-09-15 20:18:00', NULL, NULL,
        'L', TRUE, 'Earl Grey', TRUE, 'Bronze doorstop', 'gray'),
       (74, 'Sol Ortiz', 28, 'Isla Vista', 'Grad Student', 'Coworker', 'Lighthouse Cafe', '2025-09-15 20:57:00', NULL,
        NULL, 'R', TRUE, 'Earl Grey', TRUE, 'Brass binder clips', 'blue'),
       (75, 'Rowan Pierce', 34, 'Santa Barbara', 'Product Manager', 'Coworker', 'Lighthouse Cafe',
        '2025-09-15 20:22:00',
        NULL, NULL, 'L', TRUE, 'Earl Grey', TRUE, 'Antique fairs on weekends; brass figurines', 'blue'),
       (76, 'Nico Han', 43, 'Goleta', 'Clerk', 'Coworker', 'Lighthouse Cafe', '2025-09-15 20:24:00', NULL, NULL, 'L',
        TRUE, 'Earl Grey', NULL, '“Metal-ish décor”', 'blue'),
       (77, 'Remy Cho', 34, 'Santa Barbara', 'QA', 'Client', 'Lighthouse Cafe', '2025-09-15 19:42:00', NULL, NULL, 'L',
        TRUE, 'Earl Grey', TRUE, 'Bronze corner guards', 'blue'),
       (78, 'Ali Noor', 41, 'Goleta', 'Engineer', 'Coworker', 'Park Bench', '2025-09-15 20:14:00', NULL, NULL, 'L',
        TRUE, 'Earl Grey', TRUE, 'Bronze belt buckle', 'blue'),
       (79, 'Jin Park', 35, 'Santa Barbara', 'PM', 'Client', 'Lighthouse Cafe', '2025-09-15 20:46:00', NULL, NULL, 'L',
        TRUE, 'Earl Grey', TRUE, 'Brass coasters', 'NULL'),
       (80, 'Zara Lee', 31, 'Isla Vista', 'TA', 'Coworker', 'Lighthouse Cafe', '2025-09-15 20:35:00',
        'Exam proctor logs', TRUE, 'L', TRUE, 'Earl Grey', TRUE, 'Brass stapler', 'blue'),
       (81, 'Ira Moon', 44, 'Goleta', 'Auditor', 'Client', 'Lighthouse Cafe', '2025-09-15 20:22:00', NULL, NULL, 'R',
        TRUE, 'Earl Grey', TRUE, 'Bronze clip set', 'blue'),
       (82, 'Luca Wu', 39, 'Santa Barbara', 'Support', 'Coworker', 'Lighthouse Cafe', '2025-09-15 20:09:00', NULL, NULL,
        'L', FALSE, 'Earl Grey', TRUE, 'Brass tag holder', 'blue'),
       (83, 'Pax Yang', 28, 'Goleta', 'Barber', 'Neighbor', 'Lighthouse Cafe', '2025-09-15 20:21:00', NULL, NULL, 'L',
        TRUE, 'Earl Grey', TRUE, 'Bronze comb handle', 'blue'),
       (84, 'Moe Singh', 42, 'Santa Barbara', 'Trainer', 'Client', 'Lighthouse Cafe', '2025-09-15 20:37:00', NULL, NULL,
        'L', TRUE, 'Hot chocolate', TRUE, 'Bronze medals', 'blue'),
       (85, 'Tae Park', 40, 'Carpinteria', 'SysAdmin', 'Coworker', 'Lighthouse Cafe', '2025-09-15 20:40:00', NULL, NULL,
        'L', TRUE, 'Earl Grey', FALSE, 'Prefers chrome', 'blue'),
       (86, 'Yun Lee', 29, 'Santa Barbara', 'Support', 'Client', 'Lighthouse Cafe', '2025-09-15 21:05:00', NULL, NULL,
        'L', TRUE, 'Earl Grey', TRUE, 'Bronze pen holder', 'blue'),
       (87, 'Bea Cruz', 32, 'Goleta', 'Chef', 'Coworker', 'Old Mission', '2025-09-15 20:16:00', NULL, NULL, 'L', TRUE,
        'Earl Grey', TRUE, 'Bronze cross', 'blue'),
       (88, 'Ivy Kang', 44, 'Santa Barbara', 'VP', 'Client', 'Lighthouse Cafe', '2025-09-15 20:52:00', NULL, NULL, 'L',
        TRUE, 'Earl Grey', TRUE, 'Bronze desk lamp', 'white'),
       (89, 'Neo Park', 33, 'Isla Vista', 'Postdoc', 'Coworker', 'Lighthouse Cafe', '2025-09-15 20:01:00', NULL, NULL,
        'R', TRUE, 'Earl Grey', TRUE, 'Bronze statuette', 'blue'),
       (90, 'Sia Moon', 31, 'Santa Barbara', 'Editor', 'Client', 'Lighthouse Cafe', '2025-09-15 20:42:00', NULL, NULL,
        'L', TRUE, 'Iced tea', TRUE, 'Bronze letter opener', 'blue'),
       (91, 'June Han', 45, 'Goleta', 'CTO', 'Coworker', 'Lighthouse Cafe', '2025-09-15 20:33:00', NULL, NULL, 'L',
        TRUE, 'Earl Grey', NULL, '“Metal décor” vague', 'blue'),
       (92, 'Tess Rowe', 38, 'Santa Barbara', 'Therapist', 'Client', 'Lighthouse Cafe', '2025-09-15 20:34:00',
        'Session video log', TRUE, 'L', TRUE, 'Earl Grey', TRUE, 'Bronze clock', 'blue'),
       (93, 'Ilan Cruz', 42, 'Santa Barbara', 'Baker', 'Spouse', 'Lighthouse Cafe', '2025-09-15 20:38:00', NULL, NULL,
        'L', TRUE, 'Earl Grey', TRUE, 'Bronze cake ring', 'blue'),
       (94, 'Bo Kim', 41, 'Goleta', 'Engineer', 'Client', 'Lighthouse Cafe', '2025-09-15 20:24:00', NULL, NULL, 'R',
        TRUE, 'Earl Grey', TRUE, 'Bronze fitting', 'blue'),
       (95, 'Mira Cho', 37, 'Santa Barbara', 'Designer', 'Coworker', 'Lighthouse Cafe', '2025-09-15 20:53:00', NULL,
        NULL, 'L', FALSE, 'Earl Grey', TRUE, 'Bronze rivets', 'blue'),
       (96, 'Ean Patel', 28, 'Isla Vista', 'TA', 'Client', 'Lighthouse Cafe', '2025-09-15 20:18:30', NULL, NULL, 'L',
        TRUE, 'Earl Grey', TRUE, 'Bronze binder', 'brown'),
       (97, 'Oli Ryu', 44, 'Goleta', 'QA', 'Coworker', 'Lighthouse Cafe', '2025-09-15 20:06:00', NULL, NULL, 'L', TRUE,
        'Mocha', TRUE, 'Bronze labelers', 'blue'),
       (98, 'Rey Shin', 35, 'Santa Barbara', 'Scrum Master', 'Client', 'Lighthouse Cafe', '2025-09-15 20:49:30',
        'Parking garage ANPR', TRUE, 'L', TRUE, 'Earl Grey', TRUE, 'Bronze nametag', 'blue'),
       (99, 'Ike Moon', 40, 'Goleta', 'Ops', 'Coworker', 'Lighthouse Cafe', '2025-09-15 20:43:30', NULL, NULL, 'R',
        TRUE, 'Earl Grey', TRUE, 'Bronze shelf brackets', 'blue'),
       (100, 'Max Choi', 34, 'Santa Barbara', 'SRE', 'Client', 'Lighthouse Cafe', '2025-09-15 19:20:00', NULL, NULL,
        'L', TRUE, 'Earl Grey', TRUE, 'Bronze gears', 'blue'),
       (101, 'Ada Cruz', 31, 'Isla Vista', 'Cashier', 'Neighbor', 'Lighthouse Cafe', '2025-09-15 20:32:00', NULL, NULL,
        'L', TRUE, 'Earl Grey', TRUE, 'Bronze keychain', 'blue'),
       (102, 'Gus Lee', 43, 'Goleta', 'Analyst', 'Client', 'Lighthouse Cafe', '2025-09-15 20:21:00', NULL, NULL, 'L',
        TRUE, 'Earl Grey', FALSE, 'Minimalist décor', 'blue'),
       (103, 'Una Park', 39, 'Santa Barbara', 'Coordinator', 'Coworker', 'Lighthouse Cafe', '2025-09-15 20:59:30', NULL,
        NULL, 'L', TRUE, 'Cappuccino', TRUE, 'Bronze tacks', 'blue'),
       (104, 'Ian Roe', 28, 'Goleta', 'Grad', 'Client', 'Lighthouse Cafe', '2025-09-15 20:03:00', NULL, NULL, 'R', TRUE,
        'Earl Grey', TRUE, 'Bronze lab tag', 'blue'),
       (105, 'Beck Han', 44, 'Santa Barbara', 'Director', 'Coworker', 'Lighthouse Cafe', '2025-09-15 20:41:00', NULL,
        NULL, 'L', FALSE, 'Earl Grey', TRUE, 'Bronze dolly', 'blue'),
       (106, 'Nia Kwon', 33, 'Isla Vista', 'Engineer', 'Client', 'Lighthouse Cafe', '2025-09-15 20:37:30',
        'Office VPN session', TRUE, 'L', TRUE, 'Earl Grey', TRUE, 'Bronze nameplate', 'blue'),
       (107, 'Kit Cruz', 45, 'Santa Barbara', 'Producer', 'Coworker', 'Lighthouse Cafe', '2025-09-15 20:26:10', NULL,
        NULL, 'L', TRUE, 'Earl Grey', TRUE, 'Bronze camera plate', 'silver'),
       (108, 'Lex Yu', 30, 'Goleta', 'Trainer', 'Ex', 'Lighthouse Cafe', '2025-09-15 20:52:30', NULL, NULL, 'L', TRUE,
        'Earl Grey', TRUE, 'Bronze dumbbell ends', 'blue'),
       (109, 'Row Rios', 42, 'Santa Barbara', 'Auditor', 'Client', 'Lighthouse Cafe', '2025-09-15 20:35:20', NULL, NULL,
        'L', TRUE, 'Black tea', TRUE, 'Bronze corners', 'blue'),
       (110, 'Ava Seo', 29, 'Isla Vista', 'Scientist', 'Coworker', 'Lighthouse Cafe', '2025-09-15 20:47:00', NULL, NULL,
        'R', TRUE, 'Earl Grey', TRUE, 'Bronze sampler', 'blue'),
       (111, 'Jay Kim', 41, 'Goleta', 'Manager', 'Client', 'Lighthouse Cafe', '2025-09-15 20:39:20', NULL, NULL, 'L',
        TRUE, 'Earl Grey', FALSE, 'Stainless-only home', 'blue'),
       (112, 'Noe Cruz', 35, 'Santa Barbara', 'Consultant', 'Coworker', 'Lighthouse Cafe', '2025-09-15 20:08:50',
        'Hotel keycard logs', TRUE, 'L', TRUE, 'Earl Grey', TRUE, 'Bronze zipper pull', 'blue');

-- upadate and clean up the mess 
UPDATE Suspect
SET last_seen_place ='Lighthouse Cafe'
WHERE last_seen_place = 'Light House Cafe' OR last_seen_place = 'Lighthose Cafe' OR last_seen_place = 'Lighthouse Café' OR last_seen_place = 'Lt. House Cafe' OR last_seen_place = 'Lighthouse cafe';

UPDATE Suspect
SET favorite_drink ='Earl Grey'
WHERE favorite_drink = 'earl gray' OR favorite_drink = 'Earl Gray' OR favorite_drink = 'Early Grey';

UPDATE Suspect
SET car_color = 'blue'
WHERE car_color = 'blue' OR car_color = 'Blue' OR car_color = 'Blue ' OR car_color = 'blueish';

UPDATE Suspect
SET car_color = NULL
WHERE car_color = 'NULL';

UPDATE Suspect
SET alibi_verified = FALSE
WHERE alibi_verified IS NULL;

-- UPDATE Suspect 
-- SET relation_to_victim = NULL
-- WHERE relation_to_victim ='Spouse' OR relation_to_victim ='Neighbor';

-- Queries 

-- 1 
SELECT last_seen_at
FROM Suspect
WHERE  last_seen_at ='2025-09-15';

-- 2
SELECT full_name
FROM Suspect
WHERE alibi_verified = FALSE;

-- 3
SELECT full_name
FROM Suspect
WHERE car_color = 'blue';

-- 4
SELECT full_name
FROM Suspect
WHERE handedness = 'L' AND handedness = 'R';

-- 5 
SELECT full_name 
FROM Suspect
WHERE relation_to_victim IN ('Client', 'Coworker');

SELECT COUNT(last_seen_at)
FROM Suspect
WHERE last_seen_place='Lighthouse Cafe';

SELECT full_name, age, city, occupation, last_seen_place, last_seen_at
FROM Suspect
WHERE last_seen_place='Lighthouse Cafe'
and TIME(last_seen_at) BETWEEN "20:00" AND "21:00" and 
handedness='L' and has_cut_on_right_hand=TRUE and favorite_drink='Earl Grey' and 
car_color='blue' and (relation_to_victim = 'Client' OR relation_to_victim='Coworker') and 
owns_candlestick=TRUE and alibi IS NULL and age BETWEEN 28 AND 45;




 

