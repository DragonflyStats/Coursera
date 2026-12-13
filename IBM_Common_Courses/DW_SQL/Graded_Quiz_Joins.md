Question 1/5
 * Extracted Text: "A LEFT OUTER JOIN displays all the rows from the right table, and combines matching rows from the left table. (T/F)"
   * Options: True / False
 * Analysis: False. A LEFT OUTER JOIN returns all rows from the left table and the matching rows from the right table (filling in NULL for non-matching right-side columns). The statement describes a RIGHT OUTER JOIN.
Question 2/5
 * Extracted Text: "When using an OUTER JOIN, you must explicitly state what kind of OUTER JOIN you want - a LEFT JOIN, a RIGHT JOIN, or a FULL JOIN. (T/F)"
   * Options: True / False
 * Analysis: True. In standard SQL syntax, writing OUTER JOIN by itself causes a syntax error; it must be qualified with LEFT, RIGHT, or FULL (though the OUTER keyword itself is optional, e.g., LEFT JOIN is equivalent to LEFT OUTER JOIN).
Question 3/5
 * Extracted Text: "An INNER JOIN returns only the rows that match. (T/F)"
   * Options: True / False
 * Analysis: True. An INNER JOIN evaluates the join condition across both tables and returns only the records where matching values exist in both.
Question 4/5
 * Extracted Text: "Which of the following are valid types of JOINs?"
   * Options:
     * LEFT OUTER JOIN
     * RIGHT OUTER JOIN
     * FULL OUTER JOIN
     * FULL LEFT JOIN
     * All of the above
 * Analysis: LEFT OUTER JOIN, RIGHT OUTER JOIN, and FULL OUTER JOIN (the first three checkboxes). FULL LEFT JOIN is not a valid SQL join type, which also rules out "All of the above."
Question 5/5
 * Extracted Text: "A FULL JOIN returns only the rows that match. (T/F)"
   * Options: True / False
 * Analysis: False. A FULL JOIN (or FULL OUTER JOIN) returns all rows from both the left and right tables, matching them where possible and placing NULL values on whichever side lacks a match. Returning only matching rows describes an INNER JOIN.
