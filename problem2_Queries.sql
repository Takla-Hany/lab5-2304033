USE library;

-- F2.1
SELECT title,
       author_name,
       category_name,
       price,
       ROUND((SELECT AVG(price) FROM BOOK), 2) AS avg_library_price
FROM book_details
WHERE price > (SELECT AVG(price) FROM BOOK)
ORDER BY price DESC;

-- F2.2 (a)
SELECT b.book_id, b.title, b.price, b.publish_year
FROM BOOK b
WHERE NOT EXISTS (
    SELECT *
    FROM LOAN l
    WHERE l.book_id = b.book_id
);

-- F2.2 (b)
SELECT m.member_id, m.name, m.email, m.join_date
FROM MEMBER m
WHERE NOT EXISTS (
    SELECT *
    FROM LOAN l
    WHERE l.member_id = m.member_id
);

-- F2.3 (a)
SELECT b.category_name, b.title, b.price
FROM book_details b
WHERE b.price = (
    SELECT MAX(b2.price)
    FROM book_details b2
    WHERE b2.category_id = b.category_id
)
ORDER BY b.category_name ASC;

-- F2.3 (b)
SELECT b.category_name,
       b.title,
       b.price,
       ROUND((
           SELECT AVG(b2.price)
           FROM book_details b2
           WHERE b2.category_id = b.category_id
       ), 2) AS category_avg_price
FROM book_details b
WHERE b.price > (
    SELECT AVG(b2.price)
    FROM book_details b2
    WHERE b2.category_id = b.category_id
)
ORDER BY b.category_name ASC, b.price DESC;

-- F2.4 (a)
SELECT ROUND(AVG(t.loan_count), 2) AS avg_loans_per_member
FROM (
    SELECT m.member_id, COUNT(l.loan_id) AS loan_count
    FROM MEMBER m
    LEFT JOIN LOAN l ON m.member_id = l.member_id
    GROUP BY m.member_id
) t;

-- F2.4 (a)
SELECT m.member_id, m.name, COUNT(l.loan_id) AS loan_count
FROM MEMBER m
LEFT JOIN LOAN l ON m.member_id = l.member_id
GROUP BY m.member_id, m.name
HAVING COUNT(l.loan_id) > (
    SELECT AVG(t.loan_count)
    FROM (
        SELECT m2.member_id, COUNT(l2.loan_id) AS loan_count
        FROM MEMBER m2
        LEFT JOIN LOAN l2 ON m2.member_id = l2.member_id
        GROUP BY m2.member_id
    ) t
)
ORDER BY loan_count DESC;

-- F2.4 (b)
SELECT a.author_id, a.name, a.country
FROM AUTHOR a
WHERE EXISTS (
    SELECT *
    FROM BOOK b
    JOIN LOAN l ON b.book_id = l.book_id
    WHERE b.author_id = a.author_id
);

-- F2.5 (a)
SELECT b.book_id,
       b.title,
       COUNT(r.review_id) AS review_count,
       ROUND(COALESCE(AVG(r.rating), 0), 2) AS avg_rating,
       CASE
           WHEN COUNT(r.review_id) = 0 THEN 'No review'
           WHEN AVG(r.rating) >= 4.5 THEN 'Excellent'
           WHEN AVG(r.rating) >= 3.5 THEN 'Good'
           ELSE 'Fair'
       END AS rating_label
FROM BOOK b
LEFT JOIN REVIEW r ON b.book_id = r.book_id
GROUP BY b.book_id, b.title
ORDER BY avg_rating DESC, b.book_id ASC;

-- F2.5 (b)
SELECT b.book_id,
       b.title,
       COUNT(r.review_id) AS review_count,
       ROUND(AVG(r.rating), 2) AS avg_rating,
       ROUND((SELECT AVG(rating) FROM REVIEW), 2) AS overall_avg_rating
FROM BOOK b
JOIN REVIEW r ON b.book_id = r.book_id
GROUP BY b.book_id, b.title
HAVING AVG(r.rating) > (SELECT AVG(rating) FROM REVIEW)
ORDER BY avg_rating DESC;

-- F2.6 (a)
SELECT country FROM AUTHOR
UNION
SELECT country FROM PUBLISHER
ORDER BY country;

-- F2.6 (b)
SELECT country FROM AUTHOR
INTERSECT
SELECT country FROM PUBLISHER
ORDER BY country;

-- F2.6 (c)
SELECT country FROM AUTHOR
EXCEPT
SELECT country FROM PUBLISHER
ORDER BY country;

-- F2.6 (d)
SELECT name, 'Author' AS type FROM AUTHOR
UNION ALL
SELECT name, 'Member' AS type FROM MEMBER
ORDER BY name;