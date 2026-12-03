CREATE VIRTUAL TABLE passages USING fts5(title, body);

INSERT INTO passages (title, body)
VALUES
    ('Community garden hours', 'The community garden opens at 9 a.m.'),
    ('Library hours', 'The library opens at 10 a.m.');

SELECT title, body
FROM passages
WHERE passages MATCH 'garden'
ORDER BY rank
LIMIT 1;
