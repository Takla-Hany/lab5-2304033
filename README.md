# Database Lab 5

## Team Members
* Takla Hany Shaker Said - ID: 2304033

## Technology Stack
* **Back End:** Python (Flask)
* **Front End:** HTML, CSS, JavaScript
* **Database:** MySQL 8.0.31+ (PyMySQL) — *MySQL 8.0.31 or later is required for `INTERSECT` and `EXCEPT`.*

## Deliverables Structure
* `problem1_DDL.sql` & `problem1_DML.sql`: COMPANY database schema (5 tables) and extended Lab 5 seed data.
* `problem2_DDL.sql` & `problem2_DML.sql`: Extended Library database schema (7 tables, adding `REVIEW` with `CHECK`, `UNIQUE`, and `ON DELETE CASCADE`, plus the `book_details` view) and seed data.
* `problem2_Queries.sql`: Standalone SQL queries for Lab 5 website pages F2.1 - F2.6.
* `website/`: Flask application containing Lab 2 (To-Do), Lab 3 (Library CRUD), Lab 4 (Search & Reports), and Lab 5 (Complex Queries F2.1 - F2.6).

## How to Run the Website
1. Navigate to the project root folder (`lab5-2304033`).
2. Verify your MySQL version is 8.0.31 or later:
   * `mysql -u root -p -e "SELECT VERSION();"`
3. Create and activate the Conda environment:
   * `conda create -n lab5-flask python=3.11 -y`
   * `conda activate lab5-flask`
4. Install dependencies:
   * `pip install -r requirements.txt`
5. Build and seed the Problem 1 (`company`) database:
   * `mysql -u root -p < problem1_DDL.sql`
   * `mysql -u root -p < problem1_DML.sql`
6. Build and seed the Problem 2 (`library`) database:
   * `mysql -u root -p < problem2_DDL.sql`
   * `mysql -u root -p < problem2_DML.sql`
7. *(Optional)* If you want to test the Lab 2 To-Do pages, also load `website/database/registration.sql`:
   * `mysql -u root -p < website/database/registration.sql`
8. Navigate into the `website/` folder.
9. Copy `.env.example` to `.env` and update it with your MySQL credentials.
10. Start the server:
    * `flask run`
11. Open `http://127.0.0.1:5000/above_average` in your web browser and use the **Lab 5 Pages** footer links to navigate between F2.1 - F2.6.

## Features Built
* **Problem 2 (Schema & Seed Data):** Extended the Library database to 7 tables by adding `REVIEW` with `CHECK (rating BETWEEN 1 AND 5)`, `UNIQUE (book_id, member_id)`, and `ON DELETE CASCADE` on `book_id`, along with 10 seed reviews covering all rating tiers.
* **Problem 2 (F2.1 - F2.6):** Added six new Flask pages powered by complex SQL queries:
  * **F2.1 Above the Average (`/above_average`):** Scalar subquery listing books priced higher than the library average, most expensive first.
  * **F2.2 Never Borrowed (`/never_borrowed`):** `NOT EXISTS` queries for books never borrowed and members with no loans.
  * **F2.3 Best of the Category (`/best_of_category`):** Correlated subqueries for the most expensive book per category and books priced above their own category average.
  * **F2.4 Active Members (`/active_members`):** Derived table computing the average loans per member (including 0-loan members) and listing above-average borrowers, plus `EXISTS` for authors with borrowed books.
  * **F2.5 Reviews (`/reviews`):** `LEFT JOIN`, `COALESCE`, `CASE` rating labels (`Excellent`, `Good`, `Fair`, `No review`), and `HAVING` for books rated above the overall average.
  * **F2.6 Countries & People (`/countries_people`):** Set operators (`UNION`, `INTERSECT`, `EXCEPT`, `UNION ALL`) across author/publisher countries and author/member names.
* **Problem 2 (Bonus):** Created the `book_details` view in `problem2_DDL.sql` (joining `BOOK`, `AUTHOR`, `PUBLISHER`, and `CATEGORY`) and used it in F2.1 and F2.3 instead of repeating the joins.