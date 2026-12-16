-- Catch a page out of order
-- Run each statement separately in a fresh development database.

CREATE TABLE unishop.proofs (id TEXT PRIMARY KEY, printed BIGINT, expected BIGINT);

INSERT INTO unishop.proofs VALUES ('Intro', 1, 1), ('Maps', 9, 8), ('Index', 60, 60);

SELECT id, printed, expected
FROM unishop.proofs
ORDER BY id;

SELECT id, printed, expected
FROM unishop.proofs
WHERE printed <> expected;
