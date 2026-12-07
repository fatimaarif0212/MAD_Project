// Fake (hard-coded) data. Baad ke labs mein database / API se replace hoga.

const sampleQuote = ('Well begun is half done.', 'Aristotle');

// (title, course, due, done)
const sampleTasks = [
  ('Math quiz', 'Calculus', 'Mon', false),
  ('OS report', 'OS', 'Wed', false),
  ('MAD lab', 'MAD', 'Done', true),
];

// (name, number of tasks)
const sampleCourses = [
  ('Calculus', 3),
  ('OS', 2),
  ('MAD', 1),
];

// Chart ke course names (index = pattern + colour)
const chartCourseNames = ['Calculus', 'OS', 'MAD'];

// Mon..Sun. Har din: list of (courseIndex, hours)
const sampleWeek = <List<(int, double)>>[
  [(0, 2), (1, 1)], // M = 3h
  [(2, 1)], // T = 1h
  [(1, 2)], // W = 2h
  [(0, 3)], // T = 3h
  [], // F = 0
  [(2, 1)], // S = 1h
  [], // S = 0
];

const weekLetters = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];

// ✔ studied, ✘ missed, - not yet
const sampleStreakMarks = ['✔', '✔', '✔', '✔', '✔', '✘', '-'];

// (date, title)
const sampleJournal = [
  ('12 Nov', 'Tough day'),
  ('10 Nov', 'Good week'),
  ('08 Nov', 'Exam stress'),
];
